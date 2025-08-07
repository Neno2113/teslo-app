


import 'package:teslo_shop/features/auth/domain/domain.dart';
import 'package:teslo_shop/features/auth/infrastructure/datasources/auth_datasource_impl.dart';

class AuthRepositoryImplementation extends AuthRepository {

  final AuthDatasource datasource;

  AuthRepositoryImplementation({
    AuthDatasource? datasource
  }): datasource = datasource ?? AuthDataSourceImplementation();

  @override
  Future<User> checkAuthStatus(String token) {
    return datasource.checkAuthStatus(token);
  }

  @override
  Future<User> login(String email, String password) {
    return datasource.login(email, password);
  }

  @override
  Future<User> register(String fullName, String email, String password) {
    return datasource.register(fullName, email, password);
  }

}