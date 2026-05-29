import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:vnasa/ui/widgets/common/common_text.dart';

class CommonButton extends StatelessWidget {
  final bool isEnable;
  final Color? backgroundColor;
  final Color? backgroundColorDisable;
  final Color? outLineColor;
  final String btnText;
  final TextStyle? btnTextStyle;
  final Color? btnTextColorEnable;
  final Color? btnTextColorDisable;
  final bool isOutline;
  final VoidCallback? onPress;
  final double? height;
  final double? width;
  final FontStyle? textFontStyle;
  final bool isLoading;
  final bool isRadius;

  const CommonButton({
    super.key,
    required this.btnText,
    this.isEnable = true,
    this.backgroundColor,
    this.backgroundColorDisable,
    this.outLineColor,
    this.btnTextStyle,
    this.onPress,
    this.isOutline = false,
    this.height,
    this.width,
    this.textFontStyle,
    this.btnTextColorEnable,
    this.btnTextColorDisable,
    this.isLoading = false,
    this.isRadius = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(minHeight: height ?? 42.w),
      height: height ?? 42.w,
      width: width,
      child: ElevatedButton(
        style: ButtonStyle(
          backgroundColor: isOutline
              ? WidgetStateProperty.all(Colors.transparent)
              : isEnable
              ? WidgetStateProperty.all(
                  backgroundColor ?? Theme.of(context).primaryColor,
                )
              : WidgetStateProperty.all(
                  backgroundColorDisable ?? Theme.of(context).disabledColor,
                ),
          shape: WidgetStateProperty.all<RoundedRectangleBorder>(
            RoundedRectangleBorder(
              borderRadius: isRadius
                  ? BorderRadius.circular(12.r)
                  : BorderRadius.zero,
              side: isOutline
                  ? BorderSide(
                      color:
                          outLineColor ??
                          backgroundColor ??
                          Theme.of(context).primaryColor,
                    )
                  : BorderSide.none,
            ),
          ),
          shadowColor: WidgetStateProperty.all(Colors.transparent),
        ),
        onPressed: isEnable && !isLoading ? onPress : null,
        child: isLoading
            ? CupertinoActivityIndicator(
                radius: 12,
                color: isOutline
                    ? Theme.of(context).primaryColor
                    : Colors.white,
              )
            : CommonText(
                btnText,
                variant: Variant.h7,
                textColor:
                    btnTextStyle?.color ??
                    (isEnable
                        ? btnTextColorEnable ?? Colors.white
                        : btnTextColorDisable ??
                              Theme.of(
                                context,
                              ).primaryColor.withValues(alpha: 0.5)),
                textAlign: TextAlign.center,
                fontStyle: (textFontStyle ?? FontStyle.bold),
              ),
      ),
    );
  }
}
