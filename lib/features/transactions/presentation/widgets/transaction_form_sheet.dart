import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/transaction.dart';
import '../providers/transactions_providers.dart';
import '../../../../shared/models/enums.dart';

class TransactionFormSheet extends ConsumerStatefulWidget {
  final TransactionType? initialType;
  final AppTransaction? existing;

  const TransactionFormSheet({super.key, this.initialType, this.existing});

  @override
  ConsumerState<TransactionFormSheet> createState() =>
      _TransactionFormSheetState();
}

class _TransactionFormSheetState extends ConsumerState<TransactionFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late final _descCtrl =
      TextEditingController(text: widget.existing?.description ?? '');
  late final _amountCtrl = TextEditingController(
      text: widget.existing?.amount.toStringAsFixed(2) ?? '');
  late TransactionType _type =
      widget.initialType ?? widget.existing?.type ?? TransactionType.despesa;
  bool _loading = false;

  @override
  void dispose() {
    _descCtrl.dispose();
    _amountCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    try {
      final tx = AppTransaction(
        id: widget.existing?.id ?? '',
        type: _type,
        amount: double.tryParse(_amountCtrl.text) ?? 0,
        description: _descCtrl.text.trim(),
        date: DateTime.now(),
        accountId: 'default',
        isPaid: true,
      );
      final notifier = ref.read(transactionsNotifierProvider.notifier);
      if (widget.existing == null) {
        await notifier.create(tx);
      } else {
        await notifier.save(tx);
      }
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Erro: $e')));
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 24,
        right: 24,
        top: 24,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              widget.existing == null ? 'Nova transação' : 'Editar transação',
              style: Theme.of(context).textTheme.displayMedium,
            ),
            const SizedBox(height: 24),
            DropdownButtonFormField<TransactionType>(
              value: _type,
              items: TransactionType.values
                  .map((t) => DropdownMenuItem(value: t, child: Text(t.label)))
                  .toList(),
              onChanged: (v) => setState(() => _type = v!),
              decoration: const InputDecoration(labelText: 'Tipo'),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _descCtrl,
              decoration:
                  const InputDecoration(labelText: 'Descrição'),
              validator: (v) => v!.isEmpty ? 'Obrigatório' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _amountCtrl,
              decoration: const InputDecoration(labelText: 'Valor'),
              keyboardType: TextInputType.number,
              validator: (v) => v!.isEmpty ? 'Informe o valor' : null,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _loading ? null : _save,
              child: _loading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2))
                  : Text(widget.existing == null ? 'Registrar' : 'Salvar'),
            ),
          ],
        ),
      ),
    );
  }
}
