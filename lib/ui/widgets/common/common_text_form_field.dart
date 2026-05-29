import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:vnasa/lib.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CommonTextFormField extends FormField<String> {
  final TextEditingController? textEditingController;

  CommonTextFormField({
    super.key,
    bool isRequire = false,
    super.initialValue,
    String? hint,
    String? title,
    String errorText = '',
    Widget? action,
    int? maxLines = 1,
    int? minLines,
    int? maxLength = 250,
    super.onSaved,
    bool isPassword = false,
    TextInputType? keyboardType,
    TextInputAction? textInputAction,
    TextCapitalization? textCapitalization,
    this.textEditingController,
    super.validator,
    ValueChanged<String>? onChanged,
    ValueChanged<bool>? onFocusChange,
    VoidCallback? onEditingComplete,
    List<TextInputFormatter>? inputFormatters,
    Color? backgroundColor,
    String? description,
    Widget? icon,
    Widget? suffix,
    Widget? prefix,
    EdgeInsets? padding,
    BoxDecoration? boxDecoration,
    FocusNode? focusNode,
    TextAlign? textAlign,
    TextStyle? style,
    TextStyle? styleTitle,
    bool readOnly = false,
    final bool? enabled,
    super.autovalidateMode,
  }) : assert(
         (maxLines == null) || (minLines == null) || (maxLines >= minLines),
         "minLines can't be greater than maxLines",
       ),
       super(
         builder: (field) {
           final state = field as AppTextFormFieldState;
           return Column(
             crossAxisAlignment: CrossAxisAlignment.start,
             mainAxisAlignment: MainAxisAlignment.center,
             children: [
               if (title != null)
                 Padding(
                   padding: const EdgeInsets.only(bottom: 4),
                   child: Row(
                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                     children: [
                       RichText(
                         textAlign: TextAlign.center,
                         text: TextSpan(
                           style:
                               styleTitle ??
                               Theme.of(field.context).textTheme.labelMedium
                                   ?.copyWith(color: AppColor.white),
                           text: title,
                           children: [
                             if (isRequire)
                               TextSpan(
                                 style:
                                     (styleTitle ??
                                     Theme.of(field.context)
                                         .textTheme
                                         .labelMedium
                                         ?.copyWith(color: Colors.redAccent)),
                                 text: '*',
                               ),
                           ],
                         ),
                       ),
                       ?action,
                     ],
                   ),
                 ),
               Stack(
                 children: [
                   Focus(
                     onFocusChange: onFocusChange,
                     child: CupertinoTextField(
                       magnifierConfiguration:
                           TextMagnifierConfiguration.disabled,
                       textInputAction: textInputAction ?? TextInputAction.done,
                       readOnly: readOnly,
                       controller: state.textEditingController,
                       padding:
                           padding ??
                           EdgeInsets.fromLTRB(8.w, 12.w, 16.w, 12.w),
                       obscureText: isPassword,
                       minLines: minLines,
                       maxLines: maxLines,
                       maxLength: maxLength,
                       placeholder: hint,
                       suffix: suffix,
                       prefix: prefix,
                       enabled: enabled ?? true,
                       onChanged: (value) {
                         if (onChanged != null) {
                           onChanged(value);
                         }
                         field.didChange(value);
                       },
                       onEditingComplete: () {
                         FocusScope.of(field.context).requestFocus(FocusNode());
                         if (onEditingComplete != null) {
                           onEditingComplete();
                         }
                       },
                       decoration:
                           boxDecoration ??
                           BoxDecoration(
                             color: backgroundColor,
                             border: Border.all(
                               color: field.hasError || errorText.isNotEmpty
                                   ? Colors.redAccent
                                   : AppColor.white50,
                               width: 1,
                             ),
                             borderRadius: BorderRadius.circular(12.r),
                           ),
                       style:
                           style ??
                           Theme.of(field.context).textTheme.labelMedium
                               ?.copyWith(color: AppColor.white),
                       keyboardType: keyboardType ?? TextInputType.text,
                       placeholderStyle: Theme.of(field.context)
                           .textTheme
                           .labelMedium
                           ?.copyWith(color: AppColor.white50),
                       inputFormatters: [...inputFormatters ?? []],
                       textCapitalization:
                           textCapitalization ?? TextCapitalization.none,
                       focusNode: focusNode,
                       textAlign: textAlign ?? TextAlign.left,
                     ),
                   ),
                   ?icon,
                 ],
               ),
               if (field.hasError || errorText.isNotEmpty)
                 Text(
                   errorText.isNotEmpty ? errorText : field.errorText!,
                   style: Theme.of(field.context).textTheme.labelSmall
                       ?.copyWith(
                         fontWeight: FontWeight.w400,
                         color: Colors.redAccent,
                       ),
                 ),
             ],
           );
         },
       );

  @override
  AppTextFormFieldState createState() {
    return AppTextFormFieldState();
  }
}

class AppTextFormFieldState extends FormFieldState<String> {
  late TextEditingController textEditingController;

  @override
  void initState() {
    super.initState();
    textEditingController =
        (widget as CommonTextFormField).textEditingController ??
        TextEditingController(text: widget.initialValue);
  }

  @override
  void dispose() {
    textEditingController.dispose();
    super.dispose();
  }
}
