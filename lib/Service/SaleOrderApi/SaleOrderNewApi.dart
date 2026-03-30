import 'dart:convert';
import 'dart:developer';

import 'package:http/http.dart' as http;
import 'package:posproject/Constant/AppConstant.dart';

class CheckSONewApi {
  static Future<CheckSoNewModel> getGlobalData(
      String? custcode, double? totAmount) async {
    try {
      log("kkk::"+json.encode({
          "constr":
              "Server=INSIGNIAC03313;Database=${AppConstant.sapDB};User Id=sa; Password=Insignia@2021#;",
          "query": "BZ_CRM_CHeckApproval '$custcode',$totAmount"
        }));
      final response = await http.post(
        Uri.parse('http://102.69.167.106:1705/api/SellerKit'),
        headers: {
          'content-type': 'application/json',
        },
        body: json.encode({
          "constr":
              "Server=INSIGNIAC03313;Database=${AppConstant.sapDB};User Id=sa; Password=Insignia@2021#;",
          "query": "BZ_CRM_CHeckApproval '$custcode',$totAmount"
        }),
      );
      log("message" + response.statusCode.toString());
      log("message" + response.body.toString());
      if (response.statusCode == 200) {
        return CheckSoNewModel.fromJson(json.decode(response.body), response.statusCode);
      } else {
        return CheckSoNewModel.error("400 Error",response.statusCode);
      }
    } catch (e) {
      return CheckSoNewModel.error(e.toString(),500);
    }
  }
}
class CheckSoNewModel{
  int? stocde ;
  String? exception;
  List<CheckSoNewList>? itemlist;

CheckSoNewModel({
  required this.exception,
  required this.stocde,
  required this.itemlist,
});
factory CheckSoNewModel.fromJson(Map<String,dynamic> jsons,int stcode){
  if(jsons["data"] != null){
    var list = json.decode(jsons["data"]) as List;
    if(list.isNotEmpty){
List<CheckSoNewList> dataList1 = list
          .map((data) => CheckSoNewList.fromJson(data))
          .toList();
          return CheckSoNewModel(
            exception: null,
            stocde: stcode,
            itemlist: dataList1
          );
    }else{
       return CheckSoNewModel(
            exception: null,
            stocde: stcode,
            itemlist: null
          );

    }
     


  }else{
     return CheckSoNewModel(
            exception: null,
            stocde: stcode,
            itemlist: null
          );

  }
}
factory CheckSoNewModel.error(String error,int stcode){
  return CheckSoNewModel(
            exception: "$error",
            stocde: stcode,
            itemlist: null
          );
}
}
class CheckSoNewList{
  String? SAPName;
  String? SAPPassword;
  CheckSoNewList({
    required this.SAPName,
    required this.SAPPassword,


  });

factory CheckSoNewList.fromJson(Map<String,dynamic> jsons){
  return CheckSoNewList(
    SAPName: jsons['SAPName']??'',
    SAPPassword: jsons['SAPPassword']??'',
  );
}
}