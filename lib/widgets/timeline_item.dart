import 'package:flutter/material.dart';


import '../models/health_record.dart';

import '../screens/record_detail_screen.dart';




class TimelineItem extends StatelessWidget {


  final HealthRecord record;


  final VoidCallback? onChanged;



  const TimelineItem({

    super.key,

    required this.record,

    this.onChanged,

  });







  IconData getIcon(){


    switch(record.type){


      case "Medication":

        return Icons.medication;


      case "Laboratory":

        return Icons.science;


      case "Imaging":

        return Icons.image;


      case "Exercise":

        return Icons.fitness_center;


      case "Sleep":

        return Icons.bed;


      case "Weight":

        return Icons.monitor_weight;


      case "Symptom":

        return Icons.sick;


      case "Surgery":

        return Icons.local_hospital;



      default:

        return Icons.health_and_safety;


    }


  }








  @override
  Widget build(BuildContext context){


    return Card(


      margin:

      const EdgeInsets.only(

        bottom:10,

      ),



      child:

      ListTile(




        leading:

        Stack(


          clipBehavior:

          Clip.none,


          children:[



            CircleAvatar(

              radius:22,


              child:

              Icon(

                getIcon(),

              ),


            ),






            if(record.imageBase64 != null &&

                record.imageBase64!.isNotEmpty)



              Positioned(


                right:-5,


                bottom:-5,


                child:

                Container(


                  decoration:

                  const BoxDecoration(


                    shape:

                    BoxShape.circle,


                    color:

                    Colors.white,


                  ),


                  child:

                  const Icon(


                    Icons.attach_file,


                    size:16,


                  ),


                ),


              ),



          ],


        ),








        title:

        Text(

          record.title,

          style:

          const TextStyle(

            fontWeight:

            FontWeight.bold,

          ),

        ),








        subtitle:

        Column(


          crossAxisAlignment:

          CrossAxisAlignment.start,


          children:[



            const SizedBox(

              height:4,

            ),



            Text(

              record.type,

            ),




            Text(

              record.date.split(" ").first,

            ),



          ],



        ),








        trailing:

        const Icon(

          Icons.chevron_right,

        ),








        onTap:() async{



          final changed =

          await Navigator.push<bool>(



            context,



            MaterialPageRoute(



              builder:(context)=>


              RecordDetailScreen(

                record:record,

              ),



            ),



          );





          if(changed == true){


            onChanged?.call();


          }



        },



      ),



    );


  }



}