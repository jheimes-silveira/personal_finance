import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:design_system/design_system.dart';
import 'package:personal_finance/core/widgets/currency_text_field.dart';
import 'package:personal_finance/modules/category/domain/entities/category_entity.dart';
import 'package:shared/shared.dart';

import '../../../domain/entities/transaction_entity.dart';
import 'bloc/add_transaction/add_transaction_bloc.dart';
import 'bloc/add_transaction/add_transaction_event.dart';
import 'bloc/add_transaction/add_transaction_state.dart';

class AddTransactionPage extends StatefulWidget {
  const AddTransactionPage({super.key});

  @override
  State<AddTransactionPage> createState() => _AddTransactionPageState();
}

class _AddTransactionPageState extends State<AddTransactionPage> {
  final _descriptionController = TextEditingController();
  final _valueController = TextEditingController();
  late final AddTransactionBloc _bloc;

  @override
  void initState() {
    super.initState();
    _bloc = Modular.get<AddTransactionBloc>();
    _bloc.add(GetCategoryEvent());
  }

  @override
  void dispose() {
    _descriptionController.dispose();
    _valueController.dispose();
    _bloc.close();
    super.dispose();
  }

  void _saveTransaction() {
    final description = _descriptionController.text;
    final value = UtilFormatters.parseCurrency(_valueController.text);

    if (description.isEmpty || value <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Preencha a descrição e um valor válido!')),
      );
      return;
    }

    _bloc.add(
      const SaveTransactionEvent(type: TransactionType.income),
    );

    Modular.to.pop();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _bloc,
      child: BlocListener<AddTransactionBloc, AddTransactionState>(
        listener: (context, state) {
          if (state.error != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error!)),
            );
          }
        },
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Nova Receita'),
            actions: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: ElevatedButton(
                  onPressed: _saveTransaction,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: const Text('Salvar'),
                ),
              ),
            ],
          ),
          body: BlocBuilder<AddTransactionBloc, AddTransactionState>(
            builder: (context, state) {
              return Stack(
                children: [
                  SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextField(
                          controller: _descriptionController,
                          decoration: const InputDecoration(
                            labelText: 'Descrição',
                            prefixIcon: Icon(Icons.notes),
                          ),
                          onChanged: (value) {
                            _bloc.add(
                              UpdateDescriptionEvent(value),
                            );
                          },
                        ),
                        const SizedBox(height: 16),
                        CurrencyTextField(
                          controller: _valueController,
                          onChanged: (value) {
                            _bloc.add(
                              UpdateAmountEvent(value),
                            );
                          },
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            const Icon(Icons.calendar_today),
                            const SizedBox(width: 8),
                            const Text('Data vencimento'),
                            const Spacer(),
                            TextButton(
                              onPressed: () async {
                                final picked = await showDatePicker(
                                  context: context,
                                  initialDate: state.date,
                                  firstDate: DateTime(2000),
                                  lastDate: DateTime(2100),
                                );
                                if (picked != null) {
                                  _bloc.add(UpdateDateEvent(picked));
                                }
                              },
                              child: Text(UtilDate.formatDate(state.date)),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        DsDropdownButton<CategoryEntity>(
                          icon: Icons.category,
                          label: 'Categoria',
                          value: state.category,
                          actions: [
                            CircleAvatar(
                              backgroundColor:
                                  Theme.of(context).primaryColor.withAlpha(60),
                              child: IconButton(
                                onPressed: () {
                                  showDsBottomSheet(
                                    context: context,
                                    title: 'Nova categoria',
                                    content: Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 16),
                                      child: const TextField(),
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () => Navigator.pop(context),
                                        child: const Text('Fechar'),
                                      ),
                                      const SizedBox(width: 8),
                                      ElevatedButton(
                                        onPressed: () => Navigator.pop(context),
                                        child: const Text('Salvar'),
                                      ),
                                    ],
                                  );
                                },
                                icon: Icon(
                                  Icons.add,
                                  color: Theme.of(context).primaryColor,
                                ),
                              ),
                            ),
                          ],
                          items: state.categories
                              .map((category) => DropdownMenuItem(
                                    value: category,
                                    child: Text(category.name),
                                  ))
                              .toList(),
                          onChanged: (CategoryEntity? value) {
                            _bloc.add(UpdateCategorySelectedEvent(value!));
                          },
                        ),
                      ],
                    ),
                  ),
                  if (state.isLoading)
                    const Center(
                      child: CircularProgressIndicator(),
                    ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
