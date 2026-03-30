import 'dart:developer';
import 'dart:io';

import 'package:html/dom.dart';
import 'package:html/parser.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:upgrader/upgrader.dart';
import 'package:http/http.dart' as http;
class CheckVersionConfig {
  Future<String?> getStoreVersion(String myAppBundleId) async {
    String? storeVersion;
    if (Platform.isAndroid) {
      
      PlayStoreSearchAPI playStoreSearchAPI = PlayStoreSearchAPI();
      Document? result2 =
          await playStoreSearchAPI.lookupById(myAppBundleId,country: "IN");
          log("result2::"+result2.toString());
      if (result2 != null) {
  storeVersion = playStoreSearchAPI.version(result2);
        log("storeVersion::"+storeVersion.toString());
      }
    
      //     if (storeVersion == null) {
      //   final url = 'https://play.google.com/store/apps/details?id=com.buson.posinsignia&gl=US';
      //   final response = await http.get(Uri.parse(url));
      //   if (response.statusCode == 200) {
      //     final document = parse(response.body);
      //     final metaTag = document.querySelector('div:contains("1.3.8")');
      //     if (metaTag != null) {
      //       storeVersion = metaTag.nextElementSibling?.text.trim();
      //       log("storeVersionstoreVersion::"+storeVersion.toString());
      //     }
      //   }
      // }

    
    } else if (Platform.isIOS) {
      ITunesSearchAPI iTunesSearchAPI = ITunesSearchAPI();
      Map<dynamic, dynamic>? result =
          await iTunesSearchAPI.lookupByBundleId(myAppBundleId, country: 'IN');
      storeVersion = iTunesSearchAPI.version(result!);
    } else {
      storeVersion = null;
    }
    return storeVersion;
  }

  Future<String?> getPackageDetails() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    String appName = packageInfo.appName;
    String packageName = packageInfo.packageName;
    String versionNum = packageInfo.version;
    String buildNumber = packageInfo.buildNumber;
    log('packageName::${packageName}');
    return versionNum;
  }
}
