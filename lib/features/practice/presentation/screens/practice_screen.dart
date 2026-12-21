// Dart imports:
import 'dart:async';

// Package imports:
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

// Project imports:
import 'package:hirebound/core/app/colors/app_palette.dart';
import 'package:hirebound/core/app/languages/data/localization.dart';
import 'package:hirebound/core/app/themes/data/app_text.dart';
import 'package:hirebound/core/injection/injection_container.dart';
import 'package:hirebound/core/navigator/app_router.dart';
import 'package:hirebound/core/utils/sizer/design_size.dart';
import 'package:hirebound/core/utils/widgets/app_badge.dart';
import 'package:hirebound/core/utils/widgets/app_toast.dart';
import 'package:hirebound/features/ads/domain/usecase/ads_usecases.dart';
import 'package:hirebound/features/content/domain/entities/question.dart';
import 'package:hirebound/features/content/presentation/extensions/localized_text_extension.dart';
import 'package:hirebound/features/content/presentation/extensions/question_level_label.dart';
import 'package:hirebound/features/practice/domain/entities/practice_bundle.dart';
import 'package:hirebound/features/practice/domain/repositories/practice_gate.dart';
import 'package:hirebound/features/practice/presentation/cubit/practice_cubit.dart';
import 'package:hirebound/features/practice/presentation/widgets/code_block.dart';
import 'package:hirebound/features/practice/presentation/widgets/practice_header.dart';
import 'package:hirebound/features/practice/presentation/widgets/practice_note_box.dart';
import 'package:hirebound/features/practice/presentation/widgets/practice_option_tile.dart';
import 'package:hirebound/features/practice/presentation/widgets/practice_step_tracker.dart';
import 'package:hirebound/features/practice/presentation/widgets/self_rating_panel.dart';
import 'package:hirebound/features/premium/presentation/cubit/quota_cubit.dart';

/// "Làm bài - Câu hỏi phỏng vấn": one question at a time.
class PracticeScreen extends StatefulWidget {
  const PracticeScreen({super.key});

  @override
  State<PracticeScreen> createState() => _PracticeScreenState();
}

class _PracticeScreenState extends State<PracticeScreen> {
  final ScrollController _scroll = ScrollController();

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  /// A natural break for an occasional interstitial (free plan), then the
  /// result.
  Future<void> _showResult(BuildContext context, String sessionId) async {
    await getIt<ShowInterstitialAfterSession>()();
    if (!context.mounted) return;
    ResultRoute(sessionId: sessionId).pushReplacement(context);
  }

  void _onStateChanged(BuildContext context, PracticeState state) {
    if (state is PracticeSubmitted) {
      unawaited(_showResult(context, state.sessionId));
    } else if (state is PracticeInProgress && _scroll.hasClients) {
      _scroll.jumpTo(0);
    }
  }

  Future<void> _confirmLeave(BuildContext context) async {
    // The session was counted when it started; leaving does not give it
    // back, so show what is left for today.
    final quota = context.read<QuotaCubit>().state;
    final remaining = (quota.isPremium
            ? Strings.practiceLeaveRemaining
            : Strings.practiceLeaveRemainingFree)
        .i18n
        .fill([quota.remainingToday, quota.dailyLimit]);
    final leave = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppPalette.surfaceContainer,
        title: Text(
          Strings.practiceLeaveTitle.i18n,
          style: AppText.sans(16, height: 22, weight: FontWeight.w600),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              Strings.practiceLeaveMessage.i18n,
              style: AppText.sans(
                13,
                height: 18,
                color: AppPalette.onSurfaceVariant,
              ),
            ),
            SizedBox(height: 12.dsp),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(12.dsp),
              decoration: BoxDecoration(
                color: AppPalette.surfaceHigh,
                borderRadius: BorderRadius.circular(8.dsp),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    remaining,
                    style: AppText.sans(
                      13,
                      height: 18,
                      weight: FontWeight.w600,
                      color: quota.remainingToday == 0
                          ? AppPalette.error
                          : AppPalette.primary,
                    ),
                  ),
                  if (quota.extraSessions > 0)
                    Text(
                      Strings.planExtra.i18n.fill([quota.extraSessions]),
                      style: AppText.sans(
                        12,
                        height: 16,
                        color: AppPalette.onSurfaceVariant,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(
              Strings.practiceLeaveCancel.i18n,
              style: AppText.sans(13, weight: FontWeight.w600),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(
              Strings.practiceLeaveConfirm.i18n,
              style: AppText.sans(
                13,
                weight: FontWeight.w600,
                color: AppPalette.error,
              ),
            ),
          ),
        ],
      ),
    );
    if ((leave ?? false) && context.mounted) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppPalette.surface,
      body: BlocConsumer<PracticeCubit, PracticeState>(
        listenWhen: (previous, current) =>
            current is PracticeSubmitted ||
            (previous is PracticeInProgress &&
                current is PracticeInProgress &&
                previous.bundle.session.currentIndex !=
                    current.bundle.session.currentIndex),
        listener: _onStateChanged,
        builder: (context, state) => switch (state) {
          PracticeInProgress(:final bundle, :final currentSaved) => PopScope(
              canPop: false,
              onPopInvokedWithResult: (didPop, _) {
                if (!didPop) _confirmLeave(context);
              },
              child: _InProgress(
                bundle: bundle,
                saved: currentSaved,
                scroll: _scroll,
                onBack: () => _confirmLeave(context),
              ),
            ),
          PracticeNotFound() => const _NotFound(),
          PracticeLocked(:final reason) => _Locked(reason: reason),
          PracticeLoading() || PracticeSubmitted() => const Center(
              child: CircularProgressIndicator(color: AppPalette.primary),
            ),
        },
      ),
    );
  }
}

class _InProgress extends StatelessWidget {
  final PracticeBundle bundle;
  final ScrollController scroll;
  final VoidCallback onBack;

  /// The current question is saved for later practice.
  final bool saved;

  const _InProgress({
    required this.bundle,
    required this.saved,
    required this.scroll,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PracticeCubit>();
    final session = bundle.session;
    final question = bundle.currentQuestion;
    final selectedId = session.answers[question.id];
    final topic = bundle.track.topicById(question.topicId);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        PracticeHeader(bundle: bundle, onClose: onBack),
        PracticeStepTracker(
          session: session,
          typeLabel: _typeLabel(question.type),
          saved: saved,
          onToggleSaved: () async {
            final nowSaved = await cubit.toggleSaved();
            if (nowSaved == null) return;
            AppToast.info(
              nowSaved
                  ? Strings.practiceQuestionSaved.i18n
                  : Strings.practiceQuestionUnsaved.i18n,
            );
          },
          onTimeout: () => cubit.submit(timedOut: true),
        ),
        Expanded(
          child: SingleChildScrollView(
            controller: scroll,
            padding: EdgeInsets.fromLTRB(16.dsp, 0, 16.dsp, 24.dsp),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Wrap(
                  spacing: 8.dsp,
                  runSpacing: 8.dsp,
                  children: [
                    AppBadge(
                      label: topic?.name.text ?? bundle.track.name.text,
                      uppercase: true,
                      background: AppPalette.primaryContainer,
                      foreground: AppPalette.primary,
                    ),
                    AppBadge(
                      label: Strings.practiceDifficulty.i18n
                          .fill([_levelLabel(question.level)]),
                      background: AppPalette.surfaceHigh,
                      foreground: AppPalette.onSurfaceVariant,
                    ),
                  ],
                ),
                SizedBox(height: 12.dsp),
                Text(
                  question.prompt.text,
                  style: AppText.sans(16, height: 22, weight: FontWeight.w600),
                ),
                if (question.code case final code?) ...[
                  SizedBox(height: 16.dsp),
                  CodeBlock(snippet: code, fileStem: question.topicId),
                ],
                SizedBox(height: 24.dsp),
                if (question.type.isAutoGraded)
                  for (final (index, option) in question.options.indexed) ...[
                    if (index > 0) SizedBox(height: 12.dsp),
                    PracticeOptionTile(
                      letter: String.fromCharCode(65 + index),
                      text: option.text.text,
                      selected: option.id == selectedId,
                      onTap: () => cubit.selectOption(option.id),
                    ),
                  ]
                else ...[
                  PracticeNoteBox(
                    icon: Icons.record_voice_over_outlined,
                    iconColor: AppPalette.purple,
                    background: AppPalette.purpleContainer,
                    text: Strings.practiceSelfExplainHint.i18n,
                  ),
                  SizedBox(height: 12.dsp),
                  SelfRatingPanel(
                    keyPoints: [
                      for (final point in question.keyPoints) point.text,
                    ],
                    rating: selectedId,
                    onRate: cubit.selectOption,
                  ),
                ],
                SizedBox(height: 24.dsp),
                PracticeNoteBox(
                  icon: Icons.lightbulb_outline,
                  label: Strings.practiceTipLabel.i18n,
                  text: _tip(question.type),
                ),
              ],
            ),
          ),
        ),
        _Footer(
          isLast: session.isLastQuestion,
          onPressed: session.isLastQuestion ? cubit.submit : cubit.next,
          onPrevious: session.currentIndex > 0 ? cubit.previous : null,
        ),
      ],
    );
  }

  static String _typeLabel(QuestionType type) => switch (type) {
        QuestionType.multipleChoice => Strings.practiceTypeMultipleChoice.i18n,
        QuestionType.outputPrediction =>
          Strings.practiceTypeOutputPrediction.i18n,
        QuestionType.findBug => Strings.practiceTypeFindBug.i18n,
        QuestionType.selfExplain => Strings.practiceTypeSelfExplain.i18n,
      };

  static String _tip(QuestionType type) => switch (type) {
        QuestionType.multipleChoice => Strings.practiceTipMultipleChoice.i18n,
        QuestionType.outputPrediction =>
          Strings.practiceTipOutputPrediction.i18n,
        QuestionType.findBug => Strings.practiceTipFindBug.i18n,
        QuestionType.selfExplain => Strings.practiceTipSelfExplain.i18n,
      };

  static String _levelLabel(QuestionLevel level) => level.label;
}

class _Footer extends StatelessWidget {
  final bool isLast;
  final VoidCallback onPressed;

  /// Back to the previous question; `null` on the first one.
  final VoidCallback? onPrevious;

  const _Footer({
    required this.isLast,
    required this.onPressed,
    this.onPrevious,
  });

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(8.dsp);
    return Container(
      decoration: const BoxDecoration(
        color: AppPalette.surface,
        border: Border(top: BorderSide(color: AppPalette.surfaceLow)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.all(12.dsp),
          child: Row(
            children: [
              if (onPrevious case final onPrevious?) ...[
                Tooltip(
                  message: Strings.practicePrevious.i18n,
                  child: Material(
                    color: AppPalette.surfaceLow,
                    borderRadius: radius,
                    child: InkWell(
                      onTap: onPrevious,
                      borderRadius: radius,
                      child: SizedBox.square(
                        dimension: 56.dsp,
                        child: Icon(
                          Icons.arrow_back,
                          size: 20.dsp,
                          color: AppPalette.onSurface,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 12.dsp),
              ],
              Expanded(child: _primary(radius)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _primary(BorderRadius radius) => DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: radius,
          boxShadow: [
            BoxShadow(
              color: AppPalette.primaryStrong.withValues(alpha: 0.3),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Material(
          color: AppPalette.primaryStrong,
          borderRadius: radius,
          child: InkWell(
            onTap: onPressed,
            borderRadius: radius,
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: 56.dsp),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 16.dsp,
                  vertical: 8.dsp,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                      child: Text(
                        isLast
                            ? Strings.practiceSubmit.i18n
                            : Strings.practiceNext.i18n,
                        textAlign: TextAlign.center,
                        style: AppText.sans(
                          15,
                          height: 22,
                          weight: FontWeight.w600,
                          color: AppPalette.onPrimaryStrong,
                        ),
                      ),
                    ),
                    SizedBox(width: 8.dsp),
                    Icon(
                      isLast ? Icons.check : Icons.arrow_forward,
                      size: 18.dsp,
                      color: AppPalette.onPrimaryStrong,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
}

class _NotFound extends StatelessWidget {
  const _NotFound();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: Padding(
          padding: EdgeInsets.all(24.dsp),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                Strings.practiceNotFound.i18n,
                textAlign: TextAlign.center,
                style: AppText.sans(15, height: 22, weight: FontWeight.w600),
              ),
              SizedBox(height: 16.dsp),
              TextButton(
                onPressed: () => context.pop(),
                child: Text(
                  Strings.practiceBack.i18n,
                  style: AppText.sans(
                    13,
                    weight: FontWeight.w600,
                    color: AppPalette.primary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The plan does not allow this session: explains why and opens the plans.
class _Locked extends StatelessWidget {
  final PracticeDenial reason;

  const _Locked({required this.reason});

  @override
  Widget build(BuildContext context) {
    final premiumLevel = reason == PracticeDenial.premiumLevel;
    final quota = context.watch<QuotaCubit>().state;
    return SafeArea(
      child: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24.dsp),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                premiumLevel
                    ? Icons.workspace_premium_rounded
                    : Icons.hourglass_bottom_rounded,
                size: 48.dsp,
                color:
                    premiumLevel ? AppPalette.purpleDeep : AppPalette.primary,
              ),
              SizedBox(height: 16.dsp),
              Text(
                premiumLevel
                    ? Strings.lockedPremiumTitle.i18n
                    : Strings.lockedQuotaTitle.i18n,
                textAlign: TextAlign.center,
                style: AppText.sans(18, height: 24, weight: FontWeight.w700),
              ),
              SizedBox(height: 8.dsp),
              Text(
                premiumLevel
                    ? Strings.lockedPremiumMessage.i18n
                    : Strings.lockedQuotaMessage.i18n.fill([quota.dailyLimit]),
                textAlign: TextAlign.center,
                style: AppText.sans(
                  13,
                  height: 18,
                  color: AppPalette.onSurfaceVariant,
                ),
              ),
              SizedBox(height: 24.dsp),
              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: AppPalette.primaryStrong,
                  foregroundColor: AppPalette.onPrimaryStrong,
                  minimumSize: Size(200.dsp, 48.dsp),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.dsp),
                  ),
                ),
                onPressed: () => const PaywallRoute().pushReplacement(context),
                child: Text(
                  Strings.lockedSeePlans.i18n,
                  style: AppText.sans(
                    14,
                    weight: FontWeight.w600,
                    color: AppPalette.onPrimaryStrong,
                  ),
                ),
              ),
              SizedBox(height: 8.dsp),
              TextButton(
                onPressed: () => context.pop(),
                child: Text(
                  Strings.practiceBack.i18n,
                  style: AppText.sans(
                    13,
                    weight: FontWeight.w600,
                    color: AppPalette.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
