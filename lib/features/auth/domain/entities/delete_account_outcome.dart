// Package imports:
import 'package:freezed_annotation/freezed_annotation.dart';

// Project imports:
import 'package:interview_practice/features/auth/domain/entities/auth_failure.dart';

part 'delete_account_outcome.freezed.dart';

/// Result of deleting the account.
@freezed
sealed class DeleteAccountOutcome with _$DeleteAccountOutcome {
  /// Account, cloud data and device data are gone.
  const factory DeleteAccountOutcome.deleted() = AccountDeleted;

  /// The learner closed the confirmation sign-in: nothing was deleted.
  const factory DeleteAccountOutcome.cancelled() = AccountDeleteCancelled;

  /// Nothing was deleted (or the cloud copy was restored).
  const factory DeleteAccountOutcome.failed(AuthFailure failure) =
      AccountDeleteFailed;
}
