import 'package:design_system/src/components/ds_secondary_button.dart';
import 'package:design_system/src/theme/ds_button_size.dart';
import 'package:design_system_example/screens/storybook/util_storybook.dart';
import 'package:flutter/material.dart';
import 'package:storybook_ds/storybook_ds.dart';

class SecondaryButtonStorybook extends StatefulWidget {
  const SecondaryButtonStorybook({super.key});

  @override
  State<SecondaryButtonStorybook> createState() =>
      _SecondaryButtonStorybookState();
}

class _SecondaryButtonStorybookState
    extends Storybook<SecondaryButtonStorybook> {
  @override
  List<AttributeDto> attributes = [
    UtilStorybook.factoryAttributeDtoString(
      name: 'text',
      required: true,
      selectedValue: 'Botão Secundário',
    ),
    AttributeDto(
      name: 'isLoading',
      type: 'bool',
      required: false,
      selectedValue: VariableOption(value: false),
      variableOptions: [
        VariableOption(value: true, textInDisplay: 'Sim'),
        VariableOption(value: false, textInDisplay: 'Não'),
      ],
    ),
    AttributeDto(
      name: 'size',
      type: 'DsButtonSize',
      required: false,
      selectedValue: VariableOption(value: DsButtonSize.medium),
      variableOptions: DsButtonSize.values
          .map((e) => VariableOption(
                value: e,
                textInDisplay: e.toString().split('.').last,
              ))
          .toList(),
    ),
    UtilStorybook.factoryAttributeIcons(
      name: 'icon',
      required: false,
      selectedValue: Icons.add,
    ),
    AttributeDto(
      name: 'fullWidth',
      type: 'bool',
      required: false,
      selectedValue: VariableOption(value: false),
      variableOptions: [
        VariableOption(value: true, textInDisplay: 'Sim'),
        VariableOption(value: false, textInDisplay: 'Não'),
      ],
    ),
  ];

  @override
  Widget buildComponentWidget(BuildContext context) {
    return Scaffold(
      body: Center(
        child: DsSecondaryButton(
          text: getWhereAttribut('text'),
          isLoading: getWhereAttribut('isLoading'),
          size: getWhereAttribut('size'),
          icon: getWhereAttribut('icon'),
          fullWidth: getWhereAttribut('fullWidth'),
          onPressed: () {},
        ),
      ),
    );
  }

  @override
  OnBuildExtraAttributesConfigCustom? get extraAttributesConfigCustom => null;

  @override
  String nameObjectInDisplay = 'SecondaryButton';

  @override
  String title = 'Botão Secundário';
}
