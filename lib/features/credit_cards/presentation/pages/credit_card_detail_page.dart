import 'package:flutter/material.dart';

class CreditCardDetailPage extends StatelessWidget {
  final String id;
  const CreditCardDetailPage({super.key, required this.id});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detalhes do Cartão')),
      body: Center(child: Text('Cartão: $id')),
    );
  }
}
