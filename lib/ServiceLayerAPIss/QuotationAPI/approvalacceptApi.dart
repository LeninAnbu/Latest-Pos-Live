

import 'dart:convert';
import 'dart:developer';

import 'package:http/http.dart' as http;

import 'package:posproject/url/url.dart';

import '../../Constant/AppConstant.dart';
class ApprovalSQnewAPi {
  static Future<PostModel> getGlobalData(String code) async {
    try {
      final response = await http.post(Uri.parse(URL.dynamicUrl),
          headers: {
            'content-type': 'application/json',
          },
          body: json.encode({
            "constr":
                "Server=INSIGNIAC03313;Database=${AppConstant.sapDB};User Id=sa; Password=Insignia@2021#;",
            "query": "BZ_ApproveQuoteinCRMandPOS '$code'"
          }));

      log(response.statusCode.toString());
      if (response.statusCode == 200) {
        return PostModel.fromJson( response.statusCode);
      } else {
        log("series Exception11: Error");
        return PostModel.issues( response.statusCode,response.body.toString(),);
      }
    } catch (e) {
      log("seriesException22: $e");

      return PostModel.issues( 500,e.toString(),);
    }
  }
}
class PostModel{
  String? exception;
  int? stcode;
  PostModel({
    required this.exception,
required this.stcode
  });

factory PostModel.fromJson(int rescode){
  return PostModel(
    exception: null, stcode: rescode);
}  

factory PostModel.issues(int rescode,String exce){
  return PostModel(
    exception: exce, stcode: rescode);
}  
}