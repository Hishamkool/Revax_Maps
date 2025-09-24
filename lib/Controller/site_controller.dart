import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart' as http;
import 'package:rexav_maps/Model/getSitesModel.dart';
 

class SiteController {
  Future<GetSites> fetchSites() async {
    final url = Uri.parse("https://admin.thereback.com.au/api/getSites");
    log("url : $url");
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonMap = json.decode(response.body);
      log("reponse : ${response.body}");
      return GetSites.fromJson(jsonMap);
    } else {
      throw Exception('Failed to load sites: ${response.statusCode}');
    }
  }
}
