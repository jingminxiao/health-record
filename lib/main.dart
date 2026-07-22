import 'package:flutter/material.dart';

import 'package:hive_flutter/hive_flutter.dart';


import 'models/profile.dart';
import 'models/health_record.dart';


import 'services/profile_service.dart';
import 'services/health_data_service.dart';


import 'screens/home_screen.dart';



Future<void> main() async {


  WidgetsFlutterBinding.ensureInitialized();


  await Hive.initFlutter();



  Hive.registerAdapter(
    HealthRecordAdapter(),
  );


  Hive.registerAdapter(
    ProfileAdapter(),
  );



  await ProfileService.init();


  await HealthDataService.init();



  runApp(

    const HealthTimelineApp(),

  );


}







class HealthTimelineApp extends StatelessWidget{


  const HealthTimelineApp({
    super.key,
  });



  @override
  Widget build(BuildContext context){


    return MaterialApp(

      debugShowCheckedModeBanner:false,


      title:"Health Timeline",



      theme:

      ThemeData(

        useMaterial3:true,

        colorScheme:

        ColorScheme.fromSeed(

          seedColor:Colors.blue,

        ),

      ),


      home:

      const HomeScreen(),


    );

  }



}