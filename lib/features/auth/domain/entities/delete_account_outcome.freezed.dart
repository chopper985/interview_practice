// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'delete_account_outcome.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DeleteAccountOutcome {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is DeleteAccountOutcome);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'DeleteAccountOutcome()';
  }
}

/// @nodoc
class $DeleteAccountOutcomeCopyWith<$Res> {
  $DeleteAccountOutcomeCopyWith(
      DeleteAccountOutcome _, $Res Function(DeleteAccountOutcome) __);
}

/// Adds pattern-matching-related methods to [DeleteAccountOutcome].
extension DeleteAccountOutcomePatterns on DeleteAccountOutcome {
  /// A variant of `map` that fallback to returning `orElse`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(AccountDeleted value)? deleted,
    TResult Function(AccountDeleteCancelled value)? cancelled,
    TResult Function(AccountDeleteFailed value)? failed,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case AccountDeleted() when deleted != null:
        return deleted(_that);
      case AccountDeleteCancelled() when cancelled != null:
        return cancelled(_that);
      case AccountDeleteFailed() when failed != null:
        return failed(_that);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// Callbacks receives the raw object, upcasted.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case final Subclass2 value:
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(AccountDeleted value) deleted,
    required TResult Function(AccountDeleteCancelled value) cancelled,
    required TResult Function(AccountDeleteFailed value) failed,
  }) {
    final _that = this;
    switch (_that) {
      case AccountDeleted():
        return deleted(_that);
      case AccountDeleteCancelled():
        return cancelled(_that);
      case AccountDeleteFailed():
        return failed(_that);
    }
  }

  /// A variant of `map` that fallback to returning `null`.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case final Subclass value:
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(AccountDeleted value)? deleted,
    TResult? Function(AccountDeleteCancelled value)? cancelled,
    TResult? Function(AccountDeleteFailed value)? failed,
  }) {
    final _that = this;
    switch (_that) {
      case AccountDeleted() when deleted != null:
        return deleted(_that);
      case AccountDeleteCancelled() when cancelled != null:
        return cancelled(_that);
      case AccountDeleteFailed() when failed != null:
        return failed(_that);
      case _:
        return null;
    }
  }

  /// A variant of `when` that fallback to an `orElse` callback.
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return orElse();
  /// }
  /// ```

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? deleted,
    TResult Function()? cancelled,
    TResult Function(AuthFailure failure)? failed,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case AccountDeleted() when deleted != null:
        return deleted();
      case AccountDeleteCancelled() when cancelled != null:
        return cancelled();
      case AccountDeleteFailed() when failed != null:
        return failed(_that.failure);
      case _:
        return orElse();
    }
  }

  /// A `switch`-like method, using callbacks.
  ///
  /// As opposed to `map`, this offers destructuring.
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case Subclass2(:final field2):
  ///     return ...;
  /// }
  /// ```

  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() deleted,
    required TResult Function() cancelled,
    required TResult Function(AuthFailure failure) failed,
  }) {
    final _that = this;
    switch (_that) {
      case AccountDeleted():
        return deleted();
      case AccountDeleteCancelled():
        return cancelled();
      case AccountDeleteFailed():
        return failed(_that.failure);
    }
  }

  /// A variant of `when` that fallback to returning `null`
  ///
  /// It is equivalent to doing:
  /// ```dart
  /// switch (sealedClass) {
  ///   case Subclass(:final field):
  ///     return ...;
  ///   case _:
  ///     return null;
  /// }
  /// ```

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? deleted,
    TResult? Function()? cancelled,
    TResult? Function(AuthFailure failure)? failed,
  }) {
    final _that = this;
    switch (_that) {
      case AccountDeleted() when deleted != null:
        return deleted();
      case AccountDeleteCancelled() when cancelled != null:
        return cancelled();
      case AccountDeleteFailed() when failed != null:
        return failed(_that.failure);
      case _:
        return null;
    }
  }
}

/// @nodoc

class AccountDeleted implements DeleteAccountOutcome {
  const AccountDeleted();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is AccountDeleted);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'DeleteAccountOutcome.deleted()';
  }
}

/// @nodoc

class AccountDeleteCancelled implements DeleteAccountOutcome {
  const AccountDeleteCancelled();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is AccountDeleteCancelled);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'DeleteAccountOutcome.cancelled()';
  }
}

/// @nodoc

class AccountDeleteFailed implements DeleteAccountOutcome {
  const AccountDeleteFailed(this.failure);

  final AuthFailure failure;

  /// Create a copy of DeleteAccountOutcome
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AccountDeleteFailedCopyWith<AccountDeleteFailed> get copyWith =>
      _$AccountDeleteFailedCopyWithImpl<AccountDeleteFailed>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AccountDeleteFailed &&
            (identical(other.failure, failure) || other.failure == failure));
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, failure);
  }

  @override
  String toString() {
    return 'DeleteAccountOutcome.failed(failure: $failure)';
  }
}

/// @nodoc
abstract mixin class $AccountDeleteFailedCopyWith<$Res>
    implements $DeleteAccountOutcomeCopyWith<$Res> {
  factory $AccountDeleteFailedCopyWith(
          AccountDeleteFailed value, $Res Function(AccountDeleteFailed) _then) =
      _$AccountDeleteFailedCopyWithImpl;
  @useResult
  $Res call({AuthFailure failure});
}

/// @nodoc
class _$AccountDeleteFailedCopyWithImpl<$Res>
    implements $AccountDeleteFailedCopyWith<$Res> {
  _$AccountDeleteFailedCopyWithImpl(this._self, this._then);

  final AccountDeleteFailed _self;
  final $Res Function(AccountDeleteFailed) _then;

  /// Create a copy of DeleteAccountOutcome
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? failure = null,
  }) {
    return _then(AccountDeleteFailed(
      null == failure
          ? _self.failure
          : failure // ignore: cast_nullable_to_non_nullable
              as AuthFailure,
    ));
  }
}

// dart format on
