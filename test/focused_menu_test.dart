import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:focused_menu_ce/focused_menu.dart';

List<FocusedMenuItem> _items(List<String> log) => [
      FocusedMenuItem(
          title: const Text('Share'), onPressed: () => log.add('share')),
      FocusedMenuItem(
          title: const Text('Delete'), onPressed: () => log.add('delete')),
    ];

void main() {
  testWidgets('long press opens the menu and an item runs its callback',
      (tester) async {
    final log = <String>[];
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: Center(
          child: FocusedMenuHolder(
            menuItems: _items(log),
            child: const SizedBox(width: 100, height: 50, child: Text('card')),
          ),
        ),
      ),
    ));
    await tester.longPress(find.text('card'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    expect(log, ['delete']);
    expect(find.text('Delete'), findsNothing);
  });

  testWidgets('controller.close() after the menu was dismissed keeps the page',
      (tester) async {
    final controller = FocusedMenuHolderController();
    await tester.pumpWidget(MaterialApp(
      home: const Scaffold(body: Text('home')),
      routes: {
        '/list': (_) => Scaffold(
              body: Center(
                child: FocusedMenuHolder(
                  controller: controller,
                  menuItems: _items([]),
                  child: const SizedBox(
                      width: 100, height: 50, child: Text('card')),
                ),
              ),
            ),
      },
    ));
    tester.state<NavigatorState>(find.byType(Navigator)).pushNamed('/list');
    await tester.pumpAndSettle();
    controller.open();
    await tester.pumpAndSettle();
    await tester.tapAt(const Offset(5, 5));
    await tester.pumpAndSettle();
    expect(find.text('Share'), findsNothing);
    controller.close();
    await tester.pumpAndSettle();
    expect(find.text('card'), findsOneWidget);
  });

  testWidgets('menu lines up with the child inside a nested navigator',
      (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: Padding(
          padding: const EdgeInsets.only(top: 120, left: 40),
          child: Navigator(
            onGenerateRoute: (_) => MaterialPageRoute(
              builder: (_) => Scaffold(
                body: Align(
                  alignment: Alignment.topLeft,
                  child: FocusedMenuHolder(
                    menuItems: _items([]),
                    child: const SizedBox(
                        width: 100, height: 50, child: Text('card')),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    ));
    final before = tester.getTopLeft(find.text('card'));
    await tester.longPress(find.text('card'));
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(find.text('card').last), before);
  });

  testWidgets('a translucent blurBackgroundColor is used as given',
      (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: Center(
          child: FocusedMenuHolder(
            blurBackgroundColor: Colors.black.withAlpha(51),
            menuItems: _items([]),
            child: const SizedBox(width: 100, height: 50, child: Text('card')),
          ),
        ),
      ),
    ));
    await tester.longPress(find.text('card'));
    await tester.pumpAndSettle();
    final colors = tester
        .widgetList<Container>(find.descendant(
            of: find.byType(BackdropFilter), matching: find.byType(Container)))
        .map((c) => c.color)
        .toList();
    expect(colors, contains(Colors.black.withAlpha(51)));
  });

  testWidgets('trailingIcon from focused_menu 1.0.x still shows',
      (tester) async {
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: Center(
          child: FocusedMenuHolder(
            onPressed: () {},
            menuItems: [
              FocusedMenuItem(
                title: const Text('Share'),
                // ignore: deprecated_member_use_from_same_package
                trailingIcon: const Icon(Icons.share),
                onPressed: () {},
              ),
            ],
            child: const SizedBox(width: 100, height: 50, child: Text('card')),
          ),
        ),
      ),
    ));
    await tester.longPress(find.text('card'));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.share), findsOneWidget);
  });
}
