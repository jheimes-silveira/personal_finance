import 'package:design_system/src/components/ds_bottom_sheet.dart';
import 'package:design_system_example/screens/storybook/util_storybook.dart';
import 'package:flutter/material.dart';
import 'package:storybook_ds/storybook_ds.dart';

class BottomSheetStorybook extends StatefulWidget {
  const BottomSheetStorybook({super.key});

  @override
  State<BottomSheetStorybook> createState() => _BottomSheetStorybookState();
}

class _BottomSheetStorybookState extends Storybook<BottomSheetStorybook> {
  @override
  List<AttributeDto> attributes = [
    UtilStorybook.factoryAttributeDtoString(
      name: 'title',
      required: true,
      selectedValue: 'Título do Bottom Sheet',
    ),
  ];

  @override
  Widget buildComponentWidget(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            showDsBottomSheet(
              context: context,
              title: getWhereAttribut('title'),
              content: const Padding(
                padding: EdgeInsets.all(16.0),
                child: Text('Conteúdo do Bottom Sheet'),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Cancelar'),
                ),
                ElevatedButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text('Confirmar'),
                ),
              ],
            );
          },
          child: const Text('Abrir Bottom Sheet'),
        ),
      ),
    );
  }

  @override
  OnBuildExtraAttributesConfigCustom? get extraAttributesConfigCustom => null;

  @override
  String nameObjectInDisplay = 'BottomSheet';

  @override
  String title = 'Bottom Sheet';
}
