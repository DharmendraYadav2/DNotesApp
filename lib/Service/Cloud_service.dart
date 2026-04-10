import 'dart:convert';

import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;

class cloudservice {
  cloudservice._();
  static final getinstance = cloudservice._();
  static const baseurl = "http://192.168.0.102:3001/note/";

  Future<bool> add(Map<String, dynamic> data) async {
    var url = Uri.parse(baseurl + "add_note");
    try {
      var res = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(data),
      );
      if (res.statusCode == 200) {
        var data = jsonDecode(res.body);
        print("result $data");
        return true;
      } else {
        print("Failed: ${res.statusCode}");
        return false;
      }
    } catch (e) {
      debugPrint(e.toString());
      return false;
    }
  }

  Future<bool> update(int id, Map<String, dynamic> data) async {
    var url = Uri.parse(baseurl + "update_note/$id");
    try {
      var res = await http.put(url, body: jsonEncode(data));
      if (res.statusCode == 200) {
        return true;
      } else if (res.statusCode == 404) {
        return false;
      } else {
        return false;
      }
    } catch (e) {
      debugPrint(e.toString());
      return false;
    }
  }

  Future<bool> delete(id) async {
    var url = Uri.parse(baseurl + "delete_note/$id");
    try {
      var res = await http.delete(url);
      if (res.statusCode == 200) {
        print("delete");
        return true;
      } else {
        return false;
      }
    } catch (e) {
      debugPrint(e.toString());
      return false;
    }
  }

  Future<List<Map<String, dynamic>>> getnote() async {
    var url = Uri.parse(baseurl + "get_note");
    var res = await http.get(url);
    var data = jsonDecode(res.body);
    return data.map((e) => Map<String, dynamic>.from(e)).toList();
  }
}
