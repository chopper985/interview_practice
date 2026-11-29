// Dart imports:
import 'dart:convert';
import 'dart:math' as math;

// Package imports:
import 'package:flutter_test/flutter_test.dart';

// Project imports:
import 'package:interview_practice/features/catalog/domain/entities/user_roadmap.dart';
import 'package:interview_practice/features/catalog/domain/usecase/get_explore_data.dart';
import 'package:interview_practice/features/catalog/domain/usecase/get_role_technologies.dart';
import 'package:interview_practice/features/catalog/domain/usecase/get_track_detail.dart';
import 'package:interview_practice/features/catalog/domain/usecase/saved_tracks.dart';
import 'package:interview_practice/features/catalog/domain/usecase/user_roadmaps.dart';
import 'package:interview_practice/features/catalog/presentation/cubit/explore_cubit.dart';
import 'package:interview_practice/features/catalog/presentation/cubit/position_detail_cubit.dart';
import 'package:interview_practice/features/catalog/presentation/cubit/roadmap_picker_cubit.dart';
import 'package:interview_practice/features/catalog/presentation/cubit/roadmaps_cubit.dart';
import 'package:interview_practice/features/content/data/parsers/content_parser.dart';
import 'package:interview_practice/features/content/domain/entities/content_catalog.dart';
import 'package:interview_practice/features/content/domain/entities/content_issue.dart';
import 'package:interview_practice/features/content/domain/entities/question.dart';
import 'package:interview_practice/features/content/domain/entities/quiz_set.dart';
import 'package:interview_practice/features/content/domain/usecase/validate_content.dart';
import 'package:interview_practice/features/practice/domain/usecase/practice_usecases.dart';
import 'package:interview_practice/features/practice/presentation/cubit/practice_cubit.dart';
import 'package:interview_practice/features/profile/domain/entities/learner_profile.dart';
import 'package:interview_practice/features/profile/domain/usecase/profile_usecases.dart';
import '../../helpers/open_practice_gate.dart';
import '../../helpers/test_graph.dart';
import '../content/content_test_data.dart';

/// Two available tracks: dart (q1 fresher, q2 junior, q3 middle) and sql
/// (s1 fresher), plus a Back-end position using dart as main and sql as core.
Map<String, String> positionData({List<String>? coreTrackIds}) {
  final tracks = validTracks();
  (tracks['tracks']! as List).add({
    'id': 'sql',
    'name': {'vi': 'SQL'},
    'order': 3,
    'available': true,
    'topics': [
      {
        'id': 'joins',
        'name': {'vi': 'JOIN'},
      },
    ],
  });
  return {
    ...files(
      tracks: tracks,
      questions: [
        choiceQuestion(),
        explainQuestion(),
        choiceQuestion(id: 'dart.q3')..['level'] = 'middle',
      ],
      sets: [
        set(),
        set(id: 'dart.pro', questionIds: ['dart.q3'])
          ..['accessPlanId'] = 'premium',
      ],
    ),
    'sql/questions.json': jsonEncode({
      'questions': [
        choiceQuestion(id: 'sql.s1')
          ..['trackId'] = 'sql'
          ..['topicId'] = 'joins',
      ],
    }),
    'sql/sets.json': jsonEncode({
      'sets': [
        set(id: 'sql.set1', questionIds: ['sql.s1'])..['trackId'] = 'sql',
      ],
    }),
    'positions.json': jsonEncode({
      'positions': [
        {
          'id': 'backend',
          'name': {'vi': 'Back-end', 'en': 'Back-end'},
          'options': [
            {
              'id': 'dart',
              'name': {'vi': 'Dart'},
              'trackIds': ['dart'],
            },
            {
              'id': 'manual',
              'name': {'vi': 'Chỉ kiến thức chung'},
              'trackIds': <String>[],
            },
          ],
          'coreTrackIds': coreTrackIds ?? ['sql'],
        },
      ],
    }),
  };
}

void main() {
  test('technologies are grouped by role: options, then shared core', () async {
    final graph = await TestGraph.create(data: positionData());
    final roles = await GetRoleTechnologies(graph.catalog)();
    expect(roles.map((r) => r.position.id), ['backend']);
    expect(roles.single.main.map((t) => t.track.id), ['dart']);
    expect(roles.single.shared.map((t) => t.track.id), ['sql']);
  });

  test('a core track that is also an option is listed once', () async {
    final graph = await TestGraph.create(
      data: positionData(coreTrackIds: ['sql', 'dart']),
    );
    final role = (await GetRoleTechnologies(graph.catalog)()).single;
    expect(role.main.map((t) => t.track.id), ['dart']);
    expect(role.shared.map((t) => t.track.id), ['sql']);
  });

  test('a position roadmap marks every track of its option as added', () async {
    final graph = await TestGraph.create(data: positionData());
    await AddPositionRoadmap(graph.roadmaps, graph.catalog)(
      'backend',
      'dart',
      QuestionLevel.junior,
    );
    final cubit = ExploreCubit(
      GetTracks(graph.catalog),
      GetExploreDashboard(graph.catalog),
      GetProfile(graph.profiles),
      OpenTrackRoadmap(graph.roadmaps, SuggestRoadmapLevel(graph.profiles)),
      GetRoleTechnologies(graph.catalog),
      GetUserRoadmaps(graph.roadmaps),
      GetTrackDetail(graph.catalog),
      WatchProgress(graph.catalog),
    );
    await cubit.load();
    final state = cubit.state as ExploreLoaded;
    expect(state.roadmapTrackIds, {'dart', 'sql'});
    expect(state.myTracks.map((t) => t.track.id), ['dart', 'sql']);
    await cubit.close();
  });

  group('ready-made and custom roadmaps', () {
    /// positionData + a Firebase add-on, the Back-end option keeping no dart
    /// topic and suggesting Firebase.
    Map<String, String> withAddon() {
      final data = positionData();
      final tracks = jsonDecode(data['tracks.json']!) as Map<String, dynamic>;
      (tracks['tracks'] as List).add({
        'id': 'firebase',
        'name': {'vi': 'Firebase'},
        'order': 9,
        'available': true,
        'category': 'addon',
        'topics': [
          {
            'id': 'auth',
            'name': {'vi': 'Auth'},
          },
        ],
      });
      final positions =
          jsonDecode(data['positions.json']!) as Map<String, dynamic>;
      final option = ((positions['positions'] as List).first['options'] as List)
          .first as Map<String, dynamic>;
      option['topics'] = {'dart': <String>[]};
      option['addons'] = ['firebase'];
      return {
        ...data,
        'tracks.json': jsonEncode(tracks),
        'positions.json': jsonEncode(positions),
        'firebase/questions.json': jsonEncode({
          'questions': [
            choiceQuestion(id: 'firebase.f1')
              ..['trackId'] = 'firebase'
              ..['topicId'] = 'auth',
          ],
        }),
        'firebase/sets.json': jsonEncode({
          'sets': [
            set(id: 'firebase.set1', questionIds: ['firebase.f1'])
              ..['trackId'] = 'firebase',
          ],
        }),
      };
    }

    test('content with add-ons and topic filters is valid', () async {
      final parsed = await const ContentParser().parse(readerOf(withAddon()));
      expect(parsed.issues, isEmpty);
      expect(const ValidateContent()(parsed.catalog), isEmpty);
    });

    test('a ready-made roadmap keeps only its topics and lists add-ons',
        () async {
      final graph = await TestGraph.create(data: withAddon());
      final roadmap = (await AddPositionRoadmap(graph.roadmaps, graph.catalog)(
        'backend',
        'dart',
        QuestionLevel.junior,
        addonIds: ['firebase'],
      ))!;
      final detail = (await graph.catalog.getRoadmapDetail(roadmap)).value!;
      final dart = detail.tracks.firstWhere((t) => t.track.id == 'dart');
      expect(dart.topicIds, isEmpty, reason: 'the option keeps no dart topic');
      expect(dart.total, 0);
      expect(detail.mockQuestionIds, isNot(contains('dart.q1')));
      expect(detail.addons.map((t) => t.track.id), ['firebase']);
      expect(detail.suggestedAddonIds, {'firebase'});
      expect(detail.availableAddons.map((t) => t.id), ['firebase']);
    });

    test('a custom roadmap merges its tracks, without a mock test', () async {
      final graph = await TestGraph.create(data: withAddon());
      final roadmap = await graph.roadmaps.addCustom(
        trackIds: ['sql', 'dart'],
        level: QuestionLevel.junior,
      );
      final detail = (await graph.catalog.getRoadmapDetail(roadmap)).value!;
      expect(detail.isCustom, isTrue);
      expect(detail.coreTracks.map((t) => t.track.id), ['sql', 'dart']);
      expect(detail.mockQuestionIds, isEmpty);
      expect(detail.option.name.resolve('vi'), 'SQL + Dart');

      final cubit = PositionDetailCubit(
        GetPositionDetail(graph.catalog),
        SetRoadmapAddons(graph.roadmaps),
        WatchProgress(graph.catalog),
      );
      await cubit.load(roadmap);
      await cubit.setAddons(['firebase']);
      final loaded = (cubit.state as PositionDetailLoaded).detail;
      expect(loaded.addons.map((t) => t.track.id), ['firebase']);
      expect(graph.roadmaps.active?.addonIds, ['firebase']);
      await cubit.close();
    });
  });

  group('topic roles', () {
    /// positionData with the sql "joins" topic limited to [roles].
    Map<String, String> sqlFor(List<String> roles) {
      final data = positionData();
      final tracks = jsonDecode(data['tracks.json']!) as Map<String, dynamic>;
      for (final track in tracks['tracks'] as List) {
        if (track['id'] == 'sql') {
          (track['topics'] as List).first['roles'] = roles;
        }
      }
      return {...data, 'tracks.json': jsonEncode(tracks)};
    }

    test('a topic for another position leaves the position mock test',
        () async {
      final graph = await TestGraph.create(data: sqlFor(['frontend']));
      final catalog = (await graph.content.loadCatalog()).value!;
      final mockId =
          ContentCatalog.positionSetId('backend', 'dart', QuestionLevel.junior);
      final mock = catalog.sets.firstWhere((set) => set.id == mockId);
      expect(mock.questionIds, isNot(contains('sql.s1')));
      expect(mock.questionIds, contains('dart.q1'));
    });

    test('track detail opened from a position keeps only its topics', () async {
      final graph = await TestGraph.create(data: sqlFor(['frontend']));
      final forBackend =
          (await graph.catalog.getTrackDetail('sql', positionId: 'backend'))
              .value!;
      expect(forBackend.questionIdsByTopic, isEmpty);
      expect(forBackend.sets, isEmpty, reason: 'its set uses a hidden topic');

      final forFrontend =
          (await graph.catalog.getTrackDetail('sql', positionId: 'frontend'))
              .value!;
      expect(forFrontend.questionIdsByTopic.keys, ['joins']);
      final any = (await graph.catalog.getTrackDetail('sql')).value!;
      expect(any.sets, hasLength(1));
    });

    test('roles must name known positions', () async {
      final parsed =
          await const ContentParser().parse(readerOf(sqlFor(['designer'])));
      expect(
        const ValidateContent()(parsed.catalog).map((issue) => issue.detail),
        contains('designer'),
      );
    });
  });

  group('content', () {
    test('positions are parsed and validated', () async {
      final parsed =
          await const ContentParser().parse(readerOf(positionData()));
      expect(parsed.issues, isEmpty);
      expect(const ValidateContent()(parsed.catalog), isEmpty);
      final position = parsed.catalog.positionById('backend')!;
      expect(position.trackIdsFor(position.optionById('dart')!), [
        'dart',
        'sql',
      ]);
    });

    test('a position may only use available tracks', () async {
      final parsed = await const ContentParser()
          .parse(readerOf(positionData(coreTrackIds: ['sql', 'go'])));
      final issues = const ValidateContent()(parsed.catalog);
      expect(
        issues.map((issue) => (issue.code, issue.detail)),
        [(ContentIssueCode.missingReference, 'go')],
      );
    });

    test('content without positions.json still parses', () async {
      final parsed = await const ContentParser().parse(readerOf(files()));
      expect(parsed.issues, isEmpty);
      expect(parsed.catalog.positions, isEmpty);
    });

    test('mock pools mix option and core tracks up to the level', () async {
      final catalog =
          (await const ContentParser().parse(readerOf(positionData())))
              .catalog
              .withTopicSets();
      QuizSet lookup(String id) =>
          catalog.sets.firstWhere((set) => set.id == id);

      final junior = lookup(
        ContentCatalog.positionSetId('backend', 'dart', QuestionLevel.junior),
      );
      expect(junior.questionIds, ['dart.q1', 'dart.q2', 'sql.s1']);
      expect(junior.isFree, isTrue);
      expect(junior.isGenerated, isTrue);
      expect(junior.durationMinutes, ContentCatalog.positionMockMinutes);

      final middle = lookup(
        ContentCatalog.positionSetId('backend', 'dart', QuestionLevel.middle),
      );
      expect(middle.questionIds, contains('dart.q3'));
      expect(middle.accessPlanId, ContentCatalog.premiumPlanId);

      final manual = lookup(
        ContentCatalog.positionSetId('backend', 'manual', QuestionLevel.junior),
      );
      expect(manual.questionIds, ['sql.s1'], reason: 'core tracks only');
      expect(catalog.setsOfTrack('dart').every((s) => !s.isGenerated), isTrue);
    });
  });

  group('position roadmaps', () {
    late TestGraph graph;

    setUp(() async {
      graph = await TestGraph.create(data: positionData());
    });

    test('adding uses the option main track as icon and is reused', () async {
      final add = AddPositionRoadmap(graph.roadmaps, graph.catalog);
      final roadmap = (await add('backend', 'dart', QuestionLevel.junior))!;
      expect(roadmap.isPosition, isTrue);
      expect(roadmap.trackId, 'dart');
      expect(roadmap.id, 'position:backend:dart:junior');

      final manual = (await add('backend', 'manual', QuestionLevel.fresher))!;
      expect(manual.trackId, 'sql', reason: 'no main track: first core one');

      await add('backend', 'dart', QuestionLevel.junior);
      expect(graph.roadmaps.roadmaps, hasLength(2));
      expect(graph.roadmaps.active?.id, 'position:backend:dart:junior');
      expect(await add('backend', 'nope', QuestionLevel.junior), isNull);
    });

    test('detail tracks progress per track and overall', () async {
      final practice = PracticeCubit(
        StartPractice(graph.practice, const OpenPracticeGate()),
        ResumePractice(graph.practice),
        SavePractice(graph.practice),
        SubmitPractice(graph.practice),
      );
      await practice.start('sql.set1');
      practice.selectOption('a');
      await practice.submit();
      await practice.close();

      final roadmap = (await AddPositionRoadmap(graph.roadmaps, graph.catalog)(
        'backend',
        'dart',
        QuestionLevel.junior,
      ))!;
      final cubit = PositionDetailCubit(
        GetPositionDetail(graph.catalog),
        SetRoadmapAddons(graph.roadmaps),
        WatchProgress(graph.catalog),
      );
      await cubit.load(roadmap);
      final detail = (cubit.state as PositionDetailLoaded).detail;

      expect(
        detail.tracks.map((t) => (t.track.id, t.isMain, t.answered, t.total)),
        [('dart', true, 0, 2), ('sql', false, 1, 1)],
      );
      expect(detail.total, 3);
      expect(detail.answered, 1);
      expect(detail.mockQuestionIds, ['dart.q1', 'dart.q2', 'sql.s1']);
      expect(detail.mockIsPremium, isFalse);
      await cubit.close();
    });

    test('mock test picks at most 20 random questions', () {
      final pool = List.generate(50, (i) => 'q$i');
      final picked =
          PositionDetailCubit.pickMockQuestions(pool, math.Random(3))!;
      expect(picked, hasLength(ContentCatalog.positionMockQuestions));
      expect(picked.toSet(), hasLength(ContentCatalog.positionMockQuestions));
      expect(PositionDetailCubit.pickMockQuestions(['a', 'b']), isNull);
    });

    test('picker position mode prefills from the profile role', () async {
      await graph.profiles.save(
        const ProfileFields(
          displayName: 'Lan',
          role: TargetRole.backend,
          experience: ExperienceLevel.junior,
          techStack: ['dart'],
        ),
      );
      final cubit = RoadmapPickerCubit(
        GetTracks(graph.catalog),
        GetSavedTrackIds(graph.saved),
        GetUserRoadmaps(graph.roadmaps),
        SuggestRoadmapLevel(graph.profiles),
        GetProfile(graph.profiles),
        GetPositions(graph.catalog),
        AddPositionRoadmap(graph.roadmaps, graph.catalog),
        AddCustomRoadmap(graph.roadmaps),
      );
      await cubit.load();
      cubit.selectMode(RoadmapPickerMode.position);
      var state = cubit.state as RoadmapPickerLoaded;
      expect(state.positionId, 'backend');
      expect(state.optionId, 'dart', reason: 'matches the profile stack');
      expect(state.positionTrackIds, ['dart', 'sql']);
      expect(state.canConfirm, isTrue);

      cubit.selectOption('manual');
      await cubit.confirm();
      state = cubit.state as RoadmapPickerLoaded;
      expect(state.done, isTrue);
      expect(graph.roadmaps.active?.id, 'position:backend:manual:junior');
      await cubit.close();
    });

    test('roadmaps tab lists position roadmaps with their position', () async {
      await AddPositionRoadmap(graph.roadmaps, graph.catalog)(
        'backend',
        'dart',
        QuestionLevel.fresher,
      );
      final cubit = RoadmapsCubit(
        GetUserRoadmaps(graph.roadmaps),
        SelectUserRoadmap(graph.roadmaps),
        RemoveUserRoadmap(graph.roadmaps),
        GetTracks(graph.catalog),
        GetExploreDashboard(graph.catalog),
        GetPositions(graph.catalog),
        WatchProgress(graph.catalog),
      );
      await cubit.load();
      final state = cubit.state as RoadmapsLoaded;
      expect(state.active?.isPosition, isTrue);
      expect(state.positions.keys, ['backend']);
      await cubit.close();
    });

    test('position roadmaps survive storage round trip', () async {
      await AddPositionRoadmap(graph.roadmaps, graph.catalog)(
        'backend',
        'dart',
        QuestionLevel.junior,
      );
      final stored = graph.roadmapsLocal.read().roadmaps.single;
      expect(
        stored,
        isA<UserRoadmap>()
            .having((r) => r.positionId, 'positionId', 'backend')
            .having((r) => r.optionId, 'optionId', 'dart'),
      );
    });
  });
}
