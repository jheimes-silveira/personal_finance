import 'package:design_system/src/components/ds_dropdown_button.dart';
import 'package:design_system_example/screens/storybook/util_storybook.dart';
import 'package:flutter/material.dart';
import 'package:storybook_ds/storybook_ds.dart';

class DropdownButtonStorybook extends StatefulWidget {
  const DropdownButtonStorybook({super.key});

  @override
  State<DropdownButtonStorybook> createState() =>
      _DropdownButtonStorybookState();
}

class _DropdownButtonStorybookState extends Storybook<DropdownButtonStorybook> {
  @override
  List<AttributeDto> attributes = [
    UtilStorybook.factoryAttributeDtoString(
      name: 'label',
      required: true,
      selectedValue: 'Selecione uma opção',
    ),
    UtilStorybook.factoryAttributeIcons(
      name: 'icon',
      required: false,
      selectedValue: Icons.arrow_drop_down,
    ),
  ];

  @override
  Widget buildComponentWidget(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: DsDropdownButton<String>(
            label: getWhereAttribut('label'),
            icon: getWhereAttribut('icon'),
            value: 'opcao1',
            items: const [
              DropdownMenuItem(
                value: 'opcao1',
                child: Text('Opção 1'),
              ),
              DropdownMenuItem(
                value: 'opcao2',
                child: Text('Opção 2'),
              ),
              DropdownMenuItem(
                value: 'opcao3',
                child: Text('Opção 3'),
              ),
            ],
            onChanged: (value) {},
          ),
        ),
      ),
    );
  }

  @override
  OnBuildExtraAttributesConfigCustom? get extraAttributesConfigCustom => null;

  @override
  String nameObjectInDisplay = 'DropdownButton';

  @override
  String title = 'Botão Dropdown';
}
