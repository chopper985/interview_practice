// Package imports:
import 'package:injectable/injectable.dart';

// Project imports:
import 'package:interview_practice/core/helpers/app_clock.dart';
import 'package:interview_practice/features/catalog/domain/entities/learner_progress.dart';
import 'package:interview_practice/features/practice/domain/repositories/practice_repository.dart';
import 'package:interview_practice/features/practice/domain/usecase/get_review_queue.dart';
import 'package:interview_practice/features/profile/domain/entities/learner_profile.dart';
import 'package:interview_practice/features/profile/domain/repositories/profile_repository.dart';
import 'package:interview_practice/features/reminder/domain/entities/enums/index.dart';
import 'package:interview_practice/features/reminder/domain/entities/reminder_message.dart';
import 'package:interview_practice/features/reminder/domain/entities/reminder_settings.dart';

/// The reminders of the next [days] days at the chosen time. Today's is
/// skipped once the learner practiced today or the time has passed. Each
/// message says what matters most: the interview countdown, reviews due
/// today, the streak to keep, else a generic nudge.
///
/// Independently of the daily reminders, an alert is planned
/// [ProfileFields.interviewReminderLead] before the interview when the
/// learner turned it on in the profile.
@injectable
class PlanReminders {
  static const int days = 7;

  final AppClock _clock;
  final ProfileRepository _profileRepository;
  final PracticeRepository _practiceRepository;
  final GetReviewQueue _getReviewQueue;

  PlanReminders(
    this._clock,
    this._profileRepository,
    this._practiceRepository,
    this._getReviewQueue,
  );

  Future<List<ReminderMessage>> call(ReminderSettings settings) async {
    final now = _clock.now();
    final alert = _interviewAlert(now);
    if (!settings.enabled) return [if (alert != null) alert];
    final today = DateTime(now.year, now.month, now.day);
    final results = await _practiceRepository.getResults();
    final practicedToday = results.any((result) {
      final at = result.submittedAt;
      return DateTime(at.year, at.month, at.day) == today;
    });
    final streak = LearnerProgress.fromResults(results, now: now).streakDays;
    final reviewDue = (await _getReviewQueue()).dueCount;
    final interview = _profileRepository.profile?.interviewDate;

    final messages = <ReminderMessage>[];
    for (var day = 0; day < days; day++) {
      final date = today.add(Duration(days: day));
      final at = DateTime(
        date.year,
        date.month,
        date.day,
        settings.hour,
        settings.minute,
      );
      if (day == 0 && (practicedToday || !at.isAfter(now))) continue;
      final daysLeft = interview == null
          ? null
          : DateTime(interview.year, interview.month, interview.day)
              .difference(date)
              .inDays;
      if (daysLeft != null && daysLeft >= 0) {
        messages.add(
          ReminderMessage(
            at: at,
            kind: ReminderKind.interviewCountdown,
            count: daysLeft,
          ),
        );
      } else if (day == 0 && reviewDue > 0) {
        messages.add(
          ReminderMessage(at: at, kind: ReminderKind.reviewDue, count: reviewDue),
        );
      } else if (day == 0 && streak > 0) {
        messages.add(
          ReminderMessage(at: at, kind: ReminderKind.streak, count: streak),
        );
      } else {
        messages.add(
          ReminderMessage(at: at, kind: ReminderKind.generic, count: day % 3),
        );
      }
    }
    if (alert != null) messages.add(alert);
    return messages;
  }

  ReminderMessage? _interviewAlert(DateTime now) {
    final profile = _profileRepository.profile;
    final interview = profile?.interviewDate;
    if (profile == null || interview == null) return null;
    if (!profile.remindBeforeInterview) return null;
    const lead = ProfileFields.interviewReminderLead;
    final at = interview.subtract(lead);
    if (!at.isAfter(now)) return null;
    return ReminderMessage(
      at: at,
      kind: ReminderKind.interviewSoon,
      count: lead.inHours,
    );
  }
}
