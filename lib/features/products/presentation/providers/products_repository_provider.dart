import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:teslo_shop/features/auth/presentation/providers/auth_provider.dart';
import 'package:teslo_shop/features/products/domain/domain.dart';
import 'package:teslo_shop/features/products/infrastructure/datasource/products_datasource_impl.dart';
import 'package:teslo_shop/features/products/infrastructure/repositories/products_reposirtories_impl.dart';


final productsReposiryProvider = Provider<ProductsRepository>((ref) {

  final accesToken = ref.watch(authProvider).user?.token ?? '';

  final productsRepository = ProductsRepositoryImpl(
    ProductsDatasourceImpl(accesToken: accesToken )
  );
  
  return productsRepository;
});