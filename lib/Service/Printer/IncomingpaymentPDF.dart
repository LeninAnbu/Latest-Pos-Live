// ignore_for_file: file_names, prefer_single_quotes, avoid_print, prefer_interpolation_to_compose_strings

import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:http/http.dart' as http;
import 'package:pdfx/pdfx.dart';
import 'package:posproject/Constant/ConstantRoutes.dart';
import 'package:intl/intl.dart';
import 'package:posproject/Service/Printer/pdfxviewer.dart';

import '../../url/url.dart';
import 'ShowPrintPdf.dart';

class Incomingpaymentpdf {
  static String? docEntry;
  static String? slpCode;
  static String? path;

  static Future<int> getGlobalData(BuildContext context) async {
    try {
      log(
        "Quatation:xx$slpCode:" + URL.reportUrl + 'IncomingPayment?DocEntry=$docEntry',
      );
      final response = await http.get(
        Uri.parse(
          URL.reportUrl + 'IncomingPayment?DocEntry=$docEntry', //866   $docEntry
        ),
        headers: {
          'content-type': 'application/octet-stream',
        },
      );
      log('Inv response.statusCode::${response.statusCode}');
      if (response.statusCode == 200) {
        final bytes = response.bodyBytes;
        String timestamp = DateFormat('yyyyMMdd_HHmmss').format(DateTime.now());

        final tempDir = await Directory('/storage/emulated/0/Download');

        final file =
            await File('${tempDir.path}/Quatation-$timestamp.pdf').create();
        path = '${tempDir.path}/Quatation-$timestamp.pdf';

        file.writeAsBytesSync(bytes);
         final doc =await PdfDocument.openFile(file.path);
ShowPdfs.document = doc;
        ShowPdfs.docNO = timestamp;
        ShowPdfs.title = 'Quatation';
        //  Navigator.pop(context);
        await Get.toNamed<dynamic>(ConstantRoutes.showPdf);

        return 200;
      } else {
        return 400;
      }
    } catch (e) {
      print('Quatation:$e');

      return 500;
    }
  }
}
