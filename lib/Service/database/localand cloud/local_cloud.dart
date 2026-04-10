import 'package:notes_project/Service/Cloud_service.dart';
import 'package:notes_project/Service/database/Dbhelper.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

class Notemanage {
  Dhelp localdata = Dhelp.getInstance;
  cloudservice cloud = cloudservice.getinstance;

  Future<void> add_note(String title, String des) async {
    var connectivity = await Connectivity().checkConnectivity();
    bool online = connectivity != ConnectivityResult.none;
    await localdata.add_data(adtitle: title, addescription: des, isynced: 0);
    print("Note added: $title, $des, isSynced = 0");

    if (online) {
      await trysnc();
    }
  }

  Future<void> update_note(String title, String des, int id) async {
    await localdata.update_note(title_upd: title, des_upd: des, id: id);
    await trysnc();
  }

  Future<void> trysnc() async {
    print("SYNC CALLED");

    var connectivity = await Connectivity().checkConnectivity();
    if (connectivity == ConnectivityResult.none) {
      print("No internet. Sync postponed.");
      return;
    }

    var unsyncednotes = await localdata.getunsyncednotes();
    print("UNSYNCED NOTES ON START: $unsyncednotes");

    for (var note in unsyncednotes) {
      print("SYNCING: ${note['title']}");
      try {
        // Try update first
        bool updated = await cloud.update(note["id"], {
          'title': note['title'],
          'description': note['description'],
        });

        // If update fails, try add
        bool added = true;
        if (!updated) {
          added = await cloud.add({
            'id': note["id"],
            'title': note['title'],
            'description': note['description'],
            'createdAt': note['col_time'],
          });
        }

        // Only mark as synced if network operation succeeded
        if (updated || added) {
          await localdata.markAsSynced(note['id']);
          print("Note ${note['id']} synced to MongoDB");
        } else {
          print("Note ${note['id']} sync failed. Will retry later.");
        }
      } catch (e) {
        print("Failed to sync note ${note['id']}: $e");
      }
    }
  }
}
