import 'package:flutter/widgets.dart';

/// A button in the toolbar shown above the menu (`toolbarActions`).
class ToolbarButtonItem {
  /// Icon of the button.
  Icon buttonIcon;

  /// Icon color. Defaults to the icon's own color.
  Color? buttonIconColor;

  /// Called when the button is tapped.
  VoidCallback onPressed;

  /// Creates a toolbar button.
  ToolbarButtonItem(
      {required this.buttonIcon,
      this.buttonIconColor,
      required this.onPressed});
}
