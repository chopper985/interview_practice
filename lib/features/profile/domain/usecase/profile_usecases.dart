// Flutter imports:
import 'package:flutter/foundation.dart';

// Package imports:
import 'package:injectable/injectable.dart';

// Project imports:
import 'package:hirebound/features/profile/domain/entities/learner_profile.dart';
import 'package:hirebound/features/profile/domain/repositories/profile_repository.dart';

@injectable
class GetProfile {
  final ProfileRepository _repository;

  GetProfile(this._repository);

  LearnerProfile? call() => _repository.profile;
}

@injectable
class SaveProfile {
  final ProfileRepository _repository;

  SaveProfile(this._repository);

  Future<LearnerProfile> call(ProfileFields fields) => _repository.save(fields);
}

@injectable
class StoreAvatar {
  final ProfileRepository _repository;

  StoreAvatar(this._repository);

  /// Returns the stored file name.
  Future<String> call(String sourcePath) => _repository.storeAvatar(sourcePath);
}

@injectable
class GetAvatarPath {
  final ProfileRepository _repository;

  GetAvatarPath(this._repository);

  Future<String?> call(String? fileName) async =>
      fileName == null ? null : _repository.avatarPath(fileName);
}

/// Builds the profile from the signed-in account (name, email, photo), so
/// the learner does not type them again. Creates it when there is none,
/// otherwise only fills the empty email and avatar.
@injectable
class FillProfileFromAccount {
  /// Google serves a small photo by default; ask for a sharper one.
  static final RegExp _googlePhotoSize = RegExp(r'=s\d+-c$');

  final ProfileRepository _repository;

  FillProfileFromAccount(this._repository);

  Future<void> call({
    String? name,
    String? email,
    String? photoUrl,
  }) async {
    final current = _repository.profile?.fields;
    final fields = current ?? _fromAccount(name);
    if (fields == null) return;
    var filled = fields;
    if (fields.email == null && email != null && email.isNotEmpty) {
      filled = filled.copyWith(email: () => email);
    }
    if (fields.avatarFileName == null && photoUrl != null) {
      try {
        final file = await _repository.storeAvatarFromUrl(
          photoUrl.replaceFirst(_googlePhotoSize, '=s400-c'),
        );
        filled = filled.copyWith(avatarFileName: () => file);
      } catch (error) {
        debugPrint('Account photo download failed: $error');
      }
    }
    if (current == null || filled != current) await _repository.save(filled);
  }

  /// A new profile with the account's name and default answers, which the
  /// learner can change later. `null` without a name.
  static ProfileFields? _fromAccount(String? name) {
    final trimmed = name?.trim() ?? '';
    if (trimmed.isEmpty) return null;
    return ProfileFields(
      displayName: trimmed.length > ProfileFields.maxNameLength
          ? trimmed.substring(0, ProfileFields.maxNameLength)
          : trimmed,
      role: TargetRole.mobile,
      experience: ExperienceLevel.fresher,
      techStack: const [],
    );
  }
}
