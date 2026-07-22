import 'package:hive/hive.dart';

import '../models/profile.dart';



class ProfileService {



  static const String boxName =
      "profiles";


  static const String currentKey =
      "current_profile";



  static List<Profile> profiles=[];



  static String currentProfileId =
      "me";







  // =============================
  // 初始化
  // =============================

  static Future<void> init() async {



    await Hive.openBox(
      boxName,
    );



    await loadProfiles();


  }








  // =============================
  // 加载成员
  // =============================

  static Future<void>
  loadProfiles() async {



    final box =
    Hive.box(boxName);



    profiles =
        box.values
            .where(
                (e)=>e is Map
        )
            .map(
                (e)=>
                Profile.fromMap(
                  Map<String,dynamic>
                      .from(e),
                )
        )
            .toList();







    if(profiles.isEmpty){



      await addProfile(

          Profile(

            id:"me",

            name:"Me",

            gender:"",

            birthday:"",

            relationship:"Self",

          )

      );


    }






    final saved =
    box.get(currentKey);



    if(saved is String &&
        profiles.any(
                (p)=>
            p.id==saved
        )){


      currentProfileId =
          saved;


    }else{


      currentProfileId =
          profiles.first.id;



      await box.put(
          currentKey,
          currentProfileId
      );


    }



  }









  // =============================
  // 添加成员
  // =============================

  static Future<void> addProfile(
    Profile profile
) async {


  profiles.add(profile);



  final box = Hive.box(boxName);



  await box.put(

    profile.id,

    profile,

  );



  await box.flush();


}









  // =============================
  // 切换
  // =============================

  static Future<void>
  switchProfile(
      String id
      ) async {



    currentProfileId =
        id;



    await Hive.box(boxName)
        .put(
      currentKey,
      id,
    );



  }








  // =============================
  // 当前成员
  // =============================

  static Profile
  getCurrentProfile(){



    return profiles.firstWhere(

          (p)=>
      p.id ==
          currentProfileId,


      orElse:
          ()=>profiles.first,


    );


  }






  static List<Profile>
  getProfiles(){


    return List.from(profiles);


  }





}