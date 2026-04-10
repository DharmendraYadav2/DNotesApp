import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/cupertino.dart';
import 'package:notes_project/Service/database/Dbhelper.dart';
import 'package:notes_project/Service/database/localand%20cloud/local_cloud.dart';

class Noteprovider extends ChangeNotifier {
  List<Map<String, dynamic>> mydata = [];
  List<Map<String, dynamic>> getdata() => mydata;

  final Notemanage repo = Notemanage();
  /*void get_all_data() async {
    var db = await Dhelp.getInstance.getdb();
    mydata = await db.query(Dhelp.tab_nm);
    notifyListeners();
  }*/
  /*void add_note(String _title, String _des) async {
    /*bool check = await Dhelp.getInstance.add_data(
      adtitle: _title,
      addescription: _des,
    );*/
    /*if (check) {
      mydata = await Dhelp.getInstance.getnotedata();
      notifyListeners(); //ui update
    }*/

    await repo.add_note(_title, _des);
    mydata = await repo.localdata.getnotedata();
    notifyListeners();
  }*/
  void add_note(String _title, String _des) async {
    await repo.localdata.add_data(
      adtitle: _title,
      addescription: _des,
      isynced: 0,
    );
    print("Note added locally: $_title, $_des, isSynced = 0");

    mydata = await repo.localdata.getnotedata();
    notifyListeners();

    // Try sync immediately if online
    var connectivity = await Connectivity().checkConnectivity();
    if (connectivity != ConnectivityResult.none) {
      await repo.trysnc();
      mydata = await repo.localdata.getnotedata();
      notifyListeners();
    }
  }

  Future<void> initialnote() async {
    mydata = await repo.localdata.getnotedata();
    notifyListeners();

    await repo.trysnc(); // try sync immediately on app start
    mydata = await repo.localdata.getnotedata();
    notifyListeners();
  }

  Future<void> isconnectivity() async {
    Connectivity().onConnectivityChanged.listen((status) async {
      if (status != ConnectivityResult.none) {
        print("Device online, trying to sync unsynced notes");
        await repo.trysnc();
        mydata = await repo.localdata.getnotedata();
        notifyListeners();
      }
    });
  }

  void updat_note(String _title, String _des, int srno) async {
    /*bool check = await Dhelp.getInstance.update_note(
      title_upd: _title,
      des_upd: _des,
      id: srno,
    );
    if (check) {
      mydata = await Dhelp.getInstance.getnotedata();
      notifyListeners();
    }*/
    await repo.update_note(_title, _des, srno);
    mydata = await repo.localdata.getnotedata();
    notifyListeners();
  }

  void delete_note(int sr_nos) async {
    bool check = await Dhelp.getInstance.delete_note(srno: sr_nos);
    if (check) {
      mydata = await Dhelp.getInstance.getnotedata();
      notifyListeners();
    }

    notifyListeners();
  }
}
