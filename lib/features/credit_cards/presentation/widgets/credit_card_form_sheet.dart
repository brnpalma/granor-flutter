import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/credit_card.dart';
import '../providers/credit_cards_providers.dart';

class CreditCardFormSheet extends ConsumerStatefulWidget {
  final AppCreditCard? existing;
  const CreditCardFormSheet({super.key, this.existing});

  @override
  ConsumerState<CreditCardFormSheet> createState() =>
      _CreditCardFormSheetState();
}

class _CreditCardFormSheetState extends ConsumerState<CreditCardFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late final _nameCtrl =
      TextEditingController(text: widget.existing?.name ?? '');
  late final _limitCtrl = TextEditingController(
      text: widget.existing?.limit.toStringAsFixed(2) ?? '');
  int _closingDay = 10;
  int _dueDay = 20;
  bool _loading = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _limitCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    try {
      final card = AppCreditCard(
        id: widget.existing?.id ?? '',
        name: _nameCtrl.text.trim(),
        limit: double.tryParse(_limitCtrl.text) ?? 0,
        closingDay: _closingDay,
        dueDay: _dueDay,
        defaultAccountId: 'default',
      );
      final notifier = ref.read(creditCardsNotifierProvider.notifier);
      if (widget.existing == null) {
        await notifier.create(card);
      } else {
        await notifier.save(card);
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
              widget.existing == null ? 'Novo cartão' : 'Editar cartão',
              style: Theme.of(context).textTheme.displayMedium,
            ),
            const SizedBox(height: 24),
            TextFormField(
              controller: _nameCtrl,
              decoration: const InputDecoration(labelText: 'Nome do cartão'),
              validator: (v) => v!.isEmpty ? 'Obrigatório' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _limitCtrl,
              decoration: const InputDecoration(labelText: 'Limite'),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _loading ? null : _save,
              child: Text(widget.existing == null ? 'Criar' : 'Salvar'),
            ),
          ],
        ),
      ),
    );
  }
}
