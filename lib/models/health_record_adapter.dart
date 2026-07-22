class HealthRecord {


  final String id;


  final String profileId;


  final String title;


  final String description;


  final String type;


  final String date;


  final String? imagePath;



  HealthRecord({


    required this.id,


    required this.profileId,


    required this.title,


    required this.description,


    required this.type,


    required this.date,


    this.imagePath,


  });






  Map<String,dynamic> toMap(){


    return {


      "id": id,


      "profileId": profileId,


      "title": title,


      "description": description,


      "type": type,


      "date": date,


      "imagePath": imagePath,

    };


  }







  factory HealthRecord.fromMap(
      Map<String,dynamic> map
      ){


    return HealthRecord(


      id:

      map["id"] ?? "",



      profileId:

      map["profileId"] ?? "",



      title:

      map["title"] ?? "",



      description:

      map["description"] ?? "",



      type:

      map["type"] ?? "",



      date:

      map["date"] ?? "",



      imagePath:

      map["imagePath"],


    );


  }



}