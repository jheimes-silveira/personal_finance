import 'package:design_system/design_system.dart';
import 'package:design_system_example/screens/storybook/util_storybook.dart';
import 'package:flutter/material.dart';
import 'package:storybook_ds/storybook_ds.dart';

class PrimaryButtonStorybook extends StatefulWidget {
  const PrimaryButtonStorybook({super.key});

  @override
  State<PrimaryButtonStorybook> createState() => _PrimaryButtonStorybookState();
}

class _PrimaryButtonStorybookState extends Storybook<PrimaryButtonStorybook> {
  @override
  List<AttributeDto> attributes = [
    UtilStorybook.factoryAttributeDtoString(
      name: 'text',
      required: true,
      selectedValue: 'Botão Primário',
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
    AttributeDto.function(
      name: 'onPressed',
      function: () {},
      required: false,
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
      canBeNull: true,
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
        child: DsPrimaryButton(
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
  String nameObjectInDisplay = 'DsPrimaryButton';

  @override
  String title = 'Botão Primário';
}
