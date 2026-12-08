// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'saved_questions_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SavedQuestionsState {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is SavedQuestionsState);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SavedQuestionsState()';
  }
}

/// @nodoc
class $SavedQuestionsStateCopyWith<$Res> {
  $SavedQuestionsStateCopyWith(
      SavedQuestionsState _, $Res Function(SavedQuestionsState) __);
}

/// Adds pattern-matching-related methods to [SavedQuestionsState].
extension SavedQuestionsStatePatterns on SavedQuestionsState {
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
    TResult Function(SavedQuestionsLoading value)? loading,
    TResult Function(SavedQuestionsLoaded value)? loaded,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case SavedQuestionsLoading() when loading != null:
        return loading(_that);
      case SavedQuestionsLoaded() when loaded != null:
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
    required TResult Function(SavedQuestionsLoading value) loading,
    required TResult Function(SavedQuestionsLoaded value) loaded,
  }) {
    final _that = this;
    switch (_that) {
      case SavedQuestionsLoading():
        return loading(_that);
      case SavedQuestionsLoaded():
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
    TResult? Function(SavedQuestionsLoading value)? loading,
    TResult? Function(SavedQuestionsLoaded value)? loaded,
  }) {
    final _that = this;
    switch (_that) {
      case SavedQuestionsLoading() when loading != null:
        return loading(_that);
      case SavedQuestionsLoaded() when loaded != null:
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
    TResult Function(SavedQuestions saved)? loaded,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case SavedQuestionsLoading() when loading != null:
        return loading();
      case SavedQuestionsLoaded() when loaded != null:
        return loaded(_that.saved);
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
    required TResult Function(SavedQuestions saved) loaded,
  }) {
    final _that = this;
    switch (_that) {
      case SavedQuestionsLoading():
        return loading();
      case SavedQuestionsLoaded():
        return loaded(_that.saved);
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
    TResult? Function(SavedQuestions saved)? loaded,
  }) {
    final _that = this;
    switch (_that) {
      case SavedQuestionsLoading() when loading != null:
        return loading();
      case SavedQuestionsLoaded() when loaded != null:
        return loaded(_that.saved);
      case _:
        return null;
    }
  }
}

/// @nodoc

class SavedQuestionsLoading implements SavedQuestionsState {
  const SavedQuestionsLoading();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType && other is SavedQuestionsLoading);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'SavedQuestionsState.loading()';
  }
}

/// @nodoc

class SavedQuestionsLoaded implements SavedQuestionsState {
  const SavedQuestionsLoaded(this.saved);

  final SavedQuestions saved;

  /// Create a copy of SavedQuestionsState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SavedQuestionsLoadedCopyWith<SavedQuestionsLoaded> get copyWith =>
      _$SavedQuestionsLoadedCopyWithImpl<SavedQuestionsLoaded>(
          this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SavedQuestionsLoaded &&
            (identical(other.saved, saved) || other.saved == saved));
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, saved);
  }

  @override
  String toString() {
    return 'SavedQuestionsState.loaded(saved: $saved)';
  }
}

/// @nodoc
abstract mixin class $SavedQuestionsLoadedCopyWith<$Res>
    implements $SavedQuestionsStateCopyWith<$Res> {
  factory $SavedQuestionsLoadedCopyWith(SavedQuestionsLoaded value,
          $Res Function(SavedQuestionsLoaded) _then) =
      _$SavedQuestionsLoadedCopyWithImpl;
  @useResult
  $Res call({SavedQuestions saved});

  $SavedQuestionsCopyWith<$Res> get saved;
}

/// @nodoc
class _$SavedQuestionsLoadedCopyWithImpl<$Res>
    implements $SavedQuestionsLoadedCopyWith<$Res> {
  _$SavedQuestionsLoadedCopyWithImpl(this._self, this._then);

  final SavedQuestionsLoaded _self;
  final $Res Function(SavedQuestionsLoaded) _then;

  /// Create a copy of SavedQuestionsState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? saved = null,
  }) {
    return _then(SavedQuestionsLoaded(
      null == saved
          ? _self.saved
          : saved // ignore: cast_nullable_to_non_nullable
              as SavedQuestions,
    ));
  }

  /// Create a copy of SavedQuestionsState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $SavedQuestionsCopyWith<$Res> get saved {
    return $SavedQuestionsCopyWith<$Res>(_self.saved, (value) {
      return _then(_self.copyWith(saved: value));
    });
  }
}

// dart format on
