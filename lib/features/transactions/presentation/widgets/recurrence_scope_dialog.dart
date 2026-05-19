import 'package:flutter/material.dart';
import '../../../../shared/models/enums.dart';

class RecurrenceScopeDialog extends StatelessWidget {
  const RecurrenceScopeDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Alterar recorrência'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            title: const Text('Apenas este'),
            onTap: () =>
                Navigator.pop(context, RecurrenceScope.onlyThis),
          ),
          ListTile(
            title: const Text('Este e futuros'),
            onTap: () =>
                Navigator.pop(context, RecurrenceScope.thisAndFuture),
          ),
          ListTile(
            title: const Text('Todos'),
            onTap: () => Navigator.pop(context, RecurrenceScope.all),
          ),
        ],
      ),
    );
  }
}
