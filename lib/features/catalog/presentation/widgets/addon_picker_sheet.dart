// Package imports:
import 'package:material_ui/material_ui.dart';

// Project imports:
import 'package:interview_practice/core/app/colors/app_palette.dart';
import 'package:interview_practice/core/app/languages/data/localization.dart';
import 'package:interview_practice/core/app/themes/data/app_text.dart';
import 'package:interview_practice/core/utils/sizer/design_size.dart';
import 'package:interview_practice/core/utils/widgets/app_badge.dart';
import 'package:interview_practice/features/catalog/presentation/widgets/track_icon_box.dart';
import 'package:interview_practice/features/content/domain/entities/track.dart';
import 'package:interview_practice/features/content/presentation/extensions/localized_text_extension.dart';

/// Multi-select of add-on modules (CV skills); pops the selected ids.
class AddonPickerSheet extends StatefulWidget {
  final List<Track> addons;
  final Set<String> suggested;
  final Set<String> initial;

  const AddonPickerSheet({
    super.key,
    required this.addons,
    required this.suggested,
    required this.initial,
  });

  @override
  State<AddonPickerSheet> createState() => _AddonPickerSheetState();
}

class _AddonPickerSheetState extends State<AddonPickerSheet> {
  late final ValueNotifier<Set<String>> _selected =
      ValueNotifier({...widget.initial});

  @override
  void dispose() {
    _selected.dispose();
    super.dispose();
  }

  void _toggle(String id) {
    final next = {..._selected.value};
    if (!next.remove(id)) next.add(id);
    _selected.value = next;
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.85,
        ),
        child: ValueListenableBuilder<Set<String>>(
          valueListenable: _selected,
          builder: (context, selected, _) => Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(16.dsp, 16.dsp, 16.dsp, 4.dsp),
                child: Text(
                  Strings.addonsTitle.i18n,
                  style: AppText.sans(18, height: 26, weight: FontWeight.w600),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.dsp),
                child: Text(
                  Strings.addonsHint.i18n,
                  style: AppText.sans(
                    13,
                    height: 18,
                    color: AppPalette.onSurfaceVariant,
                  ),
                ),
              ),
              SizedBox(height: 8.dsp),
              Flexible(
                child: ListView(
                  shrinkWrap: true,
                  padding: EdgeInsets.symmetric(horizontal: 8.dsp),
                  children: [
                    for (final addon in widget.addons)
                      CheckboxListTile(
                        value: selected.contains(addon.id),
                        onChanged: (_) => _toggle(addon.id),
                        activeColor: AppPalette.primaryStrong,
                        controlAffinity: ListTileControlAffinity.trailing,
                        secondary: TrackIconBox(trackId: addon.id, size: 32),
                        title: Wrap(
                          spacing: 6.dsp,
                          runSpacing: 2.dsp,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            Text(
                              addon.name.text,
                              style: AppText.sans(
                                14,
                                height: 20,
                                weight: FontWeight.w600,
                              ),
                            ),
                            if (widget.suggested.contains(addon.id))
                              AppBadge(
                                label: Strings.addonsSuggested.i18n,
                                background: AppPalette.tealContainer,
                                foreground: AppPalette.teal,
                              ),
                          ],
                        ),
                        subtitle: addon.tagline == null
                            ? null
                            : Text(
                                addon.tagline!.text,
                                style: AppText.sans(
                                  12,
                                  height: 16,
                                  color: AppPalette.onSurfaceVariant,
                                ),
                              ),
                      ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.all(16.dsp),
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: AppPalette.primaryStrong,
                    foregroundColor: AppPalette.onPrimaryStrong,
                    minimumSize: Size.fromHeight(48.dsp),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.dsp),
                    ),
                  ),
                  onPressed: () => Navigator.of(context).pop(selected),
                  child: Text(
                    Strings.addonsSave.i18n.fill([selected.length]),
                    style: AppText.sans(
                      15,
                      weight: FontWeight.w600,
                      color: AppPalette.onPrimaryStrong,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
