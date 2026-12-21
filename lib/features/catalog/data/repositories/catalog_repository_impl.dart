// Dart imports:
import 'dart:async';
import 'dart:math' as math;

// Package imports:
import 'package:injectable/injectable.dart';

// Project imports:
import 'package:hirebound/core/helpers/app_clock.dart';
import 'package:hirebound/core/utils/dio_api/result.dart';
import 'package:hirebound/features/catalog/data/datasources/mock_dashboard_datasource.dart';
import 'package:hirebound/features/catalog/domain/entities/explore_dashboard.dart';
import 'package:hirebound/features/catalog/domain/entities/learner_progress.dart';
import 'package:hirebound/features/catalog/domain/entities/position_detail.dart';
import 'package:hirebound/features/catalog/domain/entities/quiz_set_summary.dart';
import 'package:hirebound/features/catalog/domain/entities/roadmap_stage.dart';
import 'package:hirebound/features/catalog/domain/entities/track_detail.dart';
import 'package:hirebound/features/catalog/domain/entities/track_learning.dart';
import 'package:hirebound/features/catalog/domain/entities/track_not_found_failure.dart';
import 'package:hirebound/features/catalog/domain/entities/track_overview.dart';
import 'package:hirebound/features/catalog/domain/entities/user_roadmap.dart';
import 'package:hirebound/features/catalog/domain/repositories/catalog_repository.dart';
import 'package:hirebound/features/catalog/domain/repositories/saved_tracks_repository.dart';
import 'package:hirebound/features/catalog/domain/repositories/user_roadmaps_repository.dart';
import 'package:hirebound/features/content/domain/entities/content_catalog.dart';
import 'package:hirebound/features/content/domain/entities/localized_text.dart';
import 'package:hirebound/features/content/domain/entities/position.dart';
import 'package:hirebound/features/content/domain/entities/question.dart';
import 'package:hirebound/features/content/domain/entities/quiz_set.dart';
import 'package:hirebound/features/content/domain/entities/track.dart';
import 'package:hirebound/features/content/domain/repositories/content_repository.dart';
import 'package:hirebound/features/practice/domain/entities/session_result.dart';
import 'package:hirebound/features/practice/domain/repositories/practice_repository.dart';
import 'package:hirebound/features/profile/domain/repositories/profile_repository.dart';

@LazySingleton(as: CatalogRepository)
class CatalogRepositoryImpl implements CatalogRepository {
  final ContentRepository _contentRepository;
  final PracticeRepository _practiceRepository;
  final ProfileRepository _profileRepository;
  final SavedTracksRepository _savedTracksRepository;
  final UserRoadmapsRepository _userRoadmapsRepository;
  final MockDashboardDataSource _dashboardDataSource;
  final AppClock _clock;

  CatalogRepositoryImpl(
    this._contentRepository,
    this._practiceRepository,
    this._profileRepository,
    this._savedTracksRepository,
    this._userRoadmapsRepository,
    this._dashboardDataSource,
    this._clock,
  );

  /// Practice history, profile, saved track and roadmap changes, merged.
  @override
  Stream<void> get progressChanges {
    final subscriptions = <StreamSubscription<void>>[];
    late final StreamController<void> controller;
    controller = StreamController<void>(
      onListen: () => subscriptions.addAll([
        _practiceRepository.changes.listen(controller.add),
        _profileRepository.changes.listen(controller.add),
        _savedTracksRepository.changes.listen(controller.add),
        _userRoadmapsRepository.changes.listen(controller.add),
      ]),
      onCancel: () async {
        await Future.wait(subscriptions.map((s) => s.cancel()));
        await controller.close();
      },
    );
    return controller.stream;
  }

  @override
  Future<ExploreDashboard> getDashboard() async {
    final catalog = (await _contentRepository.loadCatalog()).value;
    final progress = await _progress();
    final unfinished = await _practiceRepository.getLatestUnfinished();
    final now = _clock.now();

    return ExploreDashboard(
      learner: await _learner(progress),
      continueSession: unfinished == null
          ? null
          : ContinueSession(
              sessionId: unfinished.id,
              setId: unfinished.setId,
              trackId: unfinished.trackId,
              minutesAgo: now.difference(unfinished.updatedAt).inMinutes,
              answeredCount: unfinished.answers.length,
              totalQuestions: unfinished.questionIds.length,
            ),
      dailyChallenge: _dashboardDataSource.dailyChallenge,
      trackCompletion: catalog == null
          ? const {}
          : {
              for (final track in catalog.tracks)
                track.id: progress.completion(
                  catalog.questions
                      .where((question) => question.trackId == track.id)
                      .map((question) => question.id),
                ),
            },
    );
  }

  @override
  Future<Result<List<TrackOverview>>> getTracks() async {
    final result = await _contentRepository.loadCatalog();
    final catalog = result.value;
    if (catalog == null) return Result.failure(result.error!);

    // Tracks of the learner's stack first, content order within each group.
    final stack = _profileRepository.profile?.techStack ?? const <String>[];
    int rank(String trackId) => stack.contains(trackId) ? 0 : 1;
    final tracks = [...catalog.tracks]..sort((a, b) {
        final byStack = rank(a.id).compareTo(rank(b.id));
        return byStack != 0 ? byStack : a.order.compareTo(b.order);
      });

    return Result.success([
      for (final track in tracks)
        TrackOverview(
          track: track,
          setCount: catalog.setsOfTrack(track.id).length,
          questionCount: catalog.questions
              .where((question) => question.trackId == track.id)
              .length,
        ),
    ]);
  }

  @override
  Future<Result<TrackDetail>> getTrackDetail(
    String trackId, {
    QuestionLevel? maxLevel,
    String? positionId,
    List<String>? topicIds,
  }) async {
    final result = await _contentRepository.loadCatalog();
    final catalog = result.value;
    if (catalog == null) return Result.failure(result.error!);

    final track = catalog.trackById(trackId);
    if (track == null || !track.isAvailable) {
      return Result.failure(TrackNotFoundFailure(trackId));
    }

    bool included(QuestionLevel level) =>
        maxLevel == null || level.index <= maxLevel.index;
    bool forPosition(String topicId) =>
        (topicIds == null || topicIds.contains(topicId)) &&
        (track.topicById(topicId)?.appliesTo(positionId) ?? true);
    final questionIdsByTopic = _questionIdsByTopic(
      trackId,
      catalog,
      included: included,
    )..removeWhere((topicId, _) => !forPosition(topicId));
    final progress = await _progress();
    return Result.success(
      TrackDetail(
        track: track,
        maxLevel: maxLevel,
        sets: [
          for (final set in catalog.setsOfTrack(trackId))
            if (_summarize(set, catalog) case final summary
                when summary.levels.every(included) &&
                    summary.topicIds.every(forPosition))
              summary,
        ],
        questionIdsByTopic: questionIdsByTopic,
        topicSetIds: {
          for (final topicId in questionIdsByTopic.keys)
            topicId: ContentCatalog.topicSetId(
              trackId,
              topicId,
              maxLevel ?? QuestionLevel.values.last,
            ),
        },
        stages: _stages(
          [
            for (final question in catalog.questions)
              if (question.trackId == trackId &&
                  questionIdsByTopic.containsKey(question.topicId))
                question,
          ],
          setTrackId: trackId,
          seed: trackId,
          maxLevel: maxLevel,
          progress: progress,
        ),
        learning: TrackLearning(
          learner: await _learner(progress),
          isSaved: _savedTracksRepository.isSaved(trackId),
          versionLabel: _dashboardDataSource.versionLabel(trackId),
          dailySnippet: _dailySnippet(
            trackId,
            catalog,
            questionIdsByTopic.values.expand((ids) => ids),
            progress,
            await _practiceRepository.getResults(),
          ),
          topicPractice: {
            for (final entry in questionIdsByTopic.entries)
              if (progress.topicPractice(entry.value) case final practice?)
                entry.key: practice,
          },
        ),
      ),
    );
  }

  @override
  Future<Result<List<Position>>> getPositions() async {
    final result = await _contentRepository.loadCatalog();
    final catalog = result.value;
    if (catalog == null) return Result.failure(result.error!);
    return Result.success(catalog.positions);
  }

  @override
  Future<Result<PositionDetail>> getRoadmapDetail(UserRoadmap roadmap) async {
    final result = await _contentRepository.loadCatalog();
    final catalog = result.value;
    if (catalog == null) return Result.failure(result.error!);

    final level = roadmap.level;
    final Position position;
    final PositionOption option;
    if (roadmap.isPosition) {
      final found = catalog.positionById(roadmap.positionId!);
      final foundOption = found?.optionById(roadmap.optionId ?? '');
      if (found == null || foundOption == null) {
        return Result.failure(TrackNotFoundFailure(roadmap.id));
      }
      position = found;
      option = foundOption;
    } else {
      // A custom roadmap: the picked tracks as one option, no core tracks.
      final tracks = [
        for (final id in roadmap.trackIds)
          if (catalog.trackById(id) case final track? when track.isAvailable)
            track,
      ];
      if (tracks.isEmpty)
        return Result.failure(TrackNotFoundFailure(roadmap.id));
      final name = LocalizedText({
        for (final language in const ['vi', 'en'])
          language:
              tracks.map((track) => track.name.resolve(language)).join(' + '),
      });
      option = PositionOption(
        id: 'custom',
        name: name,
        trackIds: [for (final track in tracks) track.id],
      );
      position = Position(
        id: customPositionId,
        name: name,
        options: [option],
        coreTrackIds: const [],
      );
    }

    List<String>? keptTopics(Track track) {
      final topics = [
        for (final topic in track.topics)
          if (option.keepsTopic(track.id, topic.id) &&
              topic.appliesTo(roadmap.isPosition ? position.id : null))
            topic.id,
      ];
      return topics.length == track.topics.length ? null : topics;
    }

    final progress = await _progress();
    final mockSetId = roadmap.isPosition
        ? ContentCatalog.positionSetId(position.id, option.id, level)
        : '';
    final mockSet =
        catalog.sets.where((set) => set.id == mockSetId).firstOrNull;
    final addonTracks = [
      for (final track in catalog.tracks)
        if (track.isAddon && track.isAvailable) track,
    ];
    final suggested = option.addons.toSet();

    // Full interview pool: the roadmap's tracks and add-ons with their kept
    // topics, up to one level above the roadmap's (asked like a stretch).
    final interviewTrackIds = [
      ...position.trackIdsFor(option),
      for (final addonId in roadmap.addonIds)
        if (catalog.trackById(addonId)?.isAvailable ?? false) addonId,
    ];
    final interviewLevel = QuestionLevel
        .values[math.min(level.index + 1, QuestionLevel.values.length - 1)];
    final keptByTrack = {
      for (final trackId in interviewTrackIds)
        if (catalog.trackById(trackId) case final track?)
          trackId: keptTopics(track)?.toSet(),
    };
    final interviewQuestionIds = [
      for (final question in catalog.questions)
        if (keptByTrack.containsKey(question.trackId) &&
            (keptByTrack[question.trackId]?.contains(question.topicId) ??
                true) &&
            question.level.index <= interviewLevel.index)
          question.id,
    ];
    return Result.success(
      PositionDetail(
        position: position,
        option: option,
        level: level,
        learner: await _learner(progress),
        mockSetId: mockSetId,
        mockQuestionIds: mockSet?.questionIds ?? const [],
        mockIsPremium: !(mockSet?.isFree ?? true),
        roadmapId: roadmap.id,
        isCustom: roadmap.isCustom,
        interviewSetId: interviewTrackIds.isEmpty
            ? ''
            : ContentCatalog.fullInterviewSetId(interviewTrackIds.first),
        interviewQuestionIds: interviewQuestionIds,
        stages: interviewTrackIds.isEmpty
            ? const []
            : _stages(
                [
                  for (final question in catalog.questions)
                    if (keptByTrack.containsKey(question.trackId) &&
                        (keptByTrack[question.trackId]
                                ?.contains(question.topicId) ??
                            true))
                      question,
                ],
                setTrackId: interviewTrackIds.first,
                seed: roadmap.id,
                maxLevel: level,
                progress: progress,
              ),
        suggestedAddonIds: suggested,
        availableAddons: [
          ...addonTracks.where((track) => suggested.contains(track.id)),
          ...addonTracks.where((track) => !suggested.contains(track.id)),
        ],
        tracks: [
          for (final trackId in position.trackIdsFor(option))
            if (catalog.trackById(trackId) case final track?)
              _trackProgress(
                track,
                catalog,
                progress,
                level,
                isMain: option.trackIds.contains(trackId),
                topicIds: keptTopics(track),
              ),
          for (final addonId in roadmap.addonIds)
            if (catalog.trackById(addonId) case final track?
                when track.isAvailable)
              _trackProgress(
                track,
                catalog,
                progress,
                level,
                isMain: false,
                isAddon: true,
              ),
        ],
      ),
    );
  }

  /// Position id of the synthetic position describing a custom roadmap.
  static const String customPositionId = 'custom';

  PositionTrackProgress _trackProgress(
    Track track,
    ContentCatalog catalog,
    LearnerProgress progress,
    QuestionLevel level, {
    required bool isMain,
    bool isAddon = false,
    List<String>? topicIds,
  }) {
    final ids = [
      for (final question in catalog.questions)
        if (question.trackId == track.id &&
            question.level.index <= level.index &&
            (topicIds == null || topicIds.contains(question.topicId)))
          question.id,
    ];
    return PositionTrackProgress(
      track: track,
      isMain: isMain,
      isAddon: isAddon,
      topicIds: topicIds,
      total: ids.length,
      answered: (progress.completion(ids) * ids.length).round(),
    );
  }

  /// One stage per level up to [maxLevel], easiest first. A stage's
  /// questions (every language and topic of the roadmap) are mixed and split
  /// into lessons of at most [_lessonSize]; the order is fixed per roadmap
  /// ([seed]) so lessons stay the same between visits. A stage opens once
  /// the previous one is passed.
  static const int _lessonSize = 8;

  static List<RoadmapStage> _stages(
    Iterable<Question> pool, {
    required String setTrackId,
    required String seed,
    required QuestionLevel? maxLevel,
    required LearnerProgress progress,
  }) {
    final seedValue = seed.codeUnits
        .fold(17, (hash, unit) => (hash * 31 + unit) & 0x7fffffff);
    final stages = <RoadmapStage>[];
    for (final level in QuestionLevel.values) {
      if (maxLevel != null && level.index > maxLevel.index) break;
      final ids = [
        for (final question in pool)
          if (question.level == level) question.id,
      ]
        ..sort()
        ..shuffle(math.Random(seedValue + level.index));
      if (ids.isEmpty) continue;
      final count = (ids.length / _lessonSize).ceil();
      final size = (ids.length / count).ceil();
      final setId = ContentCatalog.levelSetId(setTrackId, level);
      stages.add(
        RoadmapStage(
          level: level,
          unlocked: stages.isEmpty || stages.last.passed,
          lessons: [
            for (var start = 0; start < ids.length; start += size)
              if (ids.sublist(start, math.min(start + size, ids.length))
                  case final chunk)
                RoadmapLesson(
                  setId: setId,
                  questionIds: chunk,
                  answered:
                      chunk.where(progress.latestStatus.containsKey).length,
                  correct: chunk
                      .where(
                        (id) =>
                            progress.latestStatus[id] == AnswerStatus.correct,
                      )
                      .length,
                ),
          ],
        ),
      );
    }
    return stages;
  }

  /// A code question of [trackId] not answered yet, the same all day; `null`
  /// once a daily puzzle was done today (any track) or when every code
  /// question has been answered.
  DailySnippet? _dailySnippet(
    String trackId,
    ContentCatalog catalog,
    Iterable<String> questionIds,
    LearnerProgress progress,
    List<SessionResult> results,
  ) {
    final now = _clock.now();
    final doneToday = results.any(
      (result) =>
          ContentCatalog.isDailySet(result.setId) &&
          result.submittedAt.year == now.year &&
          result.submittedAt.month == now.month &&
          result.submittedAt.day == now.day,
    );
    if (doneToday) return null;
    final candidates = [
      for (final id in questionIds)
        if (catalog.questionById(id) case final question?
            when question.code != null &&
                question.type != QuestionType.selfExplain &&
                !progress.latestStatus.containsKey(id))
          question,
    ]..sort((a, b) => a.id.compareTo(b.id));
    if (candidates.isEmpty) return null;
    final day = DateTime.utc(now.year, now.month, now.day)
        .difference(DateTime.utc(2024))
        .inDays;
    final question = candidates[day % candidates.length];
    return DailySnippet(
      questionId: question.id,
      setId: ContentCatalog.dailySetId(trackId),
      code: question.code!.source,
      question: question.prompt,
      rewardXp: LearnerProgress.xpPerCorrect,
    );
  }

  Future<LearnerProgress> _progress() async => LearnerProgress.fromResults(
        await _practiceRepository.getResults(),
        now: _clock.now(),
      );

  Future<LearnerSummary> _learner(LearnerProgress progress) async {
    final profile = _profileRepository.profile;
    final avatar = profile?.avatarFileName;
    return LearnerSummary(
      displayName: profile?.displayName ?? '',
      avatarPath:
          avatar == null ? null : await _profileRepository.avatarPath(avatar),
      experience: profile?.experience,
      daysToInterview: profile?.daysToInterview(_clock.now()),
      level: progress.level,
      xp: progress.xp,
      streakDays: progress.streakDays,
      practicedCount: progress.practicedCount,
      accuracyPercent: progress.accuracyPercent,
    );
  }

  Map<String, List<String>> _questionIdsByTopic(
    String trackId,
    ContentCatalog catalog, {
    required bool Function(QuestionLevel level) included,
  }) {
    final result = <String, List<String>>{};
    for (final question in catalog.questions) {
      if (question.trackId != trackId || !included(question.level)) continue;
      result.putIfAbsent(question.topicId, () => []).add(question.id);
    }
    return result;
  }

  QuizSetSummary _summarize(QuizSet set, ContentCatalog catalog) {
    final questions =
        set.questionIds.map(catalog.questionById).nonNulls.toList();
    return QuizSetSummary(
      set: set,
      topicIds: {for (final question in questions) question.topicId},
      levels: {for (final question in questions) question.level},
    );
  }
}
