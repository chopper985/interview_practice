// Package imports:
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:injectable/injectable.dart';

// Project imports:
import 'package:interview_practice/features/reminder/domain/entities/reminder_settings.dart';
import 'package:interview_practice/features/reminder/domain/usecase/reminder_usecases.dart';

part 'reminder_cubit.freezed.dart';
part 'reminder_state.dart';

/// Daily reminder switch and time in the Profile settings.
@injectable
class ReminderCubit extends Cubit<ReminderState> {
  final GetReminderSettings _getSettings;
  final SaveReminderSettings _saveSettings;

  ReminderCubit(this._getSettings, this._saveSettings)
      : super(const ReminderState());

  void load() => emit(state.copyWith(settings: _getSettings()));

  Future<void> setEnabled(bool enabled) =>
      _save(state.settings.copyWith(enabled: enabled));

  Future<void> setTime(int hour, int minute) =>
      _save(state.settings.copyWith(hour: hour, minute: minute));

  Future<void> _save(ReminderSettings settings) async {
    if (state.saving) return;
    emit(state.copyWith(saving: true, permissionDenied: false));
    final saved = await _saveSettings(settings);
    if (isClosed) return;
    emit(
      state.copyWith(
        saving: false,
        settings: saved ? settings : state.settings,
        permissionDenied: !saved,
      ),
    );
  }
}
