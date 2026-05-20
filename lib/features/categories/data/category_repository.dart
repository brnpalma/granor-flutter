import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../features/auth/presentation/providers/auth_providers.dart';
import '../domain/category.dart';

part 'category_repository.g.dart';

@riverpod
CategoryRepository? categoryRepository(Ref ref) {
  final user = ref.watch(authStateProvider).valueOrNull;
  if (user == null) return null;
  return CategoryRepository(userId: user.uid);
}

class CategoryRepository {
  final String userId;
  CategoryRepository({required this.userId});

  CollectionReference<Map<String, dynamic>> get _col =>
      FirebaseFirestore.instance.collection('users/$userId/categories');

  Map<String, dynamic> _normalize(Map<String, dynamic> data, String id) {
    final raw = {...data, 'id': id};
    raw['name'] = (raw['name'] as String?)?.trim().isNotEmpty == true
        ? raw['name']
        : ((raw['title'] as String?) ?? (raw['label'] as String?) ?? '');
    raw['type'] = (raw['type'] as String?) ?? 'expense';
    raw['icon'] = (raw['icon'] as String?) ?? 'category';
    raw['color'] = (raw['color'] as String?) ?? 'AAAAAA';
    return raw;
  }

  Stream<List<Category>> watchAll() => _col.snapshots().map(
        (s) => s.docs
            .map((d) => Category.fromJson(_normalize(d.data(), d.id)))
            .toList(),
      );

  Future<void> create(Category category) =>
      _col.doc(category.id).set(category.toJson()..remove('id'));

  Future<void> update(Category category) =>
      _col.doc(category.id).update(category.toJson()..remove('id'));

  Future<void> delete(String id) => _col.doc(id).delete();
}
