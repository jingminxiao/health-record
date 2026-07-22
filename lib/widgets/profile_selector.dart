import 'package:flutter/material.dart';

import '../services/profile_service.dart';

import '../screens/add_profile_screen.dart';



class ProfileSelector extends StatefulWidget {


  final VoidCallback? onChanged;



  const ProfileSelector({

    super.key,

    this.onChanged,

  });



  @override
  State<ProfileSelector>
  createState()
  =>
      _ProfileSelectorState();


}







class _ProfileSelectorState
extends State<ProfileSelector>{





  @override
  Widget build(BuildContext context){


    final profile =
    ProfileService.getCurrentProfile();



    return IconButton(


      icon:

      CircleAvatar(

        radius:18,

        child:

        Text(

          profile.name.isNotEmpty

              ?

          profile.name[0]
              .toUpperCase()

              :

          "?",


        ),

      ),



      onPressed:() async{


        final changed =
        await showModalBottomSheet<bool>(


            context: context,


            builder:(context){


              return const _ProfileList();


            }

        );




        if(changed==true){


          setState((){});


          widget.onChanged?.call();


        }


      },



    );


  }


}










class _ProfileList
extends StatelessWidget{


  const _ProfileList();




  @override
  Widget build(BuildContext context){


    final profiles =
    ProfileService.getProfiles();



    return SafeArea(

      child:

      Column(


        mainAxisSize:

        MainAxisSize.min,


        children:[



          const Padding(

            padding:

            EdgeInsets.all(16),


            child:

            Text(

              "Select Profile",

              style:

              TextStyle(

                fontSize:20,

                fontWeight:
                FontWeight.bold,

              ),

            ),

          ),






          ...profiles.map((p){


            return ListTile(



              leading:

              CircleAvatar(

                child:

                Text(

                  p.name[0]
                      .toUpperCase(),

                ),

              ),




              title:

              Text(p.name),



              subtitle:

              Text(
                  p.relationship
              ),




              trailing:

              ProfileService.currentProfileId
                  ==
                  p.id

                  ?

              const Icon(
                  Icons.check
              )

                  :

              null,





              onTap:() async{


                await ProfileService
                    .switchProfile(
                    p.id
                );



                if(context.mounted){

                  Navigator.pop(
                      context,
                      true
                  );

                }


              },



            );



          }),





          const Divider(),






          ListTile(



            leading:

            const Icon(
                Icons.person_add
            ),



            title:

            const Text(
                "Add Family Member"
            ),




            onTap:() async{


              Navigator.pop(
                  context
              );



              await Navigator.push(

                context,


                MaterialPageRoute(

                  builder:(_)=>
                  const AddProfileScreen(),

                ),

              );


            },


          ),





          const SizedBox(
              height:20
          ),



        ],


      ),

    );



  }



}