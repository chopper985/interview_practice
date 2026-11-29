// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reminder_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReminderState {
  ReminderSettings get settings;

  /// Turning reminders on was refused by the OS permission prompt.
  bool get permissionDenied;
  bool get saving;

  /// Create a copy of ReminderState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ReminderStateCopyWith<ReminderState> get copyWith =>
      _$ReminderStateCopyWithImpl<ReminderState>(
          this as ReminderState, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as ReminderState;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ReminderState &&
            (identical(other.settings, _this.settings) ||
                other.settings == _this.settings) &&
            (identical(other.permissionDenied, _this.permissionDenied) ||
                other.permissionDenied == _this.permissionDenied) &&
            (identical(other.saving, _this.saving) ||
                other.saving == _this.saving));
  }

  @override
  int get hashCode {
    final _this = this as ReminderState;
    return Object.hash(
        runtimeType, _this.settings, _this.permissionDenied, _this.saving);
  }

  @override
  String toString() {
    final _this = this as ReminderState;
    return 'ReminderState(settings: ${_this.settings}, permissionDenied: ${_this.permissionDenied}, saving: ${_this.saving})';
  }
}

/// @nodoc
abstract mixin class $ReminderStateCopyWith<$Res> {
  factory $ReminderStateCopyWith(
          ReminderState value, $Res Function(ReminderState) _then) =
      _$ReminderStateCopyWithImpl;
  @useResult
  $Res call({ReminderSettings settings, bool permissionDenied, bool saving});

  $ReminderSettingsCopyWith<$Res> get settings;
}

/// @nodoc
class _$ReminderStateCopyWithImpl<$Res>
    implements $ReminderStateCopyWith<$Res> {
  _$ReminderStateCopyWithImpl(this._self, this._then);

  final ReminderState _self;
  final $Res Function(ReminderState) _then;

  /// Create a copy of ReminderState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? settings = null,
    Object? permissionDenied = null,
    Object? saving = null,
  }) {
    return _then(ReminderState(
      settings: null == settings
          ? _self.settings
          : settings // ignore: cast_nullable_to_non_nullable
              as ReminderSettings,
      permissionDenied: null == permissionDenied
          ? _self.permissionDenied
          : permissionDenied // ignore: cast_nullable_to_non_nullable
              as bool,
      saving: null == saving
          ? _self.saving
          : saving // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }

  /// Create a copy of ReminderState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ReminderSettingsCopyWith<$Res> get settings {
    return $ReminderSettingsCopyWith<$Res>(_self.settings, (value) {
      return _then(_self.copyWith(settings: value));
    });
  }
}

/// Adds pattern-matching-related methods to [ReminderState].
extension ReminderStatePatterns on ReminderState {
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
  TResult maybeMap<TResult extends Object?>(
    TResult Function(_ReminderState value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ReminderState() when $default != null:
        return $default(_that);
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
  TResult map<TResult extends Object?>(
    TResult Function(_ReminderState value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReminderState():
        return $default(_that);
      case _:
        throw StateError('Unexpected subclass');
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
  TResult? mapOrNull<TResult extends Object?>(
    TResult? Function(_ReminderState value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReminderState() when $default != null:
        return $default(_that);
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
  TResult maybeWhen<TResult extends Object?>(
    TResult Function(
            ReminderSettings settings, bool permissionDenied, bool saving)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ReminderState() when $default != null:
        return $default(_that.settings, _that.permissionDenied, _that.saving);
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
  TResult when<TResult extends Object?>(
    TResult Function(
            ReminderSettings settings, bool permissionDenied, bool saving)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReminderState():
        return $default(_that.settings, _that.permissionDenied, _that.saving);
      case _:
        throw StateError('Unexpected subclass');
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
  TResult? whenOrNull<TResult extends Object?>(
    TResult? Function(
            ReminderSettings settings, bool permissionDenied, bool saving)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReminderState() when $default != null:
        return $default(_that.settings, _that.permissionDenied, _that.saving);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ReminderState implements ReminderState {
  const _ReminderState(
      {this.settings = const ReminderSettings(),
      this.permissionDenied = false,
      this.saving = false});

  @override
  @JsonKey()
  final ReminderSettings settings;

  /// Turning reminders on was refused by the OS permission prompt.
  @override
  @JsonKey()
  final bool permissionDenied;
  @override
  @JsonKey()
  final bool saving;

  /// Create a copy of ReminderState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ReminderStateCopyWith<_ReminderState> get copyWith =>
      __$ReminderStateCopyWithImpl<_ReminderState>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ReminderState &&
            (identical(other.settings, settings) ||
                other.settings == settings) &&
            (identical(other.permissionDenied, permissionDenied) ||
                other.permissionDenied == permissionDenied) &&
            (identical(other.saving, saving) || other.saving == saving));
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, settings, permissionDenied, saving);
  }

  @override
  String toString() {
    return 'ReminderState(settings: $settings, permissionDenied: $permissionDenied, saving: $saving)';
  }
}

/// @nodoc
abstract mixin class _$ReminderStateCopyWith<$Res>
    implements $ReminderStateCopyWith<$Res> {
  factory _$ReminderStateCopyWith(
          _ReminderState value, $Res Function(_ReminderState) _then) =
      __$ReminderStateCopyWithImpl;
  @override
  @useResult
  $Res call({ReminderSettings settings, bool permissionDenied, bool saving});

  @override
  $ReminderSettingsCopyWith<$Res> get settings;
}

/// @nodoc
class __$ReminderStateCopyWithImpl<$Res>
    implements _$ReminderStateCopyWith<$Res> {
  __$ReminderStateCopyWithImpl(this._self, this._then);

  final _ReminderState _self;
  final $Res Function(_ReminderState) _then;

  /// Create a copy of ReminderState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? settings = null,
    Object? permissionDenied = null,
    Object? saving = null,
  }) {
    return _then(_ReminderState(
      settings: null == settings
          ? _self.settings
          : settings // ignore: cast_nullable_to_non_nullable
              as ReminderSettings,
      permissionDenied: null == permissionDenied
          ? _self.permissionDenied
          : permissionDenied // ignore: cast_nullable_to_non_nullable
              as bool,
      saving: null == saving
          ? _self.saving
          : saving // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }

  /// Create a copy of ReminderState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ReminderSettingsCopyWith<$Res> get settings {
    return $ReminderSettingsCopyWith<$Res>(_self.settings, (value) {
      return _then(_self.copyWith(settings: value));
    });
  }
}

// dart format on
