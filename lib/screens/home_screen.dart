import 'package:flutter/material.dart';

import '../services/health_data_service.dart';
import '../services/profile_service.dart';

import '../widgets/profile_selector.dart';
import '../widgets/timeline_item.dart';

import 'add_record_screen.dart';
import 'dashboard_screen.dart';




class HomeScreen extends StatefulWidget{


  const HomeScreen({
    super.key,
  });



  @override
  State<HomeScreen>
  createState()
  =>
      _HomeScreenState();


}







class _HomeScreenState
extends State<HomeScreen>{



  final TextEditingController searchController =
  TextEditingController();



  String keyword="";





  Future<void> refresh() async{


    await HealthDataService.loadRecords();



    if(mounted){

      setState((){});

    }


  }







  @override
  void initState(){

    super.initState();

    refresh();

  }








  @override
  Widget build(BuildContext context){



    final profile =
    ProfileService.getCurrentProfile();



    final records =
    HealthDataService
        .getRecordsByProfile(
        profile.id
    );



    records.sort(
          (a,b)=>
          b.date.compareTo(a.date),
    );





    final filtered =
    records.where((r){


      final k =
      keyword.toLowerCase();



      return

        r.title
            .toLowerCase()
            .contains(k)

            ||

            r.description
                .toLowerCase()
                .contains(k)

            ||

            r.type
                .toLowerCase()
                .contains(k);



    }).toList();









    return Scaffold(



      appBar:


      AppBar(



        title:

        const Text(
            "Health Timeline"
        ),




        leading:

        ProfileSelector(

          onChanged:

              (){

            refresh();

          },


        ),






        actions:[



          IconButton(

              icon:

              const Icon(
                  Icons.dashboard
              ),



              onPressed:(){



                Navigator.push(

                    context,

                    MaterialPageRoute(

                        builder:(_)=>

                        const DashboardScreen()

                    )

                );


              }

          )



        ],



      ),







      floatingActionButton:

      FloatingActionButton(

        child:

        const Icon(
            Icons.add
        ),



        onPressed:() async{



          final result =
          await Navigator.push<bool>(


              context,


              MaterialPageRoute(

                  builder:(_)=>

                  const AddRecordScreen()

              )


          );




          if(result==true){

            await refresh();

          }



        },


      ),








      body:

      Padding(

        padding:

        const EdgeInsets.all(16),



        child:

        Column(



          crossAxisAlignment:

          CrossAxisAlignment.start,



          children:[



            Text(

              "Today's Health Status",


              style:

              Theme.of(context)
                  .textTheme
                  .headlineSmall
                  ?.copyWith(
                  fontWeight:
                  FontWeight.bold
              ),

            ),




            const SizedBox(
                height:8
            ),





            Text(

                "Current Profile: ${profile.name}"

            ),




            Text(

              "Total Records: ${records.length}",


              style:

              const TextStyle(
                  color:Colors.grey
              ),


            ),






            const SizedBox(
                height:20
            ),







            TextField(



              controller:
              searchController,



              decoration:

              const InputDecoration(

                prefixIcon:
                Icon(Icons.search),

                hintText:
                "Search records...",

                border:
                OutlineInputBorder(),

              ),



              onChanged:(v){


                setState((){

                  keyword=v;

                });


              },



            ),







            const SizedBox(
                height:20
            ),






            Expanded(



                child:


                filtered.isEmpty



                    ?


                const Center(

                  child:

                  Text(
                      "No health records found"
                  ),

                )



                    :



                ListView.builder(



                  itemCount:
                  filtered.length,



                  itemBuilder:(context,index){



                    return TimelineItem(

                      record:
                      filtered[index],


                      onChanged:

                          (){

                        refresh();


                      },


                    );



                  },


                )



            )



          ],


        ),


      ),



    );


  }








  @override
  void dispose(){


    searchController.dispose();


    super.dispose();


  }




}