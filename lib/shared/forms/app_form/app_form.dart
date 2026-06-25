import 'package:flutter/material.dart';
import 'package:gctl_apps/shared/components/buttons/app_button/app_button.dart';

class AppForm extends StatefulWidget {
  const AppForm({
    super.key,
    required this.fields,
    this.onSubmit,
    this.submitLabel = 'Submit',
    this.isLoading = false,
    this.spacing = 16,
    this.autovalidateMode = AutovalidateMode.disabled,
    this.showSubmitButton = true,
    this.submitButton,
    this.padding = const EdgeInsets.all(16),
  });

  final List<AppFormField> fields;
  final Future<void> Function()? onSubmit;
  final String submitLabel;
  final bool isLoading;
  final double spacing;
  final AutovalidateMode autovalidateMode;
  final bool showSubmitButton;
  final Widget? submitButton;
  final EdgeInsetsGeometry padding;

  @override
  State<AppForm> createState() => _AppFormState();
}

class _AppFormState extends State<AppForm> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      autovalidateMode: widget.autovalidateMode,
      child: Padding(
        padding: widget.padding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ...widget.fields.where((f) => f.visible).map(
                  (field) => Padding(
                    padding: EdgeInsets.only(bottom: widget.spacing),
                    child: field.builder(context),
                  ),
                ),
            if (widget.showSubmitButton) ...[
              SizedBox(height: widget.spacing),
              widget.submitButton ??
                  AppButton(
                    label: widget.submitLabel,
                    isLoading: widget.isLoading,
                    onPressed: () async {
                      if (_formKey.currentState?.validate() ?? false) {
                        await widget.onSubmit?.call();
                      }
                    },
                  ),
            ],
          ],
        ),
      ),
    );
  }
}

typedef AppFormFieldBuilder = Widget Function(BuildContext context);

class AppFormField {
  const AppFormField({
    required this.key,
    required this.builder,
    this.flex = 1,
    this.visible = true,
  });

  final String key;
  final AppFormFieldBuilder builder;
  final int flex;
  final bool visible;
}
