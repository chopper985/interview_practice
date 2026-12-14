// Package imports:
import 'package:material_ui/material_ui.dart';

// Project imports:
import 'package:hirebound/core/app/colors/app_palette.dart';
import 'package:hirebound/core/app/languages/data/localization.dart';
import 'package:hirebound/core/app/themes/data/app_text.dart';
import 'package:hirebound/core/utils/sizer/design_size.dart';

/// Search box with a clear button. Owns its controller so typing never
/// rebuilds the field from state; the caller keeps the query.
class AppSearchField extends StatefulWidget {
  final String initial;
  final String hint;
  final ValueChanged<String> onChanged;

  const AppSearchField({
    super.key,
    required this.hint,
    required this.onChanged,
    this.initial = '',
  });

  @override
  State<AppSearchField> createState() => _AppSearchFieldState();
}

class _AppSearchFieldState extends State<AppSearchField> {
  late final TextEditingController _controller =
      TextEditingController(text: widget.initial);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _clear() {
    _controller.clear();
    widget.onChanged('');
  }

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(8.dsp),
      borderSide: const BorderSide(color: AppPalette.surfaceHigh),
    );
    return TextField(
      controller: _controller,
      onChanged: widget.onChanged,
      textInputAction: TextInputAction.search,
      style: AppText.sans(15, height: 22),
      cursorColor: AppPalette.primary,
      decoration: InputDecoration(
        hintText: widget.hint,
        hintStyle: AppText.sans(
          15,
          height: 22,
          color: AppPalette.onSurfaceVariant.withValues(alpha: 0.6),
        ),
        prefixIcon: Icon(
          Icons.search,
          size: 20.dsp,
          color: AppPalette.onSurfaceVariant,
        ),
        suffixIcon: ValueListenableBuilder<TextEditingValue>(
          valueListenable: _controller,
          builder: (context, value, _) => value.text.isEmpty
              ? const SizedBox.shrink()
              : IconButton(
                  tooltip: Strings.roadmapsClearSearch.i18n,
                  onPressed: _clear,
                  icon: Icon(
                    Icons.close,
                    size: 18.dsp,
                    color: AppPalette.onSurfaceVariant,
                  ),
                ),
        ),
        filled: true,
        fillColor: AppPalette.surfaceLow,
        contentPadding: EdgeInsets.symmetric(vertical: 12.dsp),
        enabledBorder: border,
        focusedBorder: border.copyWith(
          borderSide: const BorderSide(color: AppPalette.primaryStrong),
        ),
      ),
    );
  }
}
