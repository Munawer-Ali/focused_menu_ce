# focused_menu_ce

[![pub package](https://img.shields.io/pub/v/focused_menu_ce.svg)](https://pub.dev/packages/focused_menu_ce)

A maintained fork of [focused_menu](https://pub.dev/packages/focused_menu) by Paras Jain (retroportalstudio). The last focused_menu release is 1.0.5 from March 2021; the controller and toolbar features on its GitHub were never published. This fork publishes them and fixes the bugs below.

**Switching from focused_menu:** change the dependency to `focused_menu_ce: ^1.1.4` and imports from `package:focused_menu/...` to `package:focused_menu_ce/...`. The 1.0.x API still works (`modals.dart`, `trailingIcon`).

**What's fixed in this fork**
- The menu no longer goes off the left edge of the screen for widgets in the middle of a wide screen
- The menu and the focused copy line up with the widget inside nested navigators, tabs and other non-full-screen navigators
- `FocusedMenuHolderController.close()` only closes the menu; before, calling it after the user had already dismissed the menu popped your page
- A translucent `blurBackgroundColor` is used as given (an opaque one still gets 70% opacity, as before)
- New `useRootNavigator` option and `controller.isOpened`
- Dart 3, current Flutter

This is an easy to implement package for adding Focused Menu to Flutter Applications


<p float="center">
  <img src="https://github.com/retroportalstudio/focused_menu/raw/master/example/repo_files/focused_menu.gif" width="400" />
  <img src="https://github.com/retroportalstudio/focused_menu/raw/master/example/repo_files/using-controller.gif" width="400" /> 
  <img src="https://github.com/retroportalstudio/focused_menu/raw/master/example/repo_files/bottomToolbar.gif" width="400" />
</p>

---

<img src="https://raw.githubusercontent.com/Munawer-Ali/focused_menu_ce/master/screenshots/focused_menu.png" width="360" alt="FocusedMenuHolder menu open over a blurred grid" />

## Getting Started
Fist install the dependency

### Add dependency

```yaml
dependencies:
  focused_menu_ce: ^1.1.4
```

### Import package

```dart
import 'package:focused_menu_ce/focused_menu.dart';
```
## Usage
To Use, simply Wrap the Widget you want to add Focused Menu to, with FocusedMenuHolder:
```dart
FocusedMenuHolder(
  menuItems: <FocusedMenuItem>[
    FocusedMenuItem(
      title: Text("This is a button"),
      trailing: Icon(Icons.open_in_new),
      onPressed: () {},
    ),
  ],
  child: CircleAvatar(
    child: Image.asset("assets/images/dp_default.png"),
  ),
),
```

---

## Customizations

In order to customize your focused menu you can change any of the available attributes

```dart
FocusedMenuHolder(
  menuOffset: 0,
  controller: _avatarController,
  animateMenuItems: true,
  blurBackgroundColor: Colors.pink,
  blurSize: 20,
  bottomOffsetHeight: 20,
  duration: Duration(milliseconds: 500),
  menuBoxDecoration:
      BoxDecoration(borderRadius: BorderRadius.circular(20)),
  menuItemExtent: 60,
  menuWidth: 200,
  openWithTap: true,
  enableMenuScroll: false,
  toolbarButtons: [
    ToolbarButtonItem(buttonIcon: Icon(Icons.delete,), onPressed: () {}, buttonIconColor: Colors.red),
    ToolbarButtonItem(buttonIcon: Icon(Icons.share), onPressed: () {}, buttonIconColor: Colors.blue),
  ],
  onOpened: () => print('Opened'),
  onClosed: () => print('onClosed'),
  onPressed: () {},
  menuItems: <FocusedMenuItem>[
    FocusedMenuItem(
      backgroundColor: Colors.green,
      title: Text("This is a button"),
      trailing: Icon(Icons.open_in_new),
      onPressed: () {},
    ),
  ],
  child: CircleAvatar(
    child: Image.asset("assets/images/dp_default.png"),
  ),
),
```

<br>
<div align="center" >
  <p>Thanks to all contributors</p>
  <a href="https://github.com/retroportalstudio/focused_menu/graphs/contributors">
    <img src="https://contrib.rocks/image?repo=retroportalstudio/focused_menu" />
  </a>
</div>
<br>


## License
[MIT](https://choosealicense.com/licenses/mit/)


## FAQ

**Is focused_menu still maintained?**
The last focused_menu release was 1.0.5 in March 2021. `focused_menu_ce` is a maintained fork that keeps that API and adds the unreleased controller/toolbar features from the original GitHub repository.

**Why does the focused menu show in the wrong place?**
`focused_menu` used screen coordinates even when the navigator didn't start at the top-left of the screen, and didn't keep the menu inside the screen. `focused_menu_ce` measures against the navigator the menu opens in and keeps the menu visible.

**My page disappears when I call controller.close().**
In `focused_menu` the controller thought the menu was still open after the user tapped outside it, so `close()` popped the page instead. Fixed in `focused_menu_ce`.

**Where do I report bugs?**
On the [issue tracker](https://github.com/Munawer-Ali/focused_menu_ce/issues).
