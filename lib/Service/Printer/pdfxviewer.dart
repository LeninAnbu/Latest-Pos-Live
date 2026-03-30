// ignore_for_file: file_names, prefer_const_constructors
import 'dart:developer';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:intl/intl.dart';
import 'package:pdfx/pdfx.dart';

class ShowPdf extends StatefulWidget {
  const ShowPdf({super.key});

  @override
  ShowPdfs createState() => ShowPdfs();
}

class ShowPdfs extends State<ShowPdf> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  static PdfDocument? document;
  static String? docNO;
  static String? title;
  PdfControllerPinch? _pdfController;

  List<XFile> files = <XFile>[];
  List<String> paths = [];

  static bool notstream = true;

  @override
  void initState() {
    super.initState();
    if (document != null) {
      _pdfController = PdfControllerPinch(
        document: Future.value(document), // ✅ FIXED HERE
      );
    }
  }

  @override
  void dispose() {
    _pdfController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return PopScope(
       canPop: false,
            onPopInvoked: (bool didpop) {
              if (didpop) return;
              Navigator.pop(context);
            },
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: AppBar(
          title: Text('PDF Viewer'),
          backgroundColor: theme.primaryColor,
          leading: IconButton(
            icon: Icon(Icons.file_upload_outlined),
            onPressed: () async {
              if (notstream) {
                DateFormat('yyyyMMdd_HHmmss').format(DateTime.now());
      
                files = [];
                // final dir = await getTemporaryDirectory();
                  final tempDir =
                        await Directory('/storage/emulated/0/Download');
                files.add(
                  XFile('${tempDir!.path}/$title-$docNO.pdf', name: title),
                );
                log('direc: ${tempDir.path}/$title-$docNO.pdf');
                paths.add('${tempDir.path}/$title-$docNO.pdf');
      
                final filepath = File(files[0].path);
                if (await filepath.exists()) {
                  await Share.shareXFiles(files);
                  paths.clear();
                } else {
                  log('File not found: $filepath');
                }
              } else {
                log('$title:::::::::$title');
                await Share.shareXFiles(files);
              }
            },
          ),
        ),
        key: _scaffoldKey,
        body: _pdfController == null
            ? Center(child: CircularProgressIndicator())
            : SafeArea(
                child: PdfViewPinch(
                  controller: _pdfController!,
                ),
              ),
      ),
    );
  }
}
