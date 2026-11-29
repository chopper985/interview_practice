// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'review_queue.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ReviewGroup {
  Track get track;

  /// Due questions, most overdue first.
  List<String> get questionIds;

  /// Create a copy of ReviewGroup
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ReviewGroupCopyWith<ReviewGroup> get copyWith =>
      _$ReviewGroupCopyWithImpl<ReviewGroup>(this as ReviewGroup, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as ReviewGroup;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ReviewGroup &&
            (identical(other.track, _this.track) ||
                other.track == _this.track) &&
            const DeepCollectionEquality()
                .equals(other.questionIds, _this.questionIds));
  }

  @override
  int get hashCode {
    final _this = this as ReviewGroup;
    return Object.hash(runtimeType, _this.track,
        const DeepCollectionEquality().hash(_this.questionIds));
  }

  @override
  String toString() {
    final _this = this as ReviewGroup;
    return 'ReviewGroup(track: ${_this.track}, questionIds: ${_this.questionIds})';
  }
}

/// @nodoc
abstract mixin class $ReviewGroupCopyWith<$Res> {
  factory $ReviewGroupCopyWith(
          ReviewGroup value, $Res Function(ReviewGroup) _then) =
      _$ReviewGroupCopyWithImpl;
  @useResult
  $Res call({Track track, List<String> questionIds});
}

/// @nodoc
class _$ReviewGroupCopyWithImpl<$Res> implements $ReviewGroupCopyWith<$Res> {
  _$ReviewGroupCopyWithImpl(this._self, this._then);

  final ReviewGroup _self;
  final $Res Function(ReviewGroup) _then;

  /// Create a copy of ReviewGroup
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? track = null,
    Object? questionIds = null,
  }) {
    return _then(ReviewGroup(
      track: null == track
          ? _self.track
          : track // ignore: cast_nullable_to_non_nullable
              as Track,
      questionIds: null == questionIds
          ? _self.questionIds
          : questionIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// Adds pattern-matching-related methods to [ReviewGroup].
extension ReviewGroupPatterns on ReviewGroup {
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
    TResult Function(_ReviewGroup value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ReviewGroup() when $default != null:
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
    TResult Function(_ReviewGroup value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReviewGroup():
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
    TResult? Function(_ReviewGroup value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReviewGroup() when $default != null:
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
    TResult Function(Track track, List<String> questionIds)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ReviewGroup() when $default != null:
        return $default(_that.track, _that.questionIds);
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
    TResult Function(Track track, List<String> questionIds) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReviewGroup():
        return $default(_that.track, _that.questionIds);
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
    TResult? Function(Track track, List<String> questionIds)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReviewGroup() when $default != null:
        return $default(_that.track, _that.questionIds);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ReviewGroup implements ReviewGroup {
  const _ReviewGroup({required this.track, required List<String> questionIds})
      : _questionIds = questionIds;

  @override
  final Track track;

  /// Due questions, most overdue first.
  final List<String> _questionIds;

  /// Due questions, most overdue first.
  @override
  List<String> get questionIds {
    if (_questionIds is EqualUnmodifiableListView) return _questionIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_questionIds);
  }

  /// Create a copy of ReviewGroup
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ReviewGroupCopyWith<_ReviewGroup> get copyWith =>
      __$ReviewGroupCopyWithImpl<_ReviewGroup>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ReviewGroup &&
            (identical(other.track, track) || other.track == track) &&
            const DeepCollectionEquality()
                .equals(other.questionIds, _questionIds));
  }

  @override
  int get hashCode {
    return Object.hash(
        runtimeType, track, const DeepCollectionEquality().hash(_questionIds));
  }

  @override
  String toString() {
    return 'ReviewGroup(track: $track, questionIds: $questionIds)';
  }
}

/// @nodoc
abstract mixin class _$ReviewGroupCopyWith<$Res>
    implements $ReviewGroupCopyWith<$Res> {
  factory _$ReviewGroupCopyWith(
          _ReviewGroup value, $Res Function(_ReviewGroup) _then) =
      __$ReviewGroupCopyWithImpl;
  @override
  @useResult
  $Res call({Track track, List<String> questionIds});
}

/// @nodoc
class __$ReviewGroupCopyWithImpl<$Res> implements _$ReviewGroupCopyWith<$Res> {
  __$ReviewGroupCopyWithImpl(this._self, this._then);

  final _ReviewGroup _self;
  final $Res Function(_ReviewGroup) _then;

  /// Create a copy of ReviewGroup
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? track = null,
    Object? questionIds = null,
  }) {
    return _then(_ReviewGroup(
      track: null == track
          ? _self.track
          : track // ignore: cast_nullable_to_non_nullable
              as Track,
      questionIds: null == questionIds
          ? _self._questionIds
          : questionIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc
mixin _$ReviewQueue {
  List<ReviewGroup> get due;

  /// Questions still being learned but not due yet.
  int get upcoming;

  /// Create a copy of ReviewQueue
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ReviewQueueCopyWith<ReviewQueue> get copyWith =>
      _$ReviewQueueCopyWithImpl<ReviewQueue>(this as ReviewQueue, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as ReviewQueue;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ReviewQueue &&
            const DeepCollectionEquality().equals(other.due, _this.due) &&
            (identical(other.upcoming, _this.upcoming) ||
                other.upcoming == _this.upcoming));
  }

  @override
  int get hashCode {
    final _this = this as ReviewQueue;
    return Object.hash(runtimeType,
        const DeepCollectionEquality().hash(_this.due), _this.upcoming);
  }

  @override
  String toString() {
    final _this = this as ReviewQueue;
    return 'ReviewQueue(due: ${_this.due}, upcoming: ${_this.upcoming})';
  }
}

/// @nodoc
abstract mixin class $ReviewQueueCopyWith<$Res> {
  factory $ReviewQueueCopyWith(
          ReviewQueue value, $Res Function(ReviewQueue) _then) =
      _$ReviewQueueCopyWithImpl;
  @useResult
  $Res call({List<ReviewGroup> due, int upcoming});
}

/// @nodoc
class _$ReviewQueueCopyWithImpl<$Res> implements $ReviewQueueCopyWith<$Res> {
  _$ReviewQueueCopyWithImpl(this._self, this._then);

  final ReviewQueue _self;
  final $Res Function(ReviewQueue) _then;

  /// Create a copy of ReviewQueue
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? due = null,
    Object? upcoming = null,
  }) {
    return _then(ReviewQueue(
      due: null == due
          ? _self.due
          : due // ignore: cast_nullable_to_non_nullable
              as List<ReviewGroup>,
      upcoming: null == upcoming
          ? _self.upcoming
          : upcoming // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// Adds pattern-matching-related methods to [ReviewQueue].
extension ReviewQueuePatterns on ReviewQueue {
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
    TResult Function(_ReviewQueue value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ReviewQueue() when $default != null:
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
    TResult Function(_ReviewQueue value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReviewQueue():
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
    TResult? Function(_ReviewQueue value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReviewQueue() when $default != null:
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
    TResult Function(List<ReviewGroup> due, int upcoming)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _ReviewQueue() when $default != null:
        return $default(_that.due, _that.upcoming);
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
    TResult Function(List<ReviewGroup> due, int upcoming) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReviewQueue():
        return $default(_that.due, _that.upcoming);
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
    TResult? Function(List<ReviewGroup> due, int upcoming)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _ReviewQueue() when $default != null:
        return $default(_that.due, _that.upcoming);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _ReviewQueue extends ReviewQueue {
  const _ReviewQueue(
      {List<ReviewGroup> due = const <ReviewGroup>[], this.upcoming = 0})
      : _due = due,
        super._();

  final List<ReviewGroup> _due;
  @override
  @JsonKey()
  List<ReviewGroup> get due {
    if (_due is EqualUnmodifiableListView) return _due;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_due);
  }

  /// Questions still being learned but not due yet.
  @override
  @JsonKey()
  final int upcoming;

  /// Create a copy of ReviewQueue
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$ReviewQueueCopyWith<_ReviewQueue> get copyWith =>
      __$ReviewQueueCopyWithImpl<_ReviewQueue>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _ReviewQueue &&
            const DeepCollectionEquality().equals(other.due, _due) &&
            (identical(other.upcoming, upcoming) ||
                other.upcoming == upcoming));
  }

  @override
  int get hashCode {
    return Object.hash(
        runtimeType, const DeepCollectionEquality().hash(_due), upcoming);
  }

  @override
  String toString() {
    return 'ReviewQueue(due: $due, upcoming: $upcoming)';
  }
}

/// @nodoc
abstract mixin class _$ReviewQueueCopyWith<$Res>
    implements $ReviewQueueCopyWith<$Res> {
  factory _$ReviewQueueCopyWith(
          _ReviewQueue value, $Res Function(_ReviewQueue) _then) =
      __$ReviewQueueCopyWithImpl;
  @override
  @useResult
  $Res call({List<ReviewGroup> due, int upcoming});
}

/// @nodoc
class __$ReviewQueueCopyWithImpl<$Res> implements _$ReviewQueueCopyWith<$Res> {
  __$ReviewQueueCopyWithImpl(this._self, this._then);

  final _ReviewQueue _self;
  final $Res Function(_ReviewQueue) _then;

  /// Create a copy of ReviewQueue
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? due = null,
    Object? upcoming = null,
  }) {
    return _then(_ReviewQueue(
      due: null == due
          ? _self._due
          : due // ignore: cast_nullable_to_non_nullable
              as List<ReviewGroup>,
      upcoming: null == upcoming
          ? _self.upcoming
          : upcoming // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

// dart format on
