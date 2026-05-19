import 'package:flutter/material.dart';
import '../../domain/account.dart';
import '../../../../core/utils/currency_formatter.dart';

class AccountCard extends StatelessWidget {
  final Account account;
  final double balance;
  final VoidCallback? onTap;

  const AccountCard({
    super.key,
    required this.account,
    required this.balance,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: ListTile(
        onTap: onTap,
        leading: const Icon(Icons.account_balance_wallet_outlined),
        title: Text(account.name,
            style: theme.textTheme.bodyLarge
                ?.copyWith(fontWeight: FontWeight.w600)),
        subtitle: Text(account.type.label,
            style: theme.textTheme.bodyMedium
                ?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
        trailing: Text(
          formatBRL(balance),
          style: theme.textTheme.bodyLarge?.copyWith(
            fontWeight: FontWeight.w600,
            color: theme.colorScheme.primary,
          ),
        ),
      ),
    );
  }
}
