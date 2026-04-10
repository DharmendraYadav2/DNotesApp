import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:intl/intl.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class Dhelp {
  Dhelp._();
  static final getInstance = Dhelp._();
  static final String tab_nm = "notdata";
  static final String sr_no = "id";
  static final String title = "title";
  static final String des = "description";
  static final String tim_dat = "col_time";
  static final String isSynced = "isSynced";

  Database? mydb;
  Future<Database> getdb() async {
    if (mydb != null) {
      return mydb!;
    } else {
      mydb = await opendb();
      return mydb!;
    }
  }

  Future<Database> opendb() async {
    Directory dirpath = await getApplicationDocumentsDirectory();
    String dbpath = join(dirpath.path, "Notes_project.db");
    return await openDatabase(
      dbpath,
      onCreate: (db, version) {
        db.execute(
          "create table $tab_nm($sr_no integer  primary key autoincrement,$title text,$des text,$tim_dat  text,$isSynced INTEGER DEFAULT 0)",
        );
      },
      onUpgrade: (db, oldVersion, newVersion) async {},
      version: 1,
    );
  }

  Future<bool> add_data({
    required String adtitle,
    required String addescription,
    int isynced = 0,
  }) async {
    var db = await getdb();
    String formattedTime = DateFormat(
      'MMM d yyyy, hh:mm a',
    ).format(DateTime.now());

    int rowaffetcted = await db.insert(tab_nm, {
      title: adtitle,
      des: addescription,
      tim_dat: formattedTime,
      isSynced: isynced,
    });
    return rowaffetcted > 0;
  }

  Future<List<Map<String, dynamic>>> getnotedata() async {
    var db = await getdb();
    List<Map<String, dynamic>> notedata = await db.query(tab_nm);
    return notedata;
  }

  Future<bool> update_note({
    required String title_upd,
    required String des_upd,
    required int id,
  }) async {
    var db = await getdb();
    String formattedTime = DateFormat(
      'MMM d yyyy, hh:mm a',
    ).format(DateTime.now());

    int rowafftect = await db.update(tab_nm, {
      title: title_upd,
      des: des_upd,
      tim_dat: formattedTime,
      isSynced: 0,
    }, where: "$sr_no=$id");
    return rowafftect > 0;
  }

  Future<bool> delete_note({required int srno}) async {
    var db = await getdb();
    int rowafftect = await db.delete(tab_nm, where: "$sr_no=$srno");
    return rowafftect > 0;
  }

  Future<List<Map<String, dynamic>>> getunsyncednotes() async {
    var db = await getdb();
    return db.query(tab_nm, where: "$isSynced=?", whereArgs: [0]);
  }

  Future<void> markAsSynced(int id) async {
    var db = await getdb();
    await db.update(
      tab_nm,
      {isSynced: 1},
      where: "$sr_no = ?",
      whereArgs: [id],
    );
  }
}
