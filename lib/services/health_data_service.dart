import 'package:hive/hive.dart';

import '../models/health_record.dart';



class HealthDataService {



  static const String boxName =
      "health_records";



  static Box<HealthRecord>? _box;



  static List<HealthRecord> records = [];





  // =============================
  // 初始化
  // =============================

  static Future<void> init() async {



    _box =
    await Hive.openBox<HealthRecord>(
      boxName,
    );



    await loadRecords();



  }







  // =============================
  // 重新读取Hive
  // =============================

  static Future<void> loadRecords() async {



    if(_box == null){

      return;

    }



    records =
        _box!
            .values
            .toList();



  }







  // =============================
  // 获取全部
  // =============================

  static List<HealthRecord>
  getAllRecords(){


    return List.from(records);


  }







  // =============================
  // 根据成员获取
  // =============================

  static List<HealthRecord>
  getRecordsByProfile(
      String profileId
      ){



    return records
        .where(
            (r)=>
        r.profileId ==
            profileId
    )
        .toList();


  }









  // =============================
  // 新增
  // =============================

  static Future<void> addRecord(
    HealthRecord record
) async {


  if(_box == null){

    throw Exception(
      "Hive box is not initialized"
    );

  }



  await _box!.put(

    record.id,

    record,

  );



  await _box!.flush();



  print(
    "Hive saved records:"
    +
    _box!.length.toString()
  );



  await loadRecords();


}








  // =============================
  // 更新
  // =============================

  static Future<void>
  updateRecord(
      HealthRecord record
      ) async {



    if(_box == null){

      return;

    }



    await _box!
        .put(
      record.id,
      record,
    );



    await loadRecords();


  }








  // =============================
  // 删除
  // =============================

  static Future<void>
  deleteRecord(
      String id
      ) async {



    if(_box == null){

      return;

    }



    await _box!
        .delete(id);



    await loadRecords();


  }








  // =============================
  // Dashboard统计
  // =============================

  static Map<String,int>
  getCategoryStatistics(
      String profileId
      ){



    final result =
    <String,int>{};



    final list =
    getRecordsByProfile(
      profileId,
    );



    for(final r in list){


      result[r.type] =
          (result[r.type] ?? 0)+1;


    }



    return result;


  }








  static int
  getTotalRecords(
      String profileId
      ){


    return
    getRecordsByProfile(profileId)
        .length;


  }








  static HealthRecord?
  getLatestRecord(
      String profileId
      ){



    final list =
    getRecordsByProfile(
        profileId
    );



    if(list.isEmpty){

      return null;

    }



    list.sort(
          (a,b)=>
          b.date.compareTo(a.date),
    );



    return list.first;


  }








  static List<int>
  getDailyTrend(
      String profileId,
      {
        int days=30
      }
      ){



    final result =
    List<int>.filled(
        days,
        0
    );



    final list =
    getRecordsByProfile(profileId);



    final now =
    DateTime.now();




    for(final r in list){


      try{


        final date =
        DateTime.parse(r.date);



        final diff =
        now
            .difference(date)
            .inDays;



        if(diff>=0 &&
            diff<days){


          result[
          days-diff-1
          ]++;


        }



      }catch(e){}


    }



    return result;


  }





}