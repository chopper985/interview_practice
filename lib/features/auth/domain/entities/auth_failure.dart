// Project imports:
import 'package:hirebound/core/error/failure.dart';

enum AuthFailureCode {
  invalidPhoneNumber,
  invalidCode,
  codeExpired,
  tooManyRequests,
  network,

  /// Deleting needs a fresh sign-in (Firebase `requires-recent-login`).
  requiresRecentLogin,

  /// Re-authentication picked a different account than the signed-in one.
  userMismatch,

  /// The email already belongs to an account with another provider.
  accountExistsWithOtherProvider,

  /// The account already has data, and switching to it was not allowed
  /// (the guest bought a plan that would not move along).
  accountInUse,

  /// The provider is not configured for this build (missing OAuth client / SHA).
  notConfigured,
  unknown,
}

class AuthFailure extends Failure {
  final AuthFailureCode code;

  /// Platform message, for logs only.
  final String? detail;

  AuthFailure(this.code, [this.detail]);

  @override
  List<Object> get props => [code, detail ?? ''];
}
