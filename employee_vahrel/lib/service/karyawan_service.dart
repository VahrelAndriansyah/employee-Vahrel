import 'package:firebase_database/firebase_database.dart';

class KaryawanService {
  final DatabaseReference _database
  = FirebaseDatabase.instance.ref().child('karyawan_list');

  Stream<Map<String, dynamic>> getKaryawanList() {
    return _database.onValue.map((event) {
      final Map<String,String>items = {};
      DataSnapshot snapshot = event.snapshot;
      if (snapshot.value != null ) {
        Map<dynamic, dynamic> values = snapshot.value as Map<dynamic, dynamic>;
        values.forEach((key,value){
          items[key] = value ['name'] as String;
        });
      }
      return items;
    });
  }
}
