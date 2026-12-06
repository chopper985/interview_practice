// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'interview_history_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InterviewHistoryState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is InterviewHistoryState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'InterviewHistoryState()';
  }
}

/// @nodoc
class $InterviewHistoryStateCopyWith<$Res> {
  $InterviewHistoryStateCopyWith(
      InterviewHistoryState _, $Res Function(InterviewHistoryState) __);
}

/// Adds pattern-matching-related methods to [InterviewHistoryState].
extension InterviewHistoryStatePatterns on InterviewHistoryState {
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
    TResult Function(InterviewHistoryLoading value)? loading,
    TResult Function(InterviewHistoryLoaded value)? loaded,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case InterviewHistoryLoading() when loading != null:
        return loading(_that);
      case InterviewHistoryLoaded() when loaded != null:
        return loaded(_that);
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
    required TResult Function(InterviewHistoryLoading value) loading,
    required TResult Function(InterviewHistoryLoaded value) loaded,
  }) {
    final _that = this;
    switch (_that) {
      case InterviewHistoryLoading():
        return loading(_that);
      case InterviewHistoryLoaded():
        return loaded(_that);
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
    TResult? Function(InterviewHistoryLoading value)? loading,
    TResult? Function(InterviewHistoryLoaded value)? loaded,
  }) {
    final _that = this;
    switch (_that) {
      case InterviewHistoryLoading() when loading != null:
        return loading(_that);
      case InterviewHistoryLoaded() when loaded != null:
        return loaded(_that);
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
    TResult Function()? loading,
    TResult Function(InterviewHistory history)? loaded,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case InterviewHistoryLoading() when loading != null:
        return loading();
      case InterviewHistoryLoaded() when loaded != null:
        return loaded(_that.history);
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
    required TResult Function() loading,
    required TResult Function(InterviewHistory history) loaded,
  }) {
    final _that = this;
    switch (_that) {
      case InterviewHistoryLoading():
        return loading();
      case InterviewHistoryLoaded():
        return loaded(_that.history);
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
    TResult? Function()? loading,
    TResult? Function(InterviewHistory history)? loaded,
  }) {
    final _that = this;
    switch (_that) {
      case InterviewHistoryLoading() when loading != null:
        return loading();
      case InterviewHistoryLoaded() when loaded != null:
        return loaded(_that.history);
      case _:
        return null;
    }
  }
}

/// @nodoc

class InterviewHistoryLoading implements InterviewHistoryState {
  const InterviewHistoryLoading();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is InterviewHistoryLoading);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'InterviewHistoryState.loading()';
  }
}

/// @nodoc

class InterviewHistoryLoaded implements InterviewHistoryState {
  const InterviewHistoryLoaded(this.history);

  final InterviewHistory history;

  /// Create a copy of InterviewHistoryState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $InterviewHistoryLoadedCopyWith<InterviewHistoryLoaded> get copyWith =>
      _$InterviewHistoryLoadedCopyWithImpl<InterviewHistoryLoaded>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is InterviewHistoryLoaded &&
            (identical(other.history, history) || other.history == history));
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, history);
  }

  @override
  String toString() {
    return 'InterviewHistoryState.loaded(history: $history)';
  }
}

/// @nodoc
abstract mixin class $InterviewHistoryLoadedCopyWith<$Res>
    implements $InterviewHistoryStateCopyWith<$Res> {
  factory $InterviewHistoryLoadedCopyWith(InterviewHistoryLoaded value,
          $Res Function(InterviewHistoryLoaded) _then) =
      _$InterviewHistoryLoadedCopyWithImpl;
  @useResult
  $Res call({InterviewHistory history});

  $InterviewHistoryCopyWith<$Res> get history;
}

/// @nodoc
class _$InterviewHistoryLoadedCopyWithImpl<$Res>
    implements $InterviewHistoryLoadedCopyWith<$Res> {
  _$InterviewHistoryLoadedCopyWithImpl(this._self, this._then);

  final InterviewHistoryLoaded _self;
  final $Res Function(InterviewHistoryLoaded) _then;

  /// Create a copy of InterviewHistoryState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? history = null,
  }) {
    return _then(InterviewHistoryLoaded(
      null == history
          ? _self.history
          : history // ignore: cast_nullable_to_non_nullable
              as InterviewHistory,
    ));
  }

  /// Create a copy of InterviewHistoryState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $InterviewHistoryCopyWith<$Res> get history {
    return $InterviewHistoryCopyWith<$Res>(_self.history, (value) {
      return _then(_self.copyWith(history: value));
    });
  }
}

// dart format on
