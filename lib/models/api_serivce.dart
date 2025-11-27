import 'package:dio/dio.dart';
import 'car_model.dart';

class ApiService {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://6912665e52a60f10c8218ab7.mockapi.io/api/v1',
      connectTimeout: Duration(seconds: 30),
    ),
  );

  Future<List<Car>> getCars() async {
    final response = await _dio.get('/cars');

    List data = response.data;
    return data.map((car) => Car.fromJson(car)).toList();
  }
}
