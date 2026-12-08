// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'saved_questions.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SavedQuestionGroup {
  Track get track;
  List<Question> get questions;

  /// Create a copy of SavedQuestionGroup
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SavedQuestionGroupCopyWith<SavedQuestionGroup> get copyWith =>
      _$SavedQuestionGroupCopyWithImpl<SavedQuestionGroup>(
          this as SavedQuestionGroup, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as SavedQuestionGroup;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SavedQuestionGroup &&
            (identical(other.track, _this.track) ||
                other.track == _this.track) &&
            const DeepCollectionEquality()
                .equals(other.questions, _this.questions));
  }

  @override
  int get hashCode {
    final _this = this as SavedQuestionGroup;
    return Object.hash(runtimeType, _this.track,
        const DeepCollectionEquality().hash(_this.questions));
  }

  @override
  String toString() {
    final _this = this as SavedQuestionGroup;
    return 'SavedQuestionGroup(track: ${_this.track}, questions: ${_this.questions})';
  }
}

/// @nodoc
abstract mixin class $SavedQuestionGroupCopyWith<$Res> {
  factory $SavedQuestionGroupCopyWith(
          SavedQuestionGroup value, $Res Function(SavedQuestionGroup) _then) =
      _$SavedQuestionGroupCopyWithImpl;
  @useResult
  $Res call({Track track, List<Question> questions});
}

/// @nodoc
class _$SavedQuestionGroupCopyWithImpl<$Res>
    implements $SavedQuestionGroupCopyWith<$Res> {
  _$SavedQuestionGroupCopyWithImpl(this._self, this._then);

  final SavedQuestionGroup _self;
  final $Res Function(SavedQuestionGroup) _then;

  /// Create a copy of SavedQuestionGroup
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? track = null,
    Object? questions = null,
  }) {
    return _then(SavedQuestionGroup(
      track: null == track
          ? _self.track
          : track // ignore: cast_nullable_to_non_nullable
              as Track,
      questions: null == questions
          ? _self.questions
          : questions // ignore: cast_nullable_to_non_nullable
              as List<Question>,
    ));
  }
}

/// Adds pattern-matching-related methods to [SavedQuestionGroup].
extension SavedQuestionGroupPatterns on SavedQuestionGroup {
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
    TResult Function(_SavedQuestionGroup value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SavedQuestionGroup() when $default != null:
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
    TResult Function(_SavedQuestionGroup value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SavedQuestionGroup():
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
    TResult? Function(_SavedQuestionGroup value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SavedQuestionGroup() when $default != null:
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
    TResult Function(Track track, List<Question> questions)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SavedQuestionGroup() when $default != null:
        return $default(_that.track, _that.questions);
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
    TResult Function(Track track, List<Question> questions) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SavedQuestionGroup():
        return $default(_that.track, _that.questions);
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
    TResult? Function(Track track, List<Question> questions)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SavedQuestionGroup() when $default != null:
        return $default(_that.track, _that.questions);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _SavedQuestionGroup extends SavedQuestionGroup {
  const _SavedQuestionGroup(
      {required this.track, required List<Question> questions})
      : _questions = questions,
        super._();

  @override
  final Track track;
  final List<Question> _questions;
  @override
  List<Question> get questions {
    if (_questions is EqualUnmodifiableListView) return _questions;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_questions);
  }

  /// Create a copy of SavedQuestionGroup
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SavedQuestionGroupCopyWith<_SavedQuestionGroup> get copyWith =>
      __$SavedQuestionGroupCopyWithImpl<_SavedQuestionGroup>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SavedQuestionGroup &&
            (identical(other.track, track) || other.track == track) &&
            const DeepCollectionEquality().equals(other.questions, _questions));
  }

  @override
  int get hashCode {
    return Object.hash(
        runtimeType, track, const DeepCollectionEquality().hash(_questions));
  }

  @override
  String toString() {
    return 'SavedQuestionGroup(track: $track, questions: $questions)';
  }
}

/// @nodoc
abstract mixin class _$SavedQuestionGroupCopyWith<$Res>
    implements $SavedQuestionGroupCopyWith<$Res> {
  factory _$SavedQuestionGroupCopyWith(
          _SavedQuestionGroup value, $Res Function(_SavedQuestionGroup) _then) =
      __$SavedQuestionGroupCopyWithImpl;
  @override
  @useResult
  $Res call({Track track, List<Question> questions});
}

/// @nodoc
class __$SavedQuestionGroupCopyWithImpl<$Res>
    implements _$SavedQuestionGroupCopyWith<$Res> {
  __$SavedQuestionGroupCopyWithImpl(this._self, this._then);

  final _SavedQuestionGroup _self;
  final $Res Function(_SavedQuestionGroup) _then;

  /// Create a copy of SavedQuestionGroup
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? track = null,
    Object? questions = null,
  }) {
    return _then(_SavedQuestionGroup(
      track: null == track
          ? _self.track
          : track // ignore: cast_nullable_to_non_nullable
              as Track,
      questions: null == questions
          ? _self._questions
          : questions // ignore: cast_nullable_to_non_nullable
              as List<Question>,
    ));
  }
}

/// @nodoc
mixin _$SavedQuestions {
  List<SavedQuestionGroup> get groups;

  /// Create a copy of SavedQuestions
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SavedQuestionsCopyWith<SavedQuestions> get copyWith =>
      _$SavedQuestionsCopyWithImpl<SavedQuestions>(
          this as SavedQuestions, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as SavedQuestions;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SavedQuestions &&
            const DeepCollectionEquality().equals(other.groups, _this.groups));
  }

  @override
  int get hashCode {
    final _this = this as SavedQuestions;
    return Object.hash(
        runtimeType, const DeepCollectionEquality().hash(_this.groups));
  }

  @override
  String toString() {
    final _this = this as SavedQuestions;
    return 'SavedQuestions(groups: ${_this.groups})';
  }
}

/// @nodoc
abstract mixin class $SavedQuestionsCopyWith<$Res> {
  factory $SavedQuestionsCopyWith(
          SavedQuestions value, $Res Function(SavedQuestions) _then) =
      _$SavedQuestionsCopyWithImpl;
  @useResult
  $Res call({List<SavedQuestionGroup> groups});
}

/// @nodoc
class _$SavedQuestionsCopyWithImpl<$Res>
    implements $SavedQuestionsCopyWith<$Res> {
  _$SavedQuestionsCopyWithImpl(this._self, this._then);

  final SavedQuestions _self;
  final $Res Function(SavedQuestions) _then;

  /// Create a copy of SavedQuestions
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? groups = null,
  }) {
    return _then(SavedQuestions(
      groups: null == groups
          ? _self.groups
          : groups // ignore: cast_nullable_to_non_nullable
              as List<SavedQuestionGroup>,
    ));
  }
}

/// Adds pattern-matching-related methods to [SavedQuestions].
extension SavedQuestionsPatterns on SavedQuestions {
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
    TResult Function(_SavedQuestions value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SavedQuestions() when $default != null:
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
    TResult Function(_SavedQuestions value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SavedQuestions():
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
    TResult? Function(_SavedQuestions value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SavedQuestions() when $default != null:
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
    TResult Function(List<SavedQuestionGroup> groups)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _SavedQuestions() when $default != null:
        return $default(_that.groups);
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
    TResult Function(List<SavedQuestionGroup> groups) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SavedQuestions():
        return $default(_that.groups);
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
    TResult? Function(List<SavedQuestionGroup> groups)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _SavedQuestions() when $default != null:
        return $default(_that.groups);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _SavedQuestions extends SavedQuestions {
  const _SavedQuestions(
      {List<SavedQuestionGroup> groups = const <SavedQuestionGroup>[]})
      : _groups = groups,
        super._();

  final List<SavedQuestionGroup> _groups;
  @override
  @JsonKey()
  List<SavedQuestionGroup> get groups {
    if (_groups is EqualUnmodifiableListView) return _groups;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_groups);
  }

  /// Create a copy of SavedQuestions
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$SavedQuestionsCopyWith<_SavedQuestions> get copyWith =>
      __$SavedQuestionsCopyWithImpl<_SavedQuestions>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _SavedQuestions &&
            const DeepCollectionEquality().equals(other.groups, _groups));
  }

  @override
  int get hashCode {
    return Object.hash(
        runtimeType, const DeepCollectionEquality().hash(_groups));
  }

  @override
  String toString() {
    return 'SavedQuestions(groups: $groups)';
  }
}

/// @nodoc
abstract mixin class _$SavedQuestionsCopyWith<$Res>
    implements $SavedQuestionsCopyWith<$Res> {
  factory _$SavedQuestionsCopyWith(
          _SavedQuestions value, $Res Function(_SavedQuestions) _then) =
      __$SavedQuestionsCopyWithImpl;
  @override
  @useResult
  $Res call({List<SavedQuestionGroup> groups});
}

/// @nodoc
class __$SavedQuestionsCopyWithImpl<$Res>
    implements _$SavedQuestionsCopyWith<$Res> {
  __$SavedQuestionsCopyWithImpl(this._self, this._then);

  final _SavedQuestions _self;
  final $Res Function(_SavedQuestions) _then;

  /// Create a copy of SavedQuestions
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? groups = null,
  }) {
    return _then(_SavedQuestions(
      groups: null == groups
          ? _self._groups
          : groups // ignore: cast_nullable_to_non_nullable
              as List<SavedQuestionGroup>,
    ));
  }
}

// dart format on
