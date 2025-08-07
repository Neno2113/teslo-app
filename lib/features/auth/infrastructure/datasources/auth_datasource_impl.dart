



import 'package:dio/dio.dart';
import 'package:teslo_shop/config/constants/environment.dart';
import 'package:teslo_shop/features/auth/domain/domain.dart';
import 'package:teslo_shop/features/auth/infrastructure/infrastructure.dart';

class AuthDataSourceImplementation extends AuthDatasource{

  final dio = Dio(
    BaseOptions(
      baseUrl: Environment.apiUrl,
    )
  );


  @override
  Future<User> checkAuthStatus(String token) async {
   try {
      final respnse = await dio.get('/auth/check-status',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token'
          }
        )
      );

      final user =UserMapper.userJsonToEntity(respnse.data);
      return user;

   } on DioError catch (e) {
        if(e.response?.statusCode == 401) {
          throw CustomError('Token invalido');
        }
        if( e.type == DioErrorType.connectionTimeout ){
          throw CustomError('Revisar conexion a internet');
        } 
        throw Exception();
    } catch (e) {
      throw Exception();
    }
  }

  @override
  Future<User> login(String email, String password) async {
    try {
        final response = await dio.post('/auth/login',  data: { 
          'email': email,
          'password': password
        });

        final user = UserMapper.userJsonToEntity(response.data);
        return user;  
    } on DioError catch (e) {
        if(e.response?.statusCode == 401) {
          throw CustomError(e.response?.data['message'] ?? 'Credenciales incorrectas');
        }
        if( e.type == DioErrorType.connectionTimeout ){
          throw CustomError('Revisar conexion a internet');
        } 
        throw Exception();
    } catch (e) {
      throw Exception();
    }
  }

  @override
  Future<User> register(String fullName, String email, String password) async {
    try {

      final resp = await dio.post('/auth/register', data: {
        'email': email,
        'password': password,
        'fullName': fullName,
      });

      final user = UserMapper.userJsonToEntity( resp.data);
      return user;
      
    } on DioError catch( e ){
      if( e.response?.statusCode == 401 ) {
        throw CustomError(e.response?.data['message'] ?? 'Crecenciales incorrectas');
      }
      if( e.type == DioErrorType.connectionTimeout ){
        throw CustomError('Revisar conexion a internet');
      } 
      throw Exception();
    } catch (e) {
      throw Exception();
    }
  }

}