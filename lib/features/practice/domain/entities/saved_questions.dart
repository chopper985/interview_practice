// Package imports:
import 'package:freezed_annotation/freezed_annotation.dart';

// Project imports:
import 'package:interview_practice/features/content/domain/entities/question.dart';
import 'package:interview_practice/features/content/domain/entities/track.dart';

part 'saved_questions.freezed.dart';

/// Saved questions of one track, most recently saved first.
@freezed
abstract class SavedQuestionGroup with _$SavedQuestionGroup {
  const SavedQuestionGroup._();

  const factory SavedQuestionGroup({
    required Track track,
    required List<Question> questions,
  }) = _SavedQuestionGroup;

  /// Questions of one practice run from this group (newest first).
  List<String> get practiceIds => [
        for (final question
            in questions.take(SavedQuestions.maxPerSession))
          question.id,
      ];
}

/// Every saved question grouped by track; the group with the latest save
/// comes first.
@freezed
abstract class SavedQuestions with _$SavedQuestions {
  const SavedQuestions._();

  /// Questions practised at most in one run from a group.
  static const int maxPerSession = 30;

  const factory SavedQuestions({
    @Default(<SavedQuestionGroup>[]) List<SavedQuestionGroup> groups,
  }) = _SavedQuestions;

  int get total => groups.fold(0, (sum, group) => sum + group.questions.length);

  bool get isEmpty => groups.isEmpty;
}
