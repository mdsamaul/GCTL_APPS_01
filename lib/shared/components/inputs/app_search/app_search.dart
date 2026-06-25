import 'package:flutter/material.dart';
import 'package:gctl_apps/app/theme/dimensions/app_dimensions.dart';
import 'package:gctl_apps/shared/components/inputs/app_text_field/app_text_field.dart';

class AppSearch extends StatelessWidget {
  const AppSearch({
    super.key,
    this.controller,
    this.hint = 'Search...',
    this.onChanged,
    this.onSubmitted,
    this.onClear,
    this.debounceMilliseconds = 400,
    this.autofocus = false,
    this.enabled = true,
  });

  final TextEditingController? controller;
  final String hint;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final VoidCallback? onClear;
  final int debounceMilliseconds;
  final bool autofocus;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      controller: controller,
      hint: hint,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      enabled: enabled,
      autofocus: autofocus,
      prefixIcon: const Icon(Icons.search),
      suffixIcon: controller?.text.isNotEmpty == true
          ? IconButton(
              icon: const Icon(Icons.clear),
              onPressed: () {
                controller?.clear();
                onClear?.call();
                onChanged?.call('');
              },
            )
          : null,
      borderRadius: AppDimensions.radiusLg,
      textInputAction: TextInputAction.search,
    );
  }
}
