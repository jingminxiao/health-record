import 'dart:convert';

import 'package:flutter/material.dart';

import '../models/health_record.dart';

import '../services/health_data_service.dart';

import 'edit_record_screen.dart';



class RecordDetailScreen extends StatefulWidget {


  final HealthRecord record;



  const RecordDetailScreen({

    super.key,

    required this.record,

  });




  @override
  State<RecordDetailScreen> createState()

  => _RecordDetailScreenState();



}









class _RecordDetailScreenState

extends State<RecordDetailScreen>{



  late HealthRecord currentRecord;





  @override

  void initState(){


    super.initState();


    currentRecord = widget.record;


  }









  IconData getIcon(String type){


    switch(type){


      case "Laboratory":

        return Icons.science;



      case "Medication":

        return Icons.medication;



      case "Symptom":

        return Icons.sick;



      case "Imaging":

        return Icons.image;



      case "Surgery":

        return Icons.local_hospital;



      case "Exercise":

        return Icons.fitness_center;



      case "Sleep":

        return Icons.bed;



      case "Weight":

        return Icons.monitor_weight;



      default:

        return Icons.health_and_safety;


    }


  }









  Future<void> editRecord() async{



    final result =

    await Navigator.push(



      context,



      MaterialPageRoute(



        builder:(context)=>

        EditRecordScreen(


          record:

          currentRecord,


        ),


      ),



    );





    if(result==true){



      await HealthDataService.loadRecords();





      if(mounted){



        Navigator.pop(

          context,

          true,

        );



      }



    }



  }









  Future<void> deleteRecord() async{



    final confirm =

    await showDialog<bool>(



      context:context,



      builder:(context){



        return AlertDialog(



          title:

          const Text(

            "Delete Record",

          ),



          content:

          const Text(

            "Are you sure you want to delete this record?",

          ),



          actions:[



            TextButton(



              onPressed:(){



                Navigator.pop(

                  context,

                  false,

                );


              },



              child:

              const Text(

                "Cancel",

              ),



            ),





            TextButton(



              onPressed:(){



                Navigator.pop(

                  context,

                  true,

                );


              },



              child:

              const Text(

                "Delete",

              ),



            ),



          ],



        );



      },



    );







    if(confirm!=true){

      return;

    }








    await HealthDataService.deleteRecord(

      currentRecord.id,

    );







    await HealthDataService.loadRecords();







    if(mounted){



      Navigator.pop(

        context,

        true,

      );



    }



  }









  Widget imageWidget(){



    if(currentRecord.imageBase64==null){



      return const SizedBox();



    }



    try{



      final bytes =

      base64Decode(

        currentRecord.imageBase64!,

      );



      return Column(



        crossAxisAlignment:

        CrossAxisAlignment.start,



        children:[



          const Text(



            "Attachment",



            style:

            TextStyle(

              fontSize:18,

              fontWeight:

              FontWeight.bold,

            ),

          ),





          const SizedBox(

            height:10,

          ),





          ClipRRect(



            borderRadius:

            BorderRadius.circular(12),



            child:

            Image.memory(



              bytes,



              height:220,



              width:

              double.infinity,



              fit:

              BoxFit.cover,



            ),



          ),



        ],



      );




    }catch(e){



      return const Text(

        "Image loading failed",

      );



    }



  }









  @override

  Widget build(BuildContext context){



    return Scaffold(



      appBar:

      AppBar(



        title:

        const Text(

          "Record Detail",

        ),




        actions:[



          IconButton(



            icon:

            const Icon(

              Icons.edit,

            ),



            onPressed:

            editRecord,



          ),





          IconButton(



            icon:

            const Icon(

              Icons.delete,

            ),



            onPressed:

            deleteRecord,



          ),



        ],



      ),







      body:

      SingleChildScrollView(



        padding:

        const EdgeInsets.all(20),



        child:

        Column(



          crossAxisAlignment:

          CrossAxisAlignment.start,



          children:[





            Center(



              child:

              CircleAvatar(



                radius:

                45,



                child:

                Icon(



                  getIcon(

                    currentRecord.type,

                  ),



                  size:

                  45,



                ),



              ),



            ),







            const SizedBox(

              height:30,

            ),







            Text(



              currentRecord.title,



              style:

              const TextStyle(



                fontSize:

                28,



                fontWeight:

                FontWeight.bold,



              ),



            ),








            const SizedBox(

              height:20,

            ),








            Text(

              "Type: ${currentRecord.type}",


              style:

              const TextStyle(

                fontSize:16,

              ),


            ),





            const SizedBox(

              height:10,

            ),






            Text(

              "Date: ${currentRecord.date}",


              style:

              const TextStyle(

                fontSize:16,

              ),


            ),








            const SizedBox(

              height:25,

            ),







            const Text(



              "Description",



              style:

              TextStyle(



                fontSize:

                18,



                fontWeight:

                FontWeight.bold,



              ),



            ),





            const SizedBox(

              height:8,

            ),





            Text(



              currentRecord.description,



              style:

              const TextStyle(



                fontSize:

                16,



              ),



            ),








            const SizedBox(

              height:25,

            ),





            imageWidget(),








            const SizedBox(

              height:25,

            ),







            Text(



              "Profile ID: ${currentRecord.profileId}",



              style:

              const TextStyle(

                color:

                Colors.grey,

              ),



            ),





          ],



        ),



      ),



    );



  }



}