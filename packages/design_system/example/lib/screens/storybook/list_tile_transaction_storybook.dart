import 'package:design_system/src/components/ds_list_tile_transaction.dart';
import 'package:design_system_example/screens/storybook/util_storybook.dart';
import 'package:flutter/material.dart';
import 'package:storybook_ds/storybook_ds.dart';

class ListTileTransactionStorybook extends StatefulWidget {
  const ListTileTransactionStorybook({super.key});

  @override
  State<ListTileTransactionStorybook> createState() =>
      _ListTileTransactionStorybookState();
}

class _ListTileTransactionStorybookState
    extends Storybook<ListTileTransactionStorybook> {
  @override
  List<AttributeDto> attributes = [
    UtilStorybook.factoryAttributeDtoString(
      name: 'title',
      required: true,
      selectedValue: 'Sit rebum sit',
    ),
    UtilStorybook.factoryAttributeDtoString(
      name: 'subtitle',
      required: true,
      selectedValue: 'Diam aliquyam elitr elitr sit',
    ),
    AttributeDto.rangeDoubleInterval(
      begin: 0.5,
      end: 1000,
      selectedValue: 110.55,
      required: true,
      name: 'amount',
    ),
    UtilStorybook.factoryAttributeIcons(
      name: 'icon',
      required: true,
      selectedValue: Icons.add,
    ),
    AttributeDto(
      name: 'isIncome',
      type: 'bool',
      required: false,
      selectedValue: VariableOption(value: true),
      variableOptions: [
        VariableOption(value: true, textInDisplay: 'Receita'),
        VariableOption(value: false, textInDisplay: 'Despesa'),
      ],
    ),
  ];

  @override
  Widget buildComponentWidget(BuildContext context) {
    return Scaffold(
      body: Center(
        child: DsListTileTransaction(
          title: getWhereAttribut('title'),
          subtitle: getWhereAttribut('subtitle'),
          amount: getWhereAttribut('amount'),
          date: DateTime.now(),
          icon: getWhereAttribut('icon'),
          isIncome: getWhereAttribut('isIncome'),
        ),
      ),
    );
  }

  @override
  OnBuildExtraAttributesConfigCustom? get extraAttributesConfigCustom => null;

  @override
  String nameObjectInDisplay = 'ListTileTransaction';

  @override
  String title = 'Lista de Transações';
}
