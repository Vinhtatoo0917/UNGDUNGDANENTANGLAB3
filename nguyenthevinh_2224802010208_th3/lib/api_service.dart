import 'package:dio/dio.dart';

class Apilogin {
  final Dio dio = Dio();

  final String baseUrl = 'https://69e4ff74cfa9394db8da9af5.mockapi.io/TH3_NguyenTheVinh_2224802010208/login/users';

  Future<bool> login(String email, String password) async {
    try {
      final Response = await dio.get(baseUrl);

      List data = Response.data;

      for(var user in data) {
        if(user['email'] == email && user['password'] == password) {
          return true;
        }
      }
      return false;
    } catch (e) {
      print('Error occurred while logging in: $e');
      return false;
    }
  }
}

class Apicreateuser {
  final Dio dio = Dio();

  final String baseUrl = 'https://69e4ff74cfa9394db8da9af5.mockapi.io/TH3_NguyenTheVinh_2224802010208/login/users';

  Future<bool> createUser(String username, String email, String password) async {
    try {
      final Response = await dio.post(baseUrl, data: {
        'username': username,
        'email': email,
        'password': password,
      });

      if(Response.statusCode == 201) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      print('Error occurred while creating user: $e');
      return false;
    }
  }
}

class Apiforgotpassword {
  final Dio dio = Dio();

  final String baseUrl = 'https://69e4ff74cfa9394db8da9af5.mockapi.io/TH3_NguyenTheVinh_2224802010208/login/users';

  Future<bool> forgotPassword(String email) async {
    try {
      final Response = await dio.get(baseUrl);

      List data = Response.data;

      for(var user in data) {
        if(user['email'] == email) {
          user['password'] = 'newpassword123';
          await dio.put('$baseUrl/${user['id']}', data: user);
          return true;
        }
      }
      return false;
    } catch (e) {
      print('Error occurred while resetting password: $e');
      return false;
    }
  }
}