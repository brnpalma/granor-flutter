import '../domain/category.dart';

final defaultCategories = [
  Category(id: 'sal', name: 'Salário', type: 'income', icon: 'work', color: '#6BBF8A'),
  Category(id: 'free', name: 'Freelance', type: 'income', icon: 'laptop', color: '#6BBF8A'),
  Category(id: 'invest', name: 'Investimentos', type: 'income', icon: 'trending_up', color: '#6BBF8A'),
  Category(id: 'food', name: 'Alimentação', type: 'expense', icon: 'restaurant', color: '#E07070'),
  Category(id: 'trans', name: 'Transporte', type: 'expense', icon: 'directions_car', color: '#E07070'),
  Category(id: 'house', name: 'Moradia', type: 'expense', icon: 'home', color: '#E07070'),
  Category(id: 'health', name: 'Saúde', type: 'expense', icon: 'local_hospital', color: '#E07070'),
  Category(id: 'edu', name: 'Educação', type: 'expense', icon: 'school', color: '#E07070'),
  Category(id: 'leisure', name: 'Lazer', type: 'expense', icon: 'sports_esports', color: '#E07070'),
  Category(id: 'shop', name: 'Compras', type: 'expense', icon: 'shopping_bag', color: '#E07070'),
  Category(id: 'other', name: 'Outros', type: 'expense', icon: 'more_horiz', color: '#8A8783'),
];
