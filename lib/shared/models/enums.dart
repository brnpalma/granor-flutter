enum AccountType {
  contaCorrente('Conta Corrente'),
  poupanca('Poupança'),
  carteira('Carteira'),
  investimentos('Investimentos'),
  outro('Outro');

  final String label;
  const AccountType(this.label);
}

enum TransactionType {
  receita('Receita'),
  despesa('Despesa'),
  transferencia('Transferência'),
  estornoCartao('Estorno Cartão');

  final String label;
  const TransactionType(this.label);
}

enum RecurrencePeriod {
  diaria('Diária'),
  semanal('Semanal'),
  mensal('Mensal'),
  anual('Anual');

  final String label;
  const RecurrencePeriod(this.label);
}

enum RecurrenceScope { onlyThis, thisAndFuture, all }
