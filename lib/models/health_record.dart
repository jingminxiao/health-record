import 'package:hive/hive.dart';

part 'health_record.g.dart';


@HiveType(typeId: 1)
class HealthRecord {


  @HiveField(0)
  String id;


  @HiveField(1)
  String profileId;


  @HiveField(2)
  String title;


  @HiveField(3)
  String description;


  @HiveField(4)
  String type;


  @HiveField(5)
  String date;


  @HiveField(6)
  String? imageBase64;



  HealthRecord({

    required this.id,

    required this.profileId,

    required this.title,

    required this.description,

    required this.type,

    required this.date,

    this.imageBase64,

  });



  factory HealthRecord.fromMap(
      Map<String,dynamic> map
      ){

    return HealthRecord(

      id:
      map["id"] ?? "",


      profileId:
      map["profileId"] ?? "me",


      title:
      map["title"] ?? "",


      description:
      map["description"] ?? "",


      type:
      map["type"] ?? "",


      date:
      map["date"] ?? "",


      imageBase64:
      map["imageBase64"],

    );

  }





  Map<String,dynamic> toMap(){

    return {


      "id":
      id,


      "profileId":
      profileId,


      "title":
      title,


      "description":
      description,


      "type":
      type,


      "date":
      date,


      "imageBase64":
      imageBase64,


    };

  }



}