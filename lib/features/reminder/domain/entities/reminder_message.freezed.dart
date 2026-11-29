// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reminder_message.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReminderMessage {
  DateTime get at;
  ReminderKind get kind;
  int get count;

  /// Create a copy of ReminderMessage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ReminderMessageCopyWith<ReminderMessage> get copyWith =>
      _$ReminderMessageCopyWithImpl<ReminderMessage>(
          this as ReminderMessage, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as ReminderMessage;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ReminderMessage &&
            (identical(other.at, _this.at) || other.at == _this.at) &&
            (identical(other.kind, _this.kind) || other.kind == _this.kind) &&
            (identical(other.count, _this.count) ||
                other.count == _this.count));
  }

  @override
  int get hashCode {
    final _this = this as ReminderMessage;
    return Object.hash(runtimeType, _this.at, _this.kind, _this.count);
  }

  @override
  String toString() {
    final _this = this as ReminderMessage;
    return 'ReminderMessage(at: ${_this.at}, kind: ${_this.kind}, count: ${_this.count})';
  }
}

/// @nodoc
abstract mixin class $ReminderMessageCopyWith<$Res> {
  factory $ReminderMessageCopyWith(
          ReminderMessage value, $Res Function(ReminderMessage) _then) =
      _$ReminderMessageCopyWithImpl;
  @useResult
  $Res call({DateTime at, ReminderKind kind, int count});
}

/// @nodoc
class _$ReminderMessageCopyWithImpl<$Res>
    implements $ReminderMessageCopyWith<$Res> {
  _$ReminderMessageCopyWithImpl(this._self, this._then);

  final ReminderMessage _self;
  final $Res Function(ReminderMessage) _then;

  /// Create a copy of ReminderMessage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? at = null,
    Object? kind = null,
    Object? count = null,
  }) {
    return _then(ReminderMessage(
      at: null == at
          ? _self.at
          : at // ignore: cast_nullable_to_non_nullable
              as DateTime,
      kind: null == kind
          ? _self.kind
          : kind // ignore: cast_nullable_to_non_nullable
              as ReminderKind,
      count: null == count
          ? _self.count
          : count // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// Adds pattern-matching-related methods to [ReminderMessage].
extension ReminderMessagePatterns on ReminderMessage {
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
    TResult Function(_ReminderMessage value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ReminderMessage() when $default != null:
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
    TResult Function(_ReminderMessage value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReminderMessage():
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
    TResult? Function(_ReminderMessage value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReminderMessage() when $default != null:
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
    TResult Function(DateTime at, ReminderKind kind, int count)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ReminderMessage() when $default != null:
        return $default(_that.at, _that.kind, _that.count);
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
    TResult Function(DateTime at, ReminderKind kind, int count) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReminderMessage():
        return $default(_that.at, _that.kind, _that.count);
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
    TResult? Function(DateTime at, ReminderKind kind, int count)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReminderMessage() when $default != null:
        return $default(_that.at, _that.kind, _that.count);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ReminderMessage implements ReminderMessage {
  const _ReminderMessage(
      {required this.at, required this.kind, this.count = 0});

  @override
  final DateTime at;
  @override
  final ReminderKind kind;
  @override
  @JsonKey()
  final int count;

  /// Create a copy of ReminderMessage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ReminderMessageCopyWith<_ReminderMessage> get copyWith =>
      __$ReminderMessageCopyWithImpl<_ReminderMessage>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ReminderMessage &&
            (identical(other.at, at) || other.at == at) &&
            (identical(other.kind, kind) || other.kind == kind) &&
            (identical(other.count, count) || other.count == count));
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, at, kind, count);
  }

  @override
  String toString() {
    return 'ReminderMessage(at: $at, kind: $kind, count: $count)';
  }
}

/// @nodoc
abstract mixin class _$ReminderMessageCopyWith<$Res>
    implements $ReminderMessageCopyWith<$Res> {
  factory _$ReminderMessageCopyWith(
          _ReminderMessage value, $Res Function(_ReminderMessage) _then) =
      __$ReminderMessageCopyWithImpl;
  @override
  @useResult
  $Res call({DateTime at, ReminderKind kind, int count});
}

/// @nodoc
class __$ReminderMessageCopyWithImpl<$Res>
    implements _$ReminderMessageCopyWith<$Res> {
  __$ReminderMessageCopyWithImpl(this._self, this._then);

  final _ReminderMessage _self;
  final $Res Function(_ReminderMessage) _then;

  /// Create a copy of ReminderMessage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? at = null,
    Object? kind = null,
    Object? count = null,
  }) {
    return _then(_ReminderMessage(
      at: null == at
          ? _self.at
          : at // ignore: cast_nullable_to_non_nullable
              as DateTime,
      kind: null == kind
          ? _self.kind
          : kind // ignore: cast_nullable_to_non_nullable
              as ReminderKind,
      count: null == count
          ? _self.count
          : count // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

// dart format on
