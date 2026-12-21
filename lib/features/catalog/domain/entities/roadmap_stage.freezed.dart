// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'roadmap_stage.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$RoadmapLesson {
  /// Set to start the lesson from, limited to [questionIds].
  String get setId;
  List<String> get questionIds;

  /// Questions of the lesson answered at least once / answered right.
  int get answered;
  int get correct;

  /// Create a copy of RoadmapLesson
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $RoadmapLessonCopyWith<RoadmapLesson> get copyWith =>
      _$RoadmapLessonCopyWithImpl<RoadmapLesson>(
          this as RoadmapLesson, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as RoadmapLesson;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is RoadmapLesson &&
            (identical(other.setId, _this.setId) ||
                other.setId == _this.setId) &&
            const DeepCollectionEquality()
                .equals(other.questionIds, _this.questionIds) &&
            (identical(other.answered, _this.answered) ||
                other.answered == _this.answered) &&
            (identical(other.correct, _this.correct) ||
                other.correct == _this.correct));
  }

  @override
  int get hashCode {
    final _this = this as RoadmapLesson;
    return Object.hash(
        runtimeType,
        _this.setId,
        const DeepCollectionEquality().hash(_this.questionIds),
        _this.answered,
        _this.correct);
  }

  @override
  String toString() {
    final _this = this as RoadmapLesson;
    return 'RoadmapLesson(setId: ${_this.setId}, questionIds: ${_this.questionIds}, answered: ${_this.answered}, correct: ${_this.correct})';
  }
}

/// @nodoc
abstract mixin class $RoadmapLessonCopyWith<$Res> {
  factory $RoadmapLessonCopyWith(
          RoadmapLesson value, $Res Function(RoadmapLesson) _then) =
      _$RoadmapLessonCopyWithImpl;
  @useResult
  $Res call(
      {String setId, List<String> questionIds, int answered, int correct});
}

/// @nodoc
class _$RoadmapLessonCopyWithImpl<$Res>
    implements $RoadmapLessonCopyWith<$Res> {
  _$RoadmapLessonCopyWithImpl(this._self, this._then);

  final RoadmapLesson _self;
  final $Res Function(RoadmapLesson) _then;

  /// Create a copy of RoadmapLesson
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? setId = null,
    Object? questionIds = null,
    Object? answered = null,
    Object? correct = null,
  }) {
    return _then(RoadmapLesson(
      setId: null == setId
          ? _self.setId
          : setId // ignore: cast_nullable_to_non_nullable
              as String,
      questionIds: null == questionIds
          ? _self.questionIds
          : questionIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      answered: null == answered
          ? _self.answered
          : answered // ignore: cast_nullable_to_non_nullable
              as int,
      correct: null == correct
          ? _self.correct
          : correct // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// Adds pattern-matching-related methods to [RoadmapLesson].
extension RoadmapLessonPatterns on RoadmapLesson {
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
    TResult Function(_RoadmapLesson value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _RoadmapLesson() when $default != null:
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
    TResult Function(_RoadmapLesson value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RoadmapLesson():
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
    TResult? Function(_RoadmapLesson value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RoadmapLesson() when $default != null:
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
            String setId, List<String> questionIds, int answered, int correct)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _RoadmapLesson() when $default != null:
        return $default(
            _that.setId, _that.questionIds, _that.answered, _that.correct);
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
            String setId, List<String> questionIds, int answered, int correct)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RoadmapLesson():
        return $default(
            _that.setId, _that.questionIds, _that.answered, _that.correct);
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
            String setId, List<String> questionIds, int answered, int correct)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RoadmapLesson() when $default != null:
        return $default(
            _that.setId, _that.questionIds, _that.answered, _that.correct);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _RoadmapLesson extends RoadmapLesson {
  const _RoadmapLesson(
      {required this.setId,
      required List<String> questionIds,
      this.answered = 0,
      this.correct = 0})
      : _questionIds = questionIds,
        super._();

  /// Set to start the lesson from, limited to [questionIds].
  @override
  final String setId;
  final List<String> _questionIds;
  @override
  List<String> get questionIds {
    if (_questionIds is EqualUnmodifiableListView) return _questionIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_questionIds);
  }

  /// Questions of the lesson answered at least once / answered right.
  @override
  @JsonKey()
  final int answered;
  @override
  @JsonKey()
  final int correct;

  /// Create a copy of RoadmapLesson
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$RoadmapLessonCopyWith<_RoadmapLesson> get copyWith =>
      __$RoadmapLessonCopyWithImpl<_RoadmapLesson>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _RoadmapLesson &&
            (identical(other.setId, setId) || other.setId == setId) &&
            const DeepCollectionEquality()
                .equals(other.questionIds, _questionIds) &&
            (identical(other.answered, answered) ||
                other.answered == answered) &&
            (identical(other.correct, correct) || other.correct == correct));
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, setId,
        const DeepCollectionEquality().hash(_questionIds), answered, correct);
  }

  @override
  String toString() {
    return 'RoadmapLesson(setId: $setId, questionIds: $questionIds, answered: $answered, correct: $correct)';
  }
}

/// @nodoc
abstract mixin class _$RoadmapLessonCopyWith<$Res>
    implements $RoadmapLessonCopyWith<$Res> {
  factory _$RoadmapLessonCopyWith(
          _RoadmapLesson value, $Res Function(_RoadmapLesson) _then) =
      __$RoadmapLessonCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String setId, List<String> questionIds, int answered, int correct});
}

/// @nodoc
class __$RoadmapLessonCopyWithImpl<$Res>
    implements _$RoadmapLessonCopyWith<$Res> {
  __$RoadmapLessonCopyWithImpl(this._self, this._then);

  final _RoadmapLesson _self;
  final $Res Function(_RoadmapLesson) _then;

  /// Create a copy of RoadmapLesson
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? setId = null,
    Object? questionIds = null,
    Object? answered = null,
    Object? correct = null,
  }) {
    return _then(_RoadmapLesson(
      setId: null == setId
          ? _self.setId
          : setId // ignore: cast_nullable_to_non_nullable
              as String,
      questionIds: null == questionIds
          ? _self._questionIds
          : questionIds // ignore: cast_nullable_to_non_nullable
              as List<String>,
      answered: null == answered
          ? _self.answered
          : answered // ignore: cast_nullable_to_non_nullable
              as int,
      correct: null == correct
          ? _self.correct
          : correct // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
mixin _$RoadmapStage {
  QuestionLevel get level;
  List<RoadmapLesson> get lessons;
  bool get unlocked;

  /// Create a copy of RoadmapStage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $RoadmapStageCopyWith<RoadmapStage> get copyWith =>
      _$RoadmapStageCopyWithImpl<RoadmapStage>(
          this as RoadmapStage, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as RoadmapStage;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is RoadmapStage &&
            (identical(other.level, _this.level) ||
                other.level == _this.level) &&
            const DeepCollectionEquality()
                .equals(other.lessons, _this.lessons) &&
            (identical(other.unlocked, _this.unlocked) ||
                other.unlocked == _this.unlocked));
  }

  @override
  int get hashCode {
    final _this = this as RoadmapStage;
    return Object.hash(runtimeType, _this.level,
        const DeepCollectionEquality().hash(_this.lessons), _this.unlocked);
  }

  @override
  String toString() {
    final _this = this as RoadmapStage;
    return 'RoadmapStage(level: ${_this.level}, lessons: ${_this.lessons}, unlocked: ${_this.unlocked})';
  }
}

/// @nodoc
abstract mixin class $RoadmapStageCopyWith<$Res> {
  factory $RoadmapStageCopyWith(
          RoadmapStage value, $Res Function(RoadmapStage) _then) =
      _$RoadmapStageCopyWithImpl;
  @useResult
  $Res call({QuestionLevel level, List<RoadmapLesson> lessons, bool unlocked});
}

/// @nodoc
class _$RoadmapStageCopyWithImpl<$Res> implements $RoadmapStageCopyWith<$Res> {
  _$RoadmapStageCopyWithImpl(this._self, this._then);

  final RoadmapStage _self;
  final $Res Function(RoadmapStage) _then;

  /// Create a copy of RoadmapStage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? level = null,
    Object? lessons = null,
    Object? unlocked = null,
  }) {
    return _then(RoadmapStage(
      level: null == level
          ? _self.level
          : level // ignore: cast_nullable_to_non_nullable
              as QuestionLevel,
      lessons: null == lessons
          ? _self.lessons
          : lessons // ignore: cast_nullable_to_non_nullable
              as List<RoadmapLesson>,
      unlocked: null == unlocked
          ? _self.unlocked
          : unlocked // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// Adds pattern-matching-related methods to [RoadmapStage].
extension RoadmapStagePatterns on RoadmapStage {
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
    TResult Function(_RoadmapStage value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _RoadmapStage() when $default != null:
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
    TResult Function(_RoadmapStage value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RoadmapStage():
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
    TResult? Function(_RoadmapStage value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RoadmapStage() when $default != null:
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
            QuestionLevel level, List<RoadmapLesson> lessons, bool unlocked)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _RoadmapStage() when $default != null:
        return $default(_that.level, _that.lessons, _that.unlocked);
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
            QuestionLevel level, List<RoadmapLesson> lessons, bool unlocked)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RoadmapStage():
        return $default(_that.level, _that.lessons, _that.unlocked);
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
            QuestionLevel level, List<RoadmapLesson> lessons, bool unlocked)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _RoadmapStage() when $default != null:
        return $default(_that.level, _that.lessons, _that.unlocked);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _RoadmapStage extends RoadmapStage {
  const _RoadmapStage(
      {required this.level,
      required List<RoadmapLesson> lessons,
      this.unlocked = false})
      : _lessons = lessons,
        super._();

  @override
  final QuestionLevel level;
  final List<RoadmapLesson> _lessons;
  @override
  List<RoadmapLesson> get lessons {
    if (_lessons is EqualUnmodifiableListView) return _lessons;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_lessons);
  }

  @override
  @JsonKey()
  final bool unlocked;

  /// Create a copy of RoadmapStage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$RoadmapStageCopyWith<_RoadmapStage> get copyWith =>
      __$RoadmapStageCopyWithImpl<_RoadmapStage>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _RoadmapStage &&
            (identical(other.level, level) || other.level == level) &&
            const DeepCollectionEquality().equals(other.lessons, _lessons) &&
            (identical(other.unlocked, unlocked) ||
                other.unlocked == unlocked));
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, level,
        const DeepCollectionEquality().hash(_lessons), unlocked);
  }

  @override
  String toString() {
    return 'RoadmapStage(level: $level, lessons: $lessons, unlocked: $unlocked)';
  }
}

/// @nodoc
abstract mixin class _$RoadmapStageCopyWith<$Res>
    implements $RoadmapStageCopyWith<$Res> {
  factory _$RoadmapStageCopyWith(
          _RoadmapStage value, $Res Function(_RoadmapStage) _then) =
      __$RoadmapStageCopyWithImpl;
  @override
  @useResult
  $Res call({QuestionLevel level, List<RoadmapLesson> lessons, bool unlocked});
}

/// @nodoc
class __$RoadmapStageCopyWithImpl<$Res>
    implements _$RoadmapStageCopyWith<$Res> {
  __$RoadmapStageCopyWithImpl(this._self, this._then);

  final _RoadmapStage _self;
  final $Res Function(_RoadmapStage) _then;

  /// Create a copy of RoadmapStage
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? level = null,
    Object? lessons = null,
    Object? unlocked = null,
  }) {
    return _then(_RoadmapStage(
      level: null == level
          ? _self.level
          : level // ignore: cast_nullable_to_non_nullable
              as QuestionLevel,
      lessons: null == lessons
          ? _self._lessons
          : lessons // ignore: cast_nullable_to_non_nullable
              as List<RoadmapLesson>,
      unlocked: null == unlocked
          ? _self.unlocked
          : unlocked // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

// dart format on
