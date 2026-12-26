import 'package:flutter/material.dart';
import 'package:focused_menu_ce/src/models/focused_menu_item.dart';
import 'package:focused_menu_ce/src/widgets/focused_menu_datails.dart';

class FocusedMenuHolderController {
  late _FocusedMenuHolderState _widgetState;

  void _addState(_FocusedMenuHolderState widgetState) {
    this._widgetState = widgetState;
  }

  /// Whether the menu is currently shown.
  bool get isOpened => _widgetState._menuRoute?.isActive ?? false;

  void open() {
    _widgetState.openMenu(_widgetState.context);
  }

  /// Closes the menu if it is open. Does nothing if it was already closed.
  void close() {
    _widgetState.closeMenu();
  }
}

class FocusedMenuHolder extends StatefulWidget {
  final Widget child;
  final double? menuItemExtent;
  final double? menuWidth;
  final List<FocusedMenuItem> menuItems;
  final bool? animateMenuItems;
  final BoxDecoration? menuBoxDecoration;
  final Function? onPressed;
  final Duration? duration;
  final double? blurSize;
  final Color? blurBackgroundColor;
  final double? bottomOffsetHeight;
  final double? menuOffset;

  /// Actions to be shown in the toolbar.
  final List<Widget>? toolbarActions;

  /// Enable scroll in menu. Default is true.
  final bool enableMenuScroll;

  /// Open with tap insted of long press.
  final bool openWithTap;
  final FocusedMenuHolderController? controller;
  final VoidCallback? onOpened;
  final VoidCallback? onClosed;

  /// Open the menu on the root navigator instead of the nearest one.
  final bool useRootNavigator;

  const FocusedMenuHolder({
    Key? key,
    required this.child,
    required this.menuItems,
    this.onPressed,
    this.duration,
    this.menuBoxDecoration,
    this.menuItemExtent,
    this.animateMenuItems,
    this.blurSize,
    this.blurBackgroundColor,
    this.menuWidth,
    this.bottomOffsetHeight,
    this.menuOffset,
    this.toolbarActions,
    this.enableMenuScroll = true,
    this.openWithTap = false,
    this.controller,
    this.onOpened,
    this.onClosed,
    this.useRootNavigator = false,
  }) : super(key: key);

  @override
  _FocusedMenuHolderState createState() => _FocusedMenuHolderState();
}

class _FocusedMenuHolderState extends State<FocusedMenuHolder> {
  GlobalKey containerKey = GlobalKey();
  Offset childOffset = Offset(0, 0);
  Size? childSize;

  Route<void>? _menuRoute;

  @override
  void initState() {
    super.initState();
    widget.controller?._addState(this);
  }

  @override
  void didUpdateWidget(FocusedMenuHolder oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller != oldWidget.controller) {
      widget.controller?._addState(this);
    }
  }

  void closeMenu() {
    final route = _menuRoute;
    if (route == null || !route.isActive) {
      return;
    }
    if (route.isCurrent) {
      route.navigator!.pop();
    } else {
      route.navigator!.removeRoute(route);
    }
  }

  void _getOffset(NavigatorState navigator) {
    RenderBox renderBox =
        containerKey.currentContext!.findRenderObject() as RenderBox;
    Size size = renderBox.size;
    final overlayBox =
        navigator.overlay?.context.findRenderObject() as RenderBox?;
    Offset offset = renderBox.localToGlobal(Offset.zero, ancestor: overlayBox);
    setState(() {
      this.childOffset = Offset(offset.dx, offset.dy);
      childSize = size;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        key: containerKey,
        onTap: () async {
          widget.onPressed?.call();
          if (widget.openWithTap) {
            await openMenu(context);
          }
        },
        onLongPress: () async {
          if (!widget.openWithTap) {
            await openMenu(context);
          }
        },
        child: widget.child);
  }

  Future openMenu(BuildContext context) async {
    if (_menuRoute?.isActive ?? false) {
      return;
    }
    final navigator =
        Navigator.of(context, rootNavigator: widget.useRootNavigator);
    _getOffset(navigator);
    widget.onOpened?.call();

    final route = _menuRoute = PageRouteBuilder<void>(
      transitionDuration: widget.duration ?? Duration(milliseconds: 100),
      pageBuilder: (context, animation, secondaryAnimation) {
        animation = Tween(begin: 0.0, end: 1.0).animate(animation);
        return FadeTransition(
          opacity: animation,
          child: FocusedMenuDetails(
            itemExtent: widget.menuItemExtent,
            menuBoxDecoration: widget.menuBoxDecoration,
            child: widget.child,
            childOffset: childOffset,
            childSize: childSize,
            menuItems: widget.menuItems,
            blurSize: widget.blurSize,
            menuWidth: widget.menuWidth,
            blurBackgroundColor: widget.blurBackgroundColor,
            animateMenu: widget.animateMenuItems ?? true,
            bottomOffsetHeight: widget.bottomOffsetHeight ?? 0,
            menuOffset: widget.menuOffset ?? 0,
            toolbarActions: widget.toolbarActions,
            enableMenuScroll: widget.enableMenuScroll,
          ),
        );
      },
      fullscreenDialog: true,
      opaque: false,
    );
    await navigator.push(route).whenComplete(() {
      if (_menuRoute == route) {
        _menuRoute = null;
      }
      widget.onClosed?.call();
    });
  }
}
