import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';
import '../../data/category_repository.dart';
import '../../domain/category.dart';

part 'categories_providers.g.dart';

@riverpod
Stream<List<Category>> categories(Ref ref) {
  final repo = ref.watch(categoryRepositoryProvider);
  if (repo == null) return Stream.value([]);
  return repo.watchAll();
}

@riverpod
class CategoriesNotifier extends _$CategoriesNotifier {
  @override
  FutureOr<void> build() {}

  Future<void> create(Category category) async {
    final repo = ref.read(categoryRepositoryProvider);
    if (repo == null) return;
    await repo.create(category.copyWith(id: const Uuid().v4()));
  }

  Future<void> save(Category category) async {
    final repo = ref.read(categoryRepositoryProvider);
    if (repo == null) return;
    await repo.update(category);
  }

  Future<void> delete(String id) async {
    final repo = ref.read(categoryRepositoryProvider);
    if (repo == null) return;
    await repo.delete(id);
  }
}
