// Package imports:
import 'package:collection/collection.dart';
import 'package:json_annotation/json_annotation.dart';

/// Position the learner is preparing for.
@JsonEnum()
enum TargetRole {
  @JsonValue('mobile')
  mobile('mobile'),

  @JsonValue('frontend')
  frontend('frontend'),

  @JsonValue('backend')
  backend('backend'),

  @JsonValue('fullstack')
  fullstack('fullstack');

  const TargetRole(this.apiValue);

  final String apiValue;

  /// Position (`positions.json` id) whose roadmaps and technologies fit this
  /// role; Fullstack starts from Back-end.
  String get positionId =>
      this == TargetRole.fullstack ? TargetRole.backend.apiValue : apiValue;

  /// The role stored as [apiValue]; Mobile when unknown.
  static TargetRole fromApiValue(String? value) =>
      TargetRole.values.firstWhereOrNull((item) => item.apiValue == value) ??
      TargetRole.mobile;
}
