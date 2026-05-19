import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/account.dart';
import '../providers/accounts_providers.dart';
import '../../../../shared/models/enums.dart';

class AccountFormSheet extends ConsumerStatefulWidget {
  final Account? existing;
  const AccountFormSheet({super.key, this.existing});

  @override
  ConsumerState<AccountFormSheet> createState() => _AccountFormSheetState();
}

class _AccountFormSheetState extends ConsumerState<AccountFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late final _nameCtrl =
      TextEditingController(text: widget.existing?.name ?? '');
  late final _balanceCtrl = TextEditingController(
      text: widget.existing?.initialBalance.toStringAsFixed(2) ?? '0.00');
  AccountType _type = AccountType.contaCorrente;
  bool _loading = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _balanceCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    try {
      final account = Account(
        id: widget.existing?.id ?? '',
        name: _nameCtrl.text.trim(),
        type: _type,
        initialBalance: double.tryParse(_balanceCtrl.text) ?? 0,
      );
      final notifier = ref.read(accountsNotifierProvider.notifier);
      if (widget.existing == null) {
        await notifier.create(account);
      } else {
        await notifier.save(account);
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
              widget.existing == null ? 'Nova conta' : 'Editar conta',
              style: Theme.of(context).textTheme.displayMedium,
            ),
            const SizedBox(height: 24),
            TextFormField(
              controller: _nameCtrl,
              decoration: const InputDecoration(labelText: 'Nome'),
              validator: (v) => v!.isEmpty ? 'Obrigatório' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _balanceCtrl,
              decoration:
                  const InputDecoration(labelText: 'Saldo inicial'),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<AccountType>(
              value: _type,
              items: AccountType.values
                  .map((t) => DropdownMenuItem(value: t, child: Text(t.label)))
                  .toList(),
              onChanged: (v) => setState(() => _type = v!),
              decoration: const InputDecoration(labelText: 'Tipo'),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _loading ? null : _save,
              child: _loading
                  ? const SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(strokeWidth: 2))
                  : Text(widget.existing == null ? 'Criar' : 'Salvar'),
            ),
          ],
        ),
      ),
    );
  }
}
