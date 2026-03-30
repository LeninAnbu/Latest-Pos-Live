
import 'dart:convert';
import 'dart:developer';

import 'package:http/http.dart' as http;
import 'package:posproject/Constant/AppConstant.dart';

class SalestruckNewApi {
  static Future<SalestruckNewModel> getGlobalData(
    ) async {
    try {
      log("kkk::"+json.encode({
          "constr":
              "Server=INSIGNIAC03313;Database=${AppConstant.sapDB};User Id=sa; Password=Insignia@2021#;",
          "query": "EXEC [BZ_GET_TRUCKNO]"
        }));
      final response = await http.post(
        Uri.parse('http://102.69.167.106:1705/api/SellerKit'),
        headers: {
          'content-type': 'application/json',
        },
        body: json.encode({
          "constr":
              "Server=INSIGNIAC03313;Database=${AppConstant.sapDB};User Id=sa; Password=Insignia@2021#;",
          "query": "EXEC [BZ_GET_TRUCKNO]"
        }),
      );
      log("message" + response.statusCode.toString());
      log("message" + response.body.toString());
      if (response.statusCode == 200) {
        return 
        SalestruckNewModel.fromJson(json.decode(response.body), response.statusCode);
      } else {
        return 
         SalestruckNewModel.error("400 Error",response.statusCode);
      }
    } catch (e) {
        log("message" + e.toString());
      return 
      SalestruckNewModel.error(e.toString(),500);
    }
  }
}


class SalestruckNewModel{
  int? stocde ;
  String? exception;
  List<SalesTruckNewList>? itemlist;

SalestruckNewModel({
  required this.exception,
  required this.stocde,
  required this.itemlist,
});
factory SalestruckNewModel.fromJson(Map<String,dynamic> jsons,int stcode){
  if(jsons["data"] != null){
    var list = json.decode(jsons["data"]) as List;
    if(list.isNotEmpty){
List<SalesTruckNewList> dataList1 = list
          .map((data) => SalesTruckNewList.fromJson(data))
          .toList();
          return SalestruckNewModel(
            exception: null,
            stocde: stcode,
            itemlist: dataList1
          );
    }else{
       return SalestruckNewModel(
            exception: null,
            stocde: stcode,
            itemlist: null
          );

    }
     


  }else{
     return SalestruckNewModel(
            exception: null,
            stocde: stcode,
            itemlist: null
          );

  }
}
factory SalestruckNewModel.error(String error,int stcode){
  return SalestruckNewModel(
            exception: "$error",
            stocde: stcode,
            itemlist: null
          );
}
}
class SalesTruckNewList{
  int? CODE;

  String? NAME;
  
  SalesTruckNewList({
    required this.CODE,
    required this.NAME,


  });

factory SalesTruckNewList.fromJson(Map<String,dynamic> jsons){
  return SalesTruckNewList(
    CODE: jsons['CODE']??0,
    NAME: jsons['Name']??'',
  );
}
}