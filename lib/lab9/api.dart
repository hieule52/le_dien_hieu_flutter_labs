import 'package:dio/dio.dart';

class API {
  Future<List<dynamic>> getAllProduct() async {
    var dio = Dio();

    try {
      var response = await dio.request(
        'https://fakestoreapi.com/products',
        options: Options(method: 'GET'),
      );

      if (response.statusCode == 200) {
        print(response.data);
        return response.data;
      } else {
        print("Lỗi response code: ${response.statusCode}");
        return [];
      }
    } catch (e) {
      print("Lỗi API: $e");
      return [];
    }
  }
}

var test_api = API(); // bạn yêu cầu => giữ nguyên
