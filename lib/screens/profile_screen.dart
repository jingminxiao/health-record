import 'package:flutter/material.dart';

import '../models/profile.dart';
import '../services/profile_service.dart';

import 'add_profile_screen.dart';



class ProfileScreen extends StatefulWidget {


  const ProfileScreen({

    super.key,

  });



  @override
  State<ProfileScreen> createState()

  => _ProfileScreenState();



}





class _ProfileScreenState

extends State<ProfileScreen>{



  List<Profile> profiles=[];



  @override

  void initState(){

    super.initState();

    load();

  }





  void load(){


    setState((){


      profiles =

      ProfileService.getProfiles();


    });


  }







  @override

  Widget build(BuildContext context){


    return Scaffold(


      appBar:

      AppBar(


        title:

        const Text(

          "Family Members",

        ),


      ),





      floatingActionButton:


      FloatingActionButton(


        child:

        const Icon(

          Icons.add,

        ),



        onPressed:() async{



          final result =

          await Navigator.push(



            context,



            MaterialPageRoute(



              builder:

              (_)=>

              const AddProfileScreen(),



            ),



          );





          if(result==true){

            load();

          }



        },



      ),







      body:



      ListView.builder(



        itemCount:

        profiles.length,



        itemBuilder:(context,index){



          final profile=

          profiles[index];





          return ListTile(



            leading:

            const CircleAvatar(


              child:

              Icon(

                Icons.person,

              ),


            ),





            title:

            Text(

              profile.name,

            ),





            subtitle:

            Text(

              profile.relationship,

            ),





            trailing:

            Radio<String>(



              value:

              profile.id,



              groupValue:

              ProfileService.currentProfileId,



              onChanged:(value) async{



                await ProfileService.switchProfile(

                  value!,

                );



                load();



              },



            ),



          );



        },



      ),



    );



  }



}