import 'package:design_system/design_system.dart';
import 'package:design_system_example/screens/icons_screen.dart';
import 'package:design_system_example/screens/storybook/list_tile_transaction_storybook.dart';
import 'package:design_system_example/screens/storybook/primary_button_storybook.dart';
import 'package:design_system_example/screens/tokens_screen.dart';
import 'package:design_system_example/screens/typography_screen.dart';
import 'package:easy_sidemenu/easy_sidemenu.dart';
import 'package:flutter/material.dart';
import 'package:design_system_example/screens/storybook/secondary_button_storybook.dart';
import 'package:design_system_example/screens/storybook/text_button_storybook.dart';
import 'package:design_system_example/screens/storybook/link_button_storybook.dart';
import 'package:design_system_example/screens/storybook/dropdown_button_storybook.dart';
import 'package:design_system_example/screens/storybook/bottom_sheet_storybook.dart';

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return DsProvider(
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      builder: (ThemeMode themeMode, ThemeData light, ThemeData dark) {
        return MaterialApp(
          title: 'Personal Finance',
          theme: light,
          darkTheme: dark,
          themeMode: themeMode,
          home: const MyHomePage(title: 'Design System'),
        );
      },
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({Key? key, required this.title}) : super(key: key);

  final String title;

  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  PageController pageController = PageController();
  SideMenuController sideMenu = SideMenuController();

  @override
  void initState() {
    sideMenu.addListener((index) {
      pageController.jumpToPage(index);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        centerTitle: true,
      ),
      body: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          SideMenu(
            controller: sideMenu,
            title: Column(
              children: [
                ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxHeight: 150,
                    maxWidth: 150,
                  ),
                  child: const Text("Design System"),
                ),
                const Divider(
                  indent: 8.0,
                  endIndent: 8.0,
                ),
              ],
            ),
            items: [
              SideMenuItem(
                title: 'Icones',
                onTap: (index, _) {
                  sideMenu.changePage(index);
                },
              ),
              SideMenuItem(
                title: 'Tokens',
                onTap: (index, _) {
                  sideMenu.changePage(index);
                },
                tooltipContent: "This is a tooltip for Dashboard item",
              ),
              SideMenuItem(
                title: 'Tipografia',
                onTap: (index, _) {
                  sideMenu.changePage(index);
                },
              ),
              SideMenuExpansionItem(
                title: "Componentes",
                onTap: (index, _, isExpanded) =>
                    {print('$index, expanded $isExpanded')},
                children: [
                  'ListTileTransaction',
                  'PrimaryButton',
                  'SecondaryButton',
                  'TextButton',
                  'LinkButton',
                  'DropdownButton',
                  'BottomSheet',
                  'ListTileTransaction',
                ]
                    .map((e) => SideMenuItem(
                          title: e,
                          onTap: (index, _) {
                            sideMenu.changePage(index);
                          },
                        ))
                    .toList(),
              ),
            ],
          ),
          const VerticalDivider(
            width: 0,
          ),
          Expanded(
            child: PageView(
              controller: pageController,
              children: const [
                IconsScreen(),
                TokensScreen(),
                TypographyScreen(),
                ListTileTransactionStorybook(),
                PrimaryButtonStorybook(),
                SecondaryButtonStorybook(),
                TextButtonStorybook(),
                LinkButtonStorybook(),
                DropdownButtonStorybook(),
                BottomSheetStorybook(),
                ListTileTransactionStorybook(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
