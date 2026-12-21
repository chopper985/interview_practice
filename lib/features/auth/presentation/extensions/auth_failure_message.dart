// Project imports:
import 'package:hirebound/core/app/languages/data/localization.dart';
import 'package:hirebound/features/auth/domain/entities/auth_failure.dart';

extension AuthFailureMessage on AuthFailure {
  String get message => switch (code) {
        AuthFailureCode.invalidPhoneNumber => Strings.errorInvalidPhone,
        AuthFailureCode.invalidCode => Strings.authErrorInvalidCode,
        AuthFailureCode.codeExpired => Strings.authErrorCodeExpired,
        AuthFailureCode.tooManyRequests => Strings.authErrorTooMany,
        AuthFailureCode.network => Strings.errorNetwork,
        AuthFailureCode.requiresRecentLogin => Strings.authErrorRecentLogin,
        AuthFailureCode.userMismatch => Strings.authErrorUserMismatch,
        AuthFailureCode.accountExistsWithOtherProvider =>
          Strings.authErrorOtherProvider,
        AuthFailureCode.accountInUse => Strings.authErrorAccountInUse,
        AuthFailureCode.notConfigured => Strings.authErrorNotConfigured,
        AuthFailureCode.unknown => Strings.authErrorUnknown,
      }
          .i18n;
}
