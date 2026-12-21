// Project imports:
import 'package:hirebound/features/auth/domain/entities/auth_failure.dart';
import 'package:hirebound/features/auth/domain/entities/auth_results.dart';
import 'package:hirebound/features/auth/domain/entities/auth_user.dart';

abstract class AuthRepository {
  AuthUser? get currentUser;

  Stream<AuthUser?> get userChanges;

  /// Signs in anonymously when no account exists yet, so every install has a
  /// uid to link later. No-op when Firebase is not configured.
  Future<void> ensureSignedIn();

  /// Links Google to the current (anonymous) account, or signs in to the
  /// existing account that already uses it. With [allowSwitch] `false` the
  /// existing account is refused with [AuthFailureCode.accountInUse] and the
  /// guest account is kept (a guest who bought a plan keeps it).
  Future<SignInResult> signInWithGoogle({bool allowSwitch = true});

  /// Same as [signInWithGoogle], with a Facebook account.
  Future<SignInResult> signInWithFacebook({bool allowSwitch = true});

  /// Sends an SMS code to [phoneNumber] in E.164 form (`+84912345678`).
  Future<PhoneCodeRequest> requestPhoneCode(
    String phoneNumber, {
    int? resendToken,
  });

  /// Links (or signs in with) the phone number using the received code.
  Future<SignInResult> confirmPhoneCode(String verificationId, String code);

  /// Signs out, then starts a fresh anonymous account.
  Future<void> signOut();

  /// Confirms the learner's identity again with the provider they signed in
  /// with (Google or Facebook), so a sensitive action such as deleting the
  /// account is allowed. Phone-only accounts fail with
  /// [AuthFailureCode.requiresRecentLogin].
  Future<SignInResult> reauthenticate();

  /// Deletes the account itself (cloud data is removed by the caller first).
  /// Returns a failure with [AuthFailureCode.requiresRecentLogin] when the
  /// learner must sign in again before deleting.
  Future<AuthFailure?> deleteAccount();
}
