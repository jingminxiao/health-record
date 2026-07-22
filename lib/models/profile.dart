import 'package:hive/hive.dart';

part 'profile.g.dart';


@HiveType(typeId: 2)
class Profile {


  @HiveField(0)
  String id;


  @HiveField(1)
  String name;


  @HiveField(2)
  String gender;


  @HiveField(3)
  String birthday;


  @HiveField(4)
  String relationship;



  Profile({

    required this.id,

    required this.name,

    required this.gender,

    required this.birthday,

    required this.relationship,

  });



  Map<String,dynamic> toMap(){

    return {

      "id":id,

      "name":name,

      "gender":gender,

      "birthday":birthday,

      "relationship":relationship,

    };

  }




  factory Profile.fromMap(
      Map<String,dynamic> map
      ){

    return Profile(

      id:map["id"],

      name:map["name"],

      gender:map["gender"]??"",

      birthday:map["birthday"]??"",

      relationship:map["relationship"]??"",

    );

  }


}