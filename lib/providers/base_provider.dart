// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class BaseProvider extends ChangeNotifier {
  String baseUrl = "http://192.168.137.95"; /////////////////////// change of IP into ESP32

  Future<void> setColor(Color c) async =>
    await http.get(Uri.parse("$baseUrl/color?r=${c.red}&g=${c.green}&b=${c.blue}"));

  Future<void> setSchedule(int a,int b,int c) async =>
    await http.get(Uri.parse("$baseUrl/schedule?morning=$a&midday=$b&evening=$c"));

  Future<void> runEffect(String t) async =>
    await http.get(Uri.parse("$baseUrl/effect?type=$t"));

  Future<void> setGradient(List<Color> col) async {
    final mp = <String,String>{};
    for(int i=0;i<col.length;i++){
      mp["r$i"]='${col[i].red}';
      mp["g$i"]='${col[i].green}';
      mp["b$i"]='${col[i].blue}';
    }
    await http.get(Uri.parse("$baseUrl/gradient").replace(queryParameters: mp));
  }

  Future<Map<String,dynamic>> getStatus() async {
    final res = await http.get(Uri.parse("$baseUrl/status"));
    return json.decode(res.body);
  }
}