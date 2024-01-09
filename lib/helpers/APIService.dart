import 'dart:convert';

import 'package:dio/dio.dart';

import '../services/BaseURL.dart';

class APIService{


  Future<Response> getData(String strToken,String strUserName,String formName, var parameters) async {


   var params = '[\"' + parameters.join('", "') + '\"]';
  // print(params);
  // print(BaseURL.getItems+'sid='+strToken+'&user_id='+strUserName+'&doctype='+formName+'&fields='+params+'&page_size=1000&order_by=name desc');
    Dio dio = Dio();

    Response response = await dio.post(BaseURL.getItems+'sid='+strToken+'&user_id='+strUserName+'&doctype='+formName+'&fields='+params+'&page_size=1000&order_by=name desc');
    try {
       return response;

    } on DioError catch (e) {
      print(e.response?.data);
      return e.response!;
    }
  }
  Future<Response> getDataItem(String strToken,String strUserName,String formName, String itemName) async {

    // print(params);
    // print(BaseURL.getItems+'sid='+strToken+'&user_id='+strUserName+'&doctype='+formName+'&fields='+params+'&page_size=1000&order_by=name desc');
    Dio dio = Dio();

    Response response = await dio.post(BaseURL.getItemsIds+'sid='+strToken+'&user_id='+strUserName+'&doctype='+formName+'&name='+itemName);
    try {
      return response;

    } on DioError catch (e) {
      print(e.response?.data);
      return e.response!;
    }
  }
  Future<Response> deleteData(String strToken,String strUserName,String formName,String itemName) async {

    var body =  {
      "sid": strToken,
      "user_id": strUserName,
      "data":
      {
        "doctype": formName,
        "name": itemName,
      },

    };
    Dio dio = Dio();
    Response response = await dio.delete(
        BaseURL.deleteItem,
        data:jsonEncode(body),
        options: Options(
          followRedirects: false,
          validateStatus: (status) {
            return status! < 500;
          },
        )
    );
    try {
      return response;

    } on DioError catch (e) {
      print(e.response?.data);
      return e.response!;
    }
  }
}