// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'interview_history.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$InterviewVerdict {
  QuestionLevel get level;
  int get correct;
  int get graded;

  /// Correct answers needed to pass.
  int get needed;

  /// Weakest topics first, at most a few.
  List<LocalizedText> get weakTopics;

  /// Create a copy of InterviewVerdict
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $InterviewVerdictCopyWith<InterviewVerdict> get copyWith =>
      _$InterviewVerdictCopyWithImpl<InterviewVerdict>(
          this as InterviewVerdict, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as InterviewVerdict;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is InterviewVerdict &&
            (identical(other.level, _this.level) ||
                other.level == _this.level) &&
            (identical(other.correct, _this.correct) ||
                other.correct == _this.correct) &&
            (identical(other.graded, _this.graded) ||
                other.graded == _this.graded) &&
            (identical(other.needed, _this.needed) ||
                other.needed == _this.needed) &&
            const DeepCollectionEquality()
                .equals(other.weakTopics, _this.weakTopics));
  }

  @override
  int get hashCode {
    final _this = this as InterviewVerdict;
    return Object.hash(runtimeType, _this.level, _this.correct, _this.graded,
        _this.needed, const DeepCollectionEquality().hash(_this.weakTopics));
  }

  @override
  String toString() {
    final _this = this as InterviewVerdict;
    return 'InterviewVerdict(level: ${_this.level}, correct: ${_this.correct}, graded: ${_this.graded}, needed: ${_this.needed}, weakTopics: ${_this.weakTopics})';
  }
}

/// @nodoc
abstract mixin class $InterviewVerdictCopyWith<$Res> {
  factory $InterviewVerdictCopyWith(
          InterviewVerdict value, $Res Function(InterviewVerdict) _then) =
      _$InterviewVerdictCopyWithImpl;
  @useResult
  $Res call(
      {QuestionLevel level,
      int correct,
      int graded,
      int needed,
      List<LocalizedText> weakTopics});
}

/// @nodoc
class _$InterviewVerdictCopyWithImpl<$Res>
    implements $InterviewVerdictCopyWith<$Res> {
  _$InterviewVerdictCopyWithImpl(this._self, this._then);

  final InterviewVerdict _self;
  final $Res Function(InterviewVerdict) _then;

  /// Create a copy of InterviewVerdict
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? level = null,
    Object? correct = null,
    Object? graded = null,
    Object? needed = null,
    Object? weakTopics = null,
  }) {
    return _then(InterviewVerdict(
      level: null == level
          ? _self.level
          : level // ignore: cast_nullable_to_non_nullable
              as QuestionLevel,
      correct: null == correct
          ? _self.correct
          : correct // ignore: cast_nullable_to_non_nullable
              as int,
      graded: null == graded
          ? _self.graded
          : graded // ignore: cast_nullable_to_non_nullable
              as int,
      needed: null == needed
          ? _self.needed
          : needed // ignore: cast_nullable_to_non_nullable
              as int,
      weakTopics: null == weakTopics
          ? _self.weakTopics
          : weakTopics // ignore: cast_nullable_to_non_nullable
              as List<LocalizedText>,
    ));
  }
}

/// Adds pattern-matching-related methods to [InterviewVerdict].
extension InterviewVerdictPatterns on InterviewVerdict {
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
    TResult Function(_InterviewVerdict value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _InterviewVerdict() when $default != null:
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
    TResult Function(_InterviewVerdict value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _InterviewVerdict():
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
    TResult? Function(_InterviewVerdict value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _InterviewVerdict() when $default != null:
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
    TResult Function(QuestionLevel level, int correct, int graded, int needed,
            List<LocalizedText> weakTopics)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _InterviewVerdict() when $default != null:
        return $default(_that.level, _that.correct, _that.graded, _that.needed,
            _that.weakTopics);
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
    TResult Function(QuestionLevel level, int correct, int graded, int needed,
            List<LocalizedText> weakTopics)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _InterviewVerdict():
        return $default(_that.level, _that.correct, _that.graded, _that.needed,
            _that.weakTopics);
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
    TResult? Function(QuestionLevel level, int correct, int graded, int needed,
            List<LocalizedText> weakTopics)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _InterviewVerdict() when $default != null:
        return $default(_that.level, _that.correct, _that.graded, _that.needed,
            _that.weakTopics);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _InterviewVerdict extends InterviewVerdict {
  const _InterviewVerdict(
      {required this.level,
      required this.correct,
      required this.graded,
      required this.needed,
      List<LocalizedText> weakTopics = const <LocalizedText>[]})
      : _weakTopics = weakTopics,
        super._();

  @override
  final QuestionLevel level;
  @override
  final int correct;
  @override
  final int graded;

  /// Correct answers needed to pass.
  @override
  final int needed;

  /// Weakest topics first, at most a few.
  final List<LocalizedText> _weakTopics;

  /// Weakest topics first, at most a few.
  @override
  @JsonKey()
  List<LocalizedText> get weakTopics {
    if (_weakTopics is EqualUnmodifiableListView) return _weakTopics;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_weakTopics);
  }

  /// Create a copy of InterviewVerdict
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$InterviewVerdictCopyWith<_InterviewVerdict> get copyWith =>
      __$InterviewVerdictCopyWithImpl<_InterviewVerdict>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _InterviewVerdict &&
            (identical(other.level, level) || other.level == level) &&
            (identical(other.correct, correct) || other.correct == correct) &&
            (identical(other.graded, graded) || other.graded == graded) &&
            (identical(other.needed, needed) || other.needed == needed) &&
            const DeepCollectionEquality()
                .equals(other.weakTopics, _weakTopics));
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, level, correct, graded, needed,
        const DeepCollectionEquality().hash(_weakTopics));
  }

  @override
  String toString() {
    return 'InterviewVerdict(level: $level, correct: $correct, graded: $graded, needed: $needed, weakTopics: $weakTopics)';
  }
}

/// @nodoc
abstract mixin class _$InterviewVerdictCopyWith<$Res>
    implements $InterviewVerdictCopyWith<$Res> {
  factory _$InterviewVerdictCopyWith(
          _InterviewVerdict value, $Res Function(_InterviewVerdict) _then) =
      __$InterviewVerdictCopyWithImpl;
  @override
  @useResult
  $Res call(
      {QuestionLevel level,
      int correct,
      int graded,
      int needed,
      List<LocalizedText> weakTopics});
}

/// @nodoc
class __$InterviewVerdictCopyWithImpl<$Res>
    implements _$InterviewVerdictCopyWith<$Res> {
  __$InterviewVerdictCopyWithImpl(this._self, this._then);

  final _InterviewVerdict _self;
  final $Res Function(_InterviewVerdict) _then;

  /// Create a copy of InterviewVerdict
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? level = null,
    Object? correct = null,
    Object? graded = null,
    Object? needed = null,
    Object? weakTopics = null,
  }) {
    return _then(_InterviewVerdict(
      level: null == level
          ? _self.level
          : level // ignore: cast_nullable_to_non_nullable
              as QuestionLevel,
      correct: null == correct
          ? _self.correct
          : correct // ignore: cast_nullable_to_non_nullable
              as int,
      graded: null == graded
          ? _self.graded
          : graded // ignore: cast_nullable_to_non_nullable
              as int,
      needed: null == needed
          ? _self.needed
          : needed // ignore: cast_nullable_to_non_nullable
              as int,
      weakTopics: null == weakTopics
          ? _self._weakTopics
          : weakTopics // ignore: cast_nullable_to_non_nullable
              as List<LocalizedText>,
    ));
  }
}

/// @nodoc
mixin _$InterviewAttempt {
  String get sessionId;
  String get trackId;
  LocalizedText get title;
  DateTime get submittedAt;
  InterviewVerdict get verdict;

  /// Full 30-question interview rather than the short mock.
  bool get isFull;

  /// Create a copy of InterviewAttempt
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $InterviewAttemptCopyWith<InterviewAttempt> get copyWith =>
      _$InterviewAttemptCopyWithImpl<InterviewAttempt>(
          this as InterviewAttempt, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as InterviewAttempt;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is InterviewAttempt &&
            (identical(other.sessionId, _this.sessionId) ||
                other.sessionId == _this.sessionId) &&
            (identical(other.trackId, _this.trackId) ||
                other.trackId == _this.trackId) &&
            (identical(other.title, _this.title) ||
                other.title == _this.title) &&
            (identical(other.submittedAt, _this.submittedAt) ||
                other.submittedAt == _this.submittedAt) &&
            (identical(other.verdict, _this.verdict) ||
                other.verdict == _this.verdict) &&
            (identical(other.isFull, _this.isFull) ||
                other.isFull == _this.isFull));
  }

  @override
  int get hashCode {
    final _this = this as InterviewAttempt;
    return Object.hash(runtimeType, _this.sessionId, _this.trackId, _this.title,
        _this.submittedAt, _this.verdict, _this.isFull);
  }

  @override
  String toString() {
    final _this = this as InterviewAttempt;
    return 'InterviewAttempt(sessionId: ${_this.sessionId}, trackId: ${_this.trackId}, title: ${_this.title}, submittedAt: ${_this.submittedAt}, verdict: ${_this.verdict}, isFull: ${_this.isFull})';
  }
}

/// @nodoc
abstract mixin class $InterviewAttemptCopyWith<$Res> {
  factory $InterviewAttemptCopyWith(
          InterviewAttempt value, $Res Function(InterviewAttempt) _then) =
      _$InterviewAttemptCopyWithImpl;
  @useResult
  $Res call(
      {String sessionId,
      String trackId,
      LocalizedText title,
      DateTime submittedAt,
      InterviewVerdict verdict,
      bool isFull});

  $InterviewVerdictCopyWith<$Res> get verdict;
}

/// @nodoc
class _$InterviewAttemptCopyWithImpl<$Res>
    implements $InterviewAttemptCopyWith<$Res> {
  _$InterviewAttemptCopyWithImpl(this._self, this._then);

  final InterviewAttempt _self;
  final $Res Function(InterviewAttempt) _then;

  /// Create a copy of InterviewAttempt
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sessionId = null,
    Object? trackId = null,
    Object? title = null,
    Object? submittedAt = null,
    Object? verdict = null,
    Object? isFull = null,
  }) {
    return _then(InterviewAttempt(
      sessionId: null == sessionId
          ? _self.sessionId
          : sessionId // ignore: cast_nullable_to_non_nullable
              as String,
      trackId: null == trackId
          ? _self.trackId
          : trackId // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as LocalizedText,
      submittedAt: null == submittedAt
          ? _self.submittedAt
          : submittedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      verdict: null == verdict
          ? _self.verdict
          : verdict // ignore: cast_nullable_to_non_nullable
              as InterviewVerdict,
      isFull: null == isFull
          ? _self.isFull
          : isFull // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }

  /// Create a copy of InterviewAttempt
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $InterviewVerdictCopyWith<$Res> get verdict {
    return $InterviewVerdictCopyWith<$Res>(_self.verdict, (value) {
      return _then(_self.copyWith(verdict: value));
    });
  }
}

/// Adds pattern-matching-related methods to [InterviewAttempt].
extension InterviewAttemptPatterns on InterviewAttempt {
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
    TResult Function(_InterviewAttempt value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _InterviewAttempt() when $default != null:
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
    TResult Function(_InterviewAttempt value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _InterviewAttempt():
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
    TResult? Function(_InterviewAttempt value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _InterviewAttempt() when $default != null:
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
    TResult Function(String sessionId, String trackId, LocalizedText title,
            DateTime submittedAt, InterviewVerdict verdict, bool isFull)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _InterviewAttempt() when $default != null:
        return $default(_that.sessionId, _that.trackId, _that.title,
            _that.submittedAt, _that.verdict, _that.isFull);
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
    TResult Function(String sessionId, String trackId, LocalizedText title,
            DateTime submittedAt, InterviewVerdict verdict, bool isFull)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _InterviewAttempt():
        return $default(_that.sessionId, _that.trackId, _that.title,
            _that.submittedAt, _that.verdict, _that.isFull);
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
    TResult? Function(String sessionId, String trackId, LocalizedText title,
            DateTime submittedAt, InterviewVerdict verdict, bool isFull)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _InterviewAttempt() when $default != null:
        return $default(_that.sessionId, _that.trackId, _that.title,
            _that.submittedAt, _that.verdict, _that.isFull);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _InterviewAttempt implements InterviewAttempt {
  const _InterviewAttempt(
      {required this.sessionId,
      required this.trackId,
      required this.title,
      required this.submittedAt,
      required this.verdict,
      required this.isFull});

  @override
  final String sessionId;
  @override
  final String trackId;
  @override
  final LocalizedText title;
  @override
  final DateTime submittedAt;
  @override
  final InterviewVerdict verdict;

  /// Full 30-question interview rather than the short mock.
  @override
  final bool isFull;

  /// Create a copy of InterviewAttempt
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$InterviewAttemptCopyWith<_InterviewAttempt> get copyWith =>
      __$InterviewAttemptCopyWithImpl<_InterviewAttempt>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _InterviewAttempt &&
            (identical(other.sessionId, sessionId) ||
                other.sessionId == sessionId) &&
            (identical(other.trackId, trackId) || other.trackId == trackId) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.submittedAt, submittedAt) ||
                other.submittedAt == submittedAt) &&
            (identical(other.verdict, verdict) || other.verdict == verdict) &&
            (identical(other.isFull, isFull) || other.isFull == isFull));
  }

  @override
  int get hashCode {
    return Object.hash(
        runtimeType, sessionId, trackId, title, submittedAt, verdict, isFull);
  }

  @override
  String toString() {
    return 'InterviewAttempt(sessionId: $sessionId, trackId: $trackId, title: $title, submittedAt: $submittedAt, verdict: $verdict, isFull: $isFull)';
  }
}

/// @nodoc
abstract mixin class _$InterviewAttemptCopyWith<$Res>
    implements $InterviewAttemptCopyWith<$Res> {
  factory _$InterviewAttemptCopyWith(
          _InterviewAttempt value, $Res Function(_InterviewAttempt) _then) =
      __$InterviewAttemptCopyWithImpl;
  @override
  @useResult
  $Res call(
      {String sessionId,
      String trackId,
      LocalizedText title,
      DateTime submittedAt,
      InterviewVerdict verdict,
      bool isFull});

  @override
  $InterviewVerdictCopyWith<$Res> get verdict;
}

/// @nodoc
class __$InterviewAttemptCopyWithImpl<$Res>
    implements _$InterviewAttemptCopyWith<$Res> {
  __$InterviewAttemptCopyWithImpl(this._self, this._then);

  final _InterviewAttempt _self;
  final $Res Function(_InterviewAttempt) _then;

  /// Create a copy of InterviewAttempt
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? sessionId = null,
    Object? trackId = null,
    Object? title = null,
    Object? submittedAt = null,
    Object? verdict = null,
    Object? isFull = null,
  }) {
    return _then(_InterviewAttempt(
      sessionId: null == sessionId
          ? _self.sessionId
          : sessionId // ignore: cast_nullable_to_non_nullable
              as String,
      trackId: null == trackId
          ? _self.trackId
          : trackId // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as LocalizedText,
      submittedAt: null == submittedAt
          ? _self.submittedAt
          : submittedAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      verdict: null == verdict
          ? _self.verdict
          : verdict // ignore: cast_nullable_to_non_nullable
              as InterviewVerdict,
      isFull: null == isFull
          ? _self.isFull
          : isFull // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }

  /// Create a copy of InterviewAttempt
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $InterviewVerdictCopyWith<$Res> get verdict {
    return $InterviewVerdictCopyWith<$Res>(_self.verdict, (value) {
      return _then(_self.copyWith(verdict: value));
    });
  }
}

/// @nodoc
mixin _$InterviewSuggestion {
  QuestionLevel get level;

  /// Create a copy of InterviewSuggestion
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $InterviewSuggestionCopyWith<InterviewSuggestion> get copyWith =>
      _$InterviewSuggestionCopyWithImpl<InterviewSuggestion>(
          this as InterviewSuggestion, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as InterviewSuggestion;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is InterviewSuggestion &&
            (identical(other.level, _this.level) ||
                other.level == _this.level));
  }

  @override
  int get hashCode {
    final _this = this as InterviewSuggestion;
    return Object.hash(runtimeType, _this.level);
  }

  @override
  String toString() {
    final _this = this as InterviewSuggestion;
    return 'InterviewSuggestion(level: ${_this.level})';
  }
}

/// @nodoc
abstract mixin class $InterviewSuggestionCopyWith<$Res> {
  factory $InterviewSuggestionCopyWith(
          InterviewSuggestion value, $Res Function(InterviewSuggestion) _then) =
      _$InterviewSuggestionCopyWithImpl;
  @useResult
  $Res call({QuestionLevel level});
}

/// @nodoc
class _$InterviewSuggestionCopyWithImpl<$Res>
    implements $InterviewSuggestionCopyWith<$Res> {
  _$InterviewSuggestionCopyWithImpl(this._self, this._then);

  final InterviewSuggestion _self;
  final $Res Function(InterviewSuggestion) _then;

  /// Create a copy of InterviewSuggestion
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? level = null,
  }) {
    return _then(_self.copyWith(
      level: null == level
          ? _self.level
          : level // ignore: cast_nullable_to_non_nullable
              as QuestionLevel,
    ));
  }
}

/// Adds pattern-matching-related methods to [InterviewSuggestion].
extension InterviewSuggestionPatterns on InterviewSuggestion {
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
    TResult Function(InterviewLevelUp value)? levelUp,
    TResult Function(InterviewKeepGoing value)? keepGoing,
    TResult Function(InterviewReview value)? review,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case InterviewLevelUp() when levelUp != null:
        return levelUp(_that);
      case InterviewKeepGoing() when keepGoing != null:
        return keepGoing(_that);
      case InterviewReview() when review != null:
        return review(_that);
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
    required TResult Function(InterviewLevelUp value) levelUp,
    required TResult Function(InterviewKeepGoing value) keepGoing,
    required TResult Function(InterviewReview value) review,
  }) {
    final _that = this;
    switch (_that) {
      case InterviewLevelUp():
        return levelUp(_that);
      case InterviewKeepGoing():
        return keepGoing(_that);
      case InterviewReview():
        return review(_that);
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
    TResult? Function(InterviewLevelUp value)? levelUp,
    TResult? Function(InterviewKeepGoing value)? keepGoing,
    TResult? Function(InterviewReview value)? review,
  }) {
    final _that = this;
    switch (_that) {
      case InterviewLevelUp() when levelUp != null:
        return levelUp(_that);
      case InterviewKeepGoing() when keepGoing != null:
        return keepGoing(_that);
      case InterviewReview() when review != null:
        return review(_that);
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
    TResult Function(QuestionLevel level, QuestionLevel next)? levelUp,
    TResult Function(QuestionLevel level, int streak)? keepGoing,
    TResult Function(QuestionLevel level, List<LocalizedText> topics)? review,
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case InterviewLevelUp() when levelUp != null:
        return levelUp(_that.level, _that.next);
      case InterviewKeepGoing() when keepGoing != null:
        return keepGoing(_that.level, _that.streak);
      case InterviewReview() when review != null:
        return review(_that.level, _that.topics);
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
    required TResult Function(QuestionLevel level, QuestionLevel next) levelUp,
    required TResult Function(QuestionLevel level, int streak) keepGoing,
    required TResult Function(QuestionLevel level, List<LocalizedText> topics)
        review,
  }) {
    final _that = this;
    switch (_that) {
      case InterviewLevelUp():
        return levelUp(_that.level, _that.next);
      case InterviewKeepGoing():
        return keepGoing(_that.level, _that.streak);
      case InterviewReview():
        return review(_that.level, _that.topics);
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
    TResult? Function(QuestionLevel level, QuestionLevel next)? levelUp,
    TResult? Function(QuestionLevel level, int streak)? keepGoing,
    TResult? Function(QuestionLevel level, List<LocalizedText> topics)? review,
  }) {
    final _that = this;
    switch (_that) {
      case InterviewLevelUp() when levelUp != null:
        return levelUp(_that.level, _that.next);
      case InterviewKeepGoing() when keepGoing != null:
        return keepGoing(_that.level, _that.streak);
      case InterviewReview() when review != null:
        return review(_that.level, _that.topics);
      case _:
        return null;
    }
  }
}

/// @nodoc

class InterviewLevelUp implements InterviewSuggestion {
  const InterviewLevelUp({required this.level, required this.next});

  @override
  final QuestionLevel level;
  final QuestionLevel next;

  /// Create a copy of InterviewSuggestion
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $InterviewLevelUpCopyWith<InterviewLevelUp> get copyWith =>
      _$InterviewLevelUpCopyWithImpl<InterviewLevelUp>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is InterviewLevelUp &&
            (identical(other.level, level) || other.level == level) &&
            (identical(other.next, next) || other.next == next));
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, level, next);
  }

  @override
  String toString() {
    return 'InterviewSuggestion.levelUp(level: $level, next: $next)';
  }
}

/// @nodoc
abstract mixin class $InterviewLevelUpCopyWith<$Res>
    implements $InterviewSuggestionCopyWith<$Res> {
  factory $InterviewLevelUpCopyWith(
          InterviewLevelUp value, $Res Function(InterviewLevelUp) _then) =
      _$InterviewLevelUpCopyWithImpl;
  @override
  @useResult
  $Res call({QuestionLevel level, QuestionLevel next});
}

/// @nodoc
class _$InterviewLevelUpCopyWithImpl<$Res>
    implements $InterviewLevelUpCopyWith<$Res> {
  _$InterviewLevelUpCopyWithImpl(this._self, this._then);

  final InterviewLevelUp _self;
  final $Res Function(InterviewLevelUp) _then;

  /// Create a copy of InterviewSuggestion
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? level = null,
    Object? next = null,
  }) {
    return _then(InterviewLevelUp(
      level: null == level
          ? _self.level
          : level // ignore: cast_nullable_to_non_nullable
              as QuestionLevel,
      next: null == next
          ? _self.next
          : next // ignore: cast_nullable_to_non_nullable
              as QuestionLevel,
    ));
  }
}

/// @nodoc

class InterviewKeepGoing implements InterviewSuggestion {
  const InterviewKeepGoing({required this.level, required this.streak});

  @override
  final QuestionLevel level;
  final int streak;

  /// Create a copy of InterviewSuggestion
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $InterviewKeepGoingCopyWith<InterviewKeepGoing> get copyWith =>
      _$InterviewKeepGoingCopyWithImpl<InterviewKeepGoing>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is InterviewKeepGoing &&
            (identical(other.level, level) || other.level == level) &&
            (identical(other.streak, streak) || other.streak == streak));
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType, level, streak);
  }

  @override
  String toString() {
    return 'InterviewSuggestion.keepGoing(level: $level, streak: $streak)';
  }
}

/// @nodoc
abstract mixin class $InterviewKeepGoingCopyWith<$Res>
    implements $InterviewSuggestionCopyWith<$Res> {
  factory $InterviewKeepGoingCopyWith(
          InterviewKeepGoing value, $Res Function(InterviewKeepGoing) _then) =
      _$InterviewKeepGoingCopyWithImpl;
  @override
  @useResult
  $Res call({QuestionLevel level, int streak});
}

/// @nodoc
class _$InterviewKeepGoingCopyWithImpl<$Res>
    implements $InterviewKeepGoingCopyWith<$Res> {
  _$InterviewKeepGoingCopyWithImpl(this._self, this._then);

  final InterviewKeepGoing _self;
  final $Res Function(InterviewKeepGoing) _then;

  /// Create a copy of InterviewSuggestion
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? level = null,
    Object? streak = null,
  }) {
    return _then(InterviewKeepGoing(
      level: null == level
          ? _self.level
          : level // ignore: cast_nullable_to_non_nullable
              as QuestionLevel,
      streak: null == streak
          ? _self.streak
          : streak // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc

class InterviewReview implements InterviewSuggestion {
  const InterviewReview(
      {required this.level,
      List<LocalizedText> topics = const <LocalizedText>[]})
      : _topics = topics;

  @override
  final QuestionLevel level;
  final List<LocalizedText> _topics;
  @JsonKey()
  List<LocalizedText> get topics {
    if (_topics is EqualUnmodifiableListView) return _topics;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_topics);
  }

  /// Create a copy of InterviewSuggestion
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $InterviewReviewCopyWith<InterviewReview> get copyWith =>
      _$InterviewReviewCopyWithImpl<InterviewReview>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is InterviewReview &&
            (identical(other.level, level) || other.level == level) &&
            const DeepCollectionEquality().equals(other.topics, _topics));
  }

  @override
  int get hashCode {
    return Object.hash(
        runtimeType, level, const DeepCollectionEquality().hash(_topics));
  }

  @override
  String toString() {
    return 'InterviewSuggestion.review(level: $level, topics: $topics)';
  }
}

/// @nodoc
abstract mixin class $InterviewReviewCopyWith<$Res>
    implements $InterviewSuggestionCopyWith<$Res> {
  factory $InterviewReviewCopyWith(
          InterviewReview value, $Res Function(InterviewReview) _then) =
      _$InterviewReviewCopyWithImpl;
  @override
  @useResult
  $Res call({QuestionLevel level, List<LocalizedText> topics});
}

/// @nodoc
class _$InterviewReviewCopyWithImpl<$Res>
    implements $InterviewReviewCopyWith<$Res> {
  _$InterviewReviewCopyWithImpl(this._self, this._then);

  final InterviewReview _self;
  final $Res Function(InterviewReview) _then;

  /// Create a copy of InterviewSuggestion
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? level = null,
    Object? topics = null,
  }) {
    return _then(InterviewReview(
      level: null == level
          ? _self.level
          : level // ignore: cast_nullable_to_non_nullable
              as QuestionLevel,
      topics: null == topics
          ? _self._topics
          : topics // ignore: cast_nullable_to_non_nullable
              as List<LocalizedText>,
    ));
  }
}

/// @nodoc
mixin _$InterviewHistory {
  /// Newest first.
  List<InterviewAttempt> get attempts;
  InterviewSuggestion? get suggestion;

  /// Create a copy of InterviewHistory
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $InterviewHistoryCopyWith<InterviewHistory> get copyWith =>
      _$InterviewHistoryCopyWithImpl<InterviewHistory>(
          this as InterviewHistory, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as InterviewHistory;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is InterviewHistory &&
            const DeepCollectionEquality()
                .equals(other.attempts, _this.attempts) &&
            (identical(other.suggestion, _this.suggestion) ||
                other.suggestion == _this.suggestion));
  }

  @override
  int get hashCode {
    final _this = this as InterviewHistory;
    return Object.hash(runtimeType,
        const DeepCollectionEquality().hash(_this.attempts), _this.suggestion);
  }

  @override
  String toString() {
    final _this = this as InterviewHistory;
    return 'InterviewHistory(attempts: ${_this.attempts}, suggestion: ${_this.suggestion})';
  }
}

/// @nodoc
abstract mixin class $InterviewHistoryCopyWith<$Res> {
  factory $InterviewHistoryCopyWith(
          InterviewHistory value, $Res Function(InterviewHistory) _then) =
      _$InterviewHistoryCopyWithImpl;
  @useResult
  $Res call({List<InterviewAttempt> attempts, InterviewSuggestion? suggestion});

  $InterviewSuggestionCopyWith<$Res>? get suggestion;
}

/// @nodoc
class _$InterviewHistoryCopyWithImpl<$Res>
    implements $InterviewHistoryCopyWith<$Res> {
  _$InterviewHistoryCopyWithImpl(this._self, this._then);

  final InterviewHistory _self;
  final $Res Function(InterviewHistory) _then;

  /// Create a copy of InterviewHistory
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? attempts = null,
    Object? suggestion = freezed,
  }) {
    return _then(InterviewHistory(
      attempts: null == attempts
          ? _self.attempts
          : attempts // ignore: cast_nullable_to_non_nullable
              as List<InterviewAttempt>,
      suggestion: freezed == suggestion
          ? _self.suggestion
          : suggestion // ignore: cast_nullable_to_non_nullable
              as InterviewSuggestion?,
    ));
  }

  /// Create a copy of InterviewHistory
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $InterviewSuggestionCopyWith<$Res>? get suggestion {
    if (_self.suggestion == null) {
      return null;
    }

    return $InterviewSuggestionCopyWith<$Res>(_self.suggestion!, (value) {
      return _then(_self.copyWith(suggestion: value));
    });
  }
}

/// Adds pattern-matching-related methods to [InterviewHistory].
extension InterviewHistoryPatterns on InterviewHistory {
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
    TResult Function(_InterviewHistory value)? $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _InterviewHistory() when $default != null:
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
    TResult Function(_InterviewHistory value) $default,
  ) {
    final _that = this;
    switch (_that) {
      case _InterviewHistory():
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
    TResult? Function(_InterviewHistory value)? $default,
  ) {
    final _that = this;
    switch (_that) {
      case _InterviewHistory() when $default != null:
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
            List<InterviewAttempt> attempts, InterviewSuggestion? suggestion)?
        $default, {
    required TResult orElse(),
  }) {
    final _that = this;
    switch (_that) {
      case _InterviewHistory() when $default != null:
        return $default(_that.attempts, _that.suggestion);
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
            List<InterviewAttempt> attempts, InterviewSuggestion? suggestion)
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _InterviewHistory():
        return $default(_that.attempts, _that.suggestion);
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
            List<InterviewAttempt> attempts, InterviewSuggestion? suggestion)?
        $default,
  ) {
    final _that = this;
    switch (_that) {
      case _InterviewHistory() when $default != null:
        return $default(_that.attempts, _that.suggestion);
      case _:
        return null;
    }
  }
}

/// @nodoc

class _InterviewHistory implements InterviewHistory {
  const _InterviewHistory(
      {List<InterviewAttempt> attempts = const <InterviewAttempt>[],
      this.suggestion})
      : _attempts = attempts;

  /// Newest first.
  final List<InterviewAttempt> _attempts;

  /// Newest first.
  @override
  @JsonKey()
  List<InterviewAttempt> get attempts {
    if (_attempts is EqualUnmodifiableListView) return _attempts;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_attempts);
  }

  @override
  final InterviewSuggestion? suggestion;

  /// Create a copy of InterviewHistory
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$InterviewHistoryCopyWith<_InterviewHistory> get copyWith =>
      __$InterviewHistoryCopyWithImpl<_InterviewHistory>(this, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _InterviewHistory &&
            const DeepCollectionEquality().equals(other.attempts, _attempts) &&
            (identical(other.suggestion, suggestion) ||
                other.suggestion == suggestion));
  }

  @override
  int get hashCode {
    return Object.hash(runtimeType,
        const DeepCollectionEquality().hash(_attempts), suggestion);
  }

  @override
  String toString() {
    return 'InterviewHistory(attempts: $attempts, suggestion: $suggestion)';
  }
}

/// @nodoc
abstract mixin class _$InterviewHistoryCopyWith<$Res>
    implements $InterviewHistoryCopyWith<$Res> {
  factory _$InterviewHistoryCopyWith(
          _InterviewHistory value, $Res Function(_InterviewHistory) _then) =
      __$InterviewHistoryCopyWithImpl;
  @override
  @useResult
  $Res call({List<InterviewAttempt> attempts, InterviewSuggestion? suggestion});

  @override
  $InterviewSuggestionCopyWith<$Res>? get suggestion;
}

/// @nodoc
class __$InterviewHistoryCopyWithImpl<$Res>
    implements _$InterviewHistoryCopyWith<$Res> {
  __$InterviewHistoryCopyWithImpl(this._self, this._then);

  final _InterviewHistory _self;
  final $Res Function(_InterviewHistory) _then;

  /// Create a copy of InterviewHistory
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? attempts = null,
    Object? suggestion = freezed,
  }) {
    return _then(_InterviewHistory(
      attempts: null == attempts
          ? _self._attempts
          : attempts // ignore: cast_nullable_to_non_nullable
              as List<InterviewAttempt>,
      suggestion: freezed == suggestion
          ? _self.suggestion
          : suggestion // ignore: cast_nullable_to_non_nullable
              as InterviewSuggestion?,
    ));
  }

  /// Create a copy of InterviewHistory
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $InterviewSuggestionCopyWith<$Res>? get suggestion {
    if (_self.suggestion == null) {
      return null;
    }

    return $InterviewSuggestionCopyWith<$Res>(_self.suggestion!, (value) {
      return _then(_self.copyWith(suggestion: value));
    });
  }
}

// dart format on
