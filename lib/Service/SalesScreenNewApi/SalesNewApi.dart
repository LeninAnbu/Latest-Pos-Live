
import 'dart:convert';
import 'dart:developer';

import 'package:http/http.dart' as http;
import 'package:posproject/Constant/AppConstant.dart';

class SalesDriversNewApi {
  static Future<SalesDriversNewModel> getGlobalData(
      ) async {
    try {
      log("kkk::"+json.encode({
          "constr":
              "Server=INSIGNIAC03313;Database=${AppConstant.sapDB};User Id=sa; Password=Insignia@2021#;",
          "query": "EXEC [BZ_GET_DRIVERS] '${AppConstant.branch}'"
        }));
      final response = await http.post(
        Uri.parse('http://102.69.167.106:1705/api/SellerKit'),
        headers: {
          'content-type': 'application/json',
        },
        body: json.encode({
          "constr":
              "Server=INSIGNIAC03313;Database=${AppConstant.sapDB};User Id=sa; Password=Insignia@2021#;",
          "query": "EXEC [BZ_GET_DRIVERS] '${AppConstant.branch}'"
        }),
      );
      log("message" + response.statusCode.toString());
      log("message" + response.body.toString());
      if (response.statusCode == 200) {
        return 
        SalesDriversNewModel.fromJson(json.decode(response.body), response.statusCode);
      } else {
        return 
         SalesDriversNewModel.error("400 Error",response.statusCode);
      }
    } catch (e) {
      return 
      SalesDriversNewModel.error(e.toString(),500);
    }
  }
}


class SalesDriversNewModel{
  int? stocde ;
  String? exception;
  List<SalesDriversNewList>? itemlist;

SalesDriversNewModel({
  required this.exception,
  required this.stocde,
  required this.itemlist,
});
factory SalesDriversNewModel.fromJson(Map<String,dynamic> jsons,int stcode){
  if(jsons["data"] != null){
    var list = json.decode(jsons["data"]) as List;
    if(list.isNotEmpty){
List<SalesDriversNewList> dataList1 = list
          .map((data) => SalesDriversNewList.fromJson(data))
          .toList();
          return SalesDriversNewModel(
            exception: null,
            stocde: stcode,
            itemlist: dataList1
          );
    }else{
       return SalesDriversNewModel(
            exception: null,
            stocde: stcode,
            itemlist: null
          );

    }
     


  }else{
     return SalesDriversNewModel(
            exception: null,
            stocde: stcode,
            itemlist: null
          );

  }
}
factory SalesDriversNewModel.error(String error,int stcode){
  return SalesDriversNewModel(
            exception: "$error",
            stocde: stcode,
            itemlist: null
          );
}
}
class SalesDriversNewList{
  String? CODE;

  String? NAME;
  
  String? U_Warehouse;
  SalesDriversNewList({
    required this.CODE,
    required this.NAME,

    required this.U_Warehouse,

  });

factory SalesDriversNewList.fromJson(Map<String,dynamic> jsons){
  return SalesDriversNewList(
    CODE: jsons['CODE']??'',
    NAME: jsons['NAME']??'',
    U_Warehouse: jsons['U_Warehouse']??'',
  );
}
}