import 'package:design_system_example/screens/storybook/util_storybook.dart';
import 'package:flutter/material.dart';
import 'package:storybook_ds/storybook_ds.dart';
import 'package:design_system/design_system.dart';

class LinkButtonStorybook extends StatefulWidget {
  const LinkButtonStorybook({super.key});

  @override
  State<LinkButtonStorybook> createState() => _LinkButtonStorybookState();
}

class _LinkButtonStorybookState extends Storybook<LinkButtonStorybook> {
  @override
  List<AttributeDto> attributes = [
    UtilStorybook.factoryAttributeDtoString(
      name: 'text',
      required: true,
      selectedValue: 'Link',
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
        child: DsLinkButton(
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
  String nameObjectInDisplay = 'LinkButton';

  @override
  String title = 'Botão Link';
}
