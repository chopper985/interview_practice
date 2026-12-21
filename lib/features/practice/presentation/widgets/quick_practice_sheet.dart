// Package imports:
import 'package:material_ui/material_ui.dart';

// Project imports:
import 'package:hirebound/core/app/colors/app_palette.dart';
import 'package:hirebound/core/app/languages/data/localization.dart';
import 'package:hirebound/core/app/themes/data/app_text.dart';
import 'package:hirebound/core/utils/sizer/design_size.dart';
import 'package:hirebound/core/utils/widgets/app_search_field.dart';
import 'package:hirebound/features/content/presentation/extensions/localized_text_extension.dart';
import 'package:hirebound/features/practice/domain/entities/practice_hub.dart';
import 'package:hirebound/features/practice/presentation/widgets/hub_sections.dart';

/// Every quick practice with a search box; pops the chosen one.
class QuickPracticeSheet extends StatefulWidget {
  final List<QuickPractice> practices;

  const QuickPracticeSheet({super.key, required this.practices});

  static Future<QuickPractice?> show(
    BuildContext context,
    List<QuickPractice> practices,
  ) =>
      showModalBottomSheet<QuickPractice>(
        context: context,
        isScrollControlled: true,
        backgroundColor: AppPalette.surfaceContainer,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(16.dsp)),
        ),
        builder: (_) => QuickPracticeSheet(practices: practices),
      );

  @override
  State<QuickPracticeSheet> createState() => _QuickPracticeSheetState();
}

class _QuickPracticeSheetState extends State<QuickPracticeSheet> {
  final ValueNotifier<String> _query = ValueNotifier('');

  @override
  void dispose() {
    _query.dispose();
    super.dispose();
  }

  List<QuickPractice> _filter(String query) {
    final needle = query.trim().toLowerCase();
    if (needle.isEmpty) return widget.practices;
    return [
      for (final practice in widget.practices)
        if (practice.track.name.text.toLowerCase().contains(needle) ||
            practice.track.id.toLowerCase().contains(needle))
          practice,
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      // Keeps the list above the keyboard while searching.
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SafeArea(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(context).height * 0.85,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: EdgeInsets.fromLTRB(16.dsp, 16.dsp, 16.dsp, 12.dsp),
                child: Text(
                  Strings.hubQuickTitle.i18n,
                  style: AppText.sans(16, height: 22, weight: FontWeight.w600),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.dsp),
                child: AppSearchField(
                  hint: Strings.onboardingStackSearchHint.i18n,
                  onChanged: (value) => _query.value = value,
                ),
              ),
              SizedBox(height: 8.dsp),
              Flexible(
                child: ValueListenableBuilder<String>(
                  valueListenable: _query,
                  builder: (context, query, _) {
                    final practices = _filter(query);
                    if (practices.isEmpty) {
                      return Padding(
                        padding: EdgeInsets.all(24.dsp),
                        child: Text(
                          Strings.onboardingStackNoResult.i18n,
                          textAlign: TextAlign.center,
                          style: AppText.sans(
                            13,
                            height: 18,
                            color: AppPalette.onSurfaceVariant,
                          ),
                        ),
                      );
                    }
                    return ListView.builder(
                      shrinkWrap: true,
                      padding: EdgeInsets.fromLTRB(
                        16.dsp,
                        0,
                        16.dsp,
                        16.dsp,
                      ),
                      itemCount: practices.length,
                      itemBuilder: (context, index) => QuickPracticeRow(
                        practice: practices[index],
                        onTap: () =>
                            Navigator.of(context).pop(practices[index]),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
