import 'package:flutter/material.dart';

class FocusedMenuItem {
  Color? backgroundColor;
  Widget title;
  Widget? trailing;
  Function onPressed;

  FocusedMenuItem({
    this.backgroundColor,
    required this.title,
    Widget? trailing,
    @Deprecated('Use trailing instead.') Icon? trailingIcon,
    required this.onPressed,
  }) : trailing = trailing ?? trailingIcon;

  @Deprecated('Use trailing instead.')
  Icon? get trailingIcon => trailing is Icon ? trailing as Icon : null;
}
