import 'dart:developer';

import 'package:dio/dio.dart';

import '../model/productmodel.dart';

class ProductServices {
  final Dio dio;
  ProductServices(this.dio);
  Future<List<Productmodel>> getProduct() async {
    try {
      Response response = await dio.get("https://dummyjson.com/products");
      List data = response.data['products'];

      List<Productmodel> clothesList = data
          .map((item) => Productmodel.fromjson(item))
          .toList();
      log(clothesList.toString());
      return clothesList;
    } on DioException catch (e) {
      final String errormassage =
          e.response?.data['error']['message'] ??
          "opps there was an error,try later";
      throw Exception(errormassage);
    } catch (e) {
      throw Exception("opps There was an error,try later");
    }
  }
}
