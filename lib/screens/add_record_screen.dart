import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../models/health_record.dart';

import '../services/health_data_service.dart';
import '../services/profile_service.dart';



class AddRecordScreen extends StatefulWidget {


  const AddRecordScreen({
    super.key,
  });



  @override
  State<AddRecordScreen>
  createState()
  =>
      _AddRecordScreenState();


}






class _AddRecordScreenState
extends State<AddRecordScreen>{



  String selectedType =
      "Laboratory";



  DateTime selectedDate =
  DateTime.now();



  final titleController =
  TextEditingController();



  final descriptionController =
  TextEditingController();



  Uint8List? imageBytes;



  final picker =
  ImagePicker();





  final List<String> types = [


    "Laboratory",

    "Medication",

    "Symptom",

    "Imaging",

    "Surgery",

    "Exercise",

    "Sleep",

    "Weight",


  ];









  Future<void> pickImage() async{


    final image =
    await picker.pickImage(

        source:
        ImageSource.gallery

    );



    if(image!=null){



      final bytes =
      await image.readAsBytes();



      setState((){

        imageBytes=bytes;

      });



    }



  }








  Future<void> pickDate() async{


    final date =
    await showDatePicker(


      context: context,


      initialDate:selectedDate,


      firstDate:
      DateTime(1900),


      lastDate:
      DateTime.now(),


    );



    if(date!=null){


      setState((){


        selectedDate=date;


      });


    }



  }








  Future<void> saveRecord() async{



    if(titleController.text
        .trim()
        .isEmpty){



      ScaffoldMessenger.of(context)
          .showSnackBar(

          const SnackBar(

              content:
              Text(
                  "Please enter title"
              )

          )

      );


      return;


    }





    String?
    base64Image;



    if(imageBytes!=null){


      base64Image =
          base64Encode(
              imageBytes!
          );


    }







    final record =
    HealthRecord(



      id:

      DateTime.now()
          .millisecondsSinceEpoch
          .toString(),





      profileId:

      ProfileService
          .getCurrentProfile()
          .id,





      title:

      titleController.text
          .trim(),





      description:

      descriptionController.text
          .trim(),





      type:

      selectedType,





      date:

      selectedDate
          .toIso8601String(),





      imageBase64:

      base64Image,



    );







    await HealthDataService
        .addRecord(
        record
    );








    if(mounted){



      Navigator.pop(
          context,
          true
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
            "Add Health Record"
        ),

      ),





      body:

      SingleChildScrollView(



        padding:

        const EdgeInsets.all(16),



        child:

        Column(



          children:[





            DropdownButtonFormField<String>(



              value:
              selectedType,



              decoration:

              const InputDecoration(

                labelText:
                "Type",

                border:
                OutlineInputBorder(),

              ),




              items:

              types
                  .map(

                      (e)=>

                      DropdownMenuItem(

                          value:e,

                          child:
                          Text(e)

                      )

              )
                  .toList(),





              onChanged:(v){



                setState((){


                  selectedType=v!;


                });


              },



            ),






            const SizedBox(
                height:20
            ),






            TextField(


              controller:
              titleController,


              decoration:

              const InputDecoration(

                  labelText:
                  "Title",

                  border:
                  OutlineInputBorder()

              ),


            ),







            const SizedBox(
                height:20
            ),







            Row(


              mainAxisAlignment:

              MainAxisAlignment.spaceBetween,



              children:[



                Text(

                    "${selectedDate.year}-"
                        "${selectedDate.month}-"
                        "${selectedDate.day}"

                ),




                ElevatedButton(


                    onPressed:
                    pickDate,


                    child:

                    const Text(
                        "Date"
                    )


                )


              ],



            ),







            const SizedBox(
                height:20
            ),







            TextField(


              controller:
              descriptionController,



              maxLines:
              5,



              decoration:

              const InputDecoration(

                  labelText:
                  "Description",

                  border:
                  OutlineInputBorder()

              ),


            ),








            const SizedBox(
                height:20
            ),







            ElevatedButton.icon(


                onPressed:
                pickImage,


                icon:

                const Icon(
                    Icons.image
                ),



                label:

                const Text(
                    "Add Image"
                )


            ),







            if(imageBytes!=null)


              Padding(


                padding:

                const EdgeInsets.only(
                    top:15
                ),



                child:

                Image.memory(

                  imageBytes!,

                  height:
                  150,


                ),


              ),







            const SizedBox(
                height:30
            ),








            SizedBox(



              width:
              double.infinity,



              child:

              ElevatedButton(


                onPressed:
                saveRecord,



                child:

                const Text(
                    "Save"
                ),


              ),



            )




          ],



        ),


      ),


    );


  }








  @override
  void dispose(){


    titleController.dispose();

    descriptionController.dispose();


    super.dispose();


  }



}