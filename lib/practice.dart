import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;

import 'dart:convert';


Future<void> getData() async {
  const url = "";
  String data;


  try {
    final response = await http.get(Uri.parse(url),);

    if (response.statusCode == 200 || response.statusCode == 201) {
      final data = jsonDecode(response.body);
      print(data);
    }
    else {
      print("Error:${response.body}");
    }
  }
  catch (e) {
    print("Exception:$e");

  }
}