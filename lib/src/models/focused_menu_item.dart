import 'package:flutter/widgets.dart';

/// One row in the menu shown by [FocusedMenuHolder].
class FocusedMenuItem {
  /// Row background. Defaults to the menu's background.
  Color? backgroundColor;

  /// Main content of the row, usually a [Text].
  Widget title;

  /// Widget shown at the end of the row, such as an [Icon].
  Widget? trailing;

  /// Called when the row is tapped. The menu closes first.
  Function onPressed;

  /// Creates a menu row.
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
