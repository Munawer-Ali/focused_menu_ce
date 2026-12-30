## [1.1.4]

* Screenshot on pub.dev and in the README, topics for pub.dev search.

## [1.1.3]

* Formatting.

## [1.1.2]

* Imports `package:flutter/widgets.dart` wherever Material isn't needed, so the package analyzes cleanly on Flutter 3.47+ (Material moving to `material_ui`) and still supports older Flutter versions.
* API docs for menu items, toolbar buttons and the library.

## [1.1.1]

* API docs for all public classes and members.
* Shorter package description, formatting.

## [1.1.0]

First release as `focused_menu_ce`, a maintained fork of `focused_menu` 1.0.5.

* Includes the unreleased work from the original repository: `FocusedMenuHolderController`, `toolbarActions`, `onOpened`/`onClosed`, `trailing` widget, optional `onPressed`.
* `modals.dart` and `FocusedMenuItem.trailingIcon` from 1.0.x still work (deprecated).
* Menu is positioned relative to the navigator it opens in, so it lines up inside nested navigators.
* Menu is kept on screen horizontally.
* `controller.close()` does nothing when the menu is already closed (it used to pop the page); new `controller.isOpened`.
* Translucent `blurBackgroundColor` values are respected.
* New `useRootNavigator` option.
* Requires Dart 3.6 / Flutter 3.27.

## [1.0.0] - June 18, 2020

* Add Focused Menu to Any Widget you Want
* Customizations to change The Focused Menu and Animations according to your Application Needs.

## [1.0.1] - June 24,2020

* Added Customizable offset of Menu from Selected Item
* Added BottomOffsetHeight for Screens with Bottom Navigation Bar

## [1.0.2] - December 23,2020

* Added openWithTap: true|false to Open Focused Menu on Tap rather than a Long Press