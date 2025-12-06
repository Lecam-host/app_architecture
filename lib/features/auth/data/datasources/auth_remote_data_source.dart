import '../../../../core/network/api_client.dart';
import '../models/user_model.dart';

/// Remote data source for authentication
abstract class AuthRemoteDataSource {
  Future<UserModel> login(String email, String password);
  Future<UserModel> register(String email, String password, String name);
  Future<void> logout();
}

/// Implementation of AuthRemoteDataSource
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiClient apiClient;

  AuthRemoteDataSourceImpl(this.apiClient);

  @override
  Future<UserModel> login(String email, String password) async {
    final response = await apiClient.post(
      '/auth/login',
      data: {'email': email, 'password': password},
    );

    return UserModel.fromJson(response.data['user']);
  }

  @override
  Future<UserModel> register(String email, String password, String name) async {
    final response = await apiClient.post(
      '/auth/register',
      data: {'email': email, 'password': password, 'name': name},
    );

    return UserModel.fromJson(response.data['user']);
  }

  @override
  Future<void> logout() async {
    await apiClient.post('/auth/logout');
  }
}
