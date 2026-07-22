import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../models/health_record.dart';
import '../services/health_data_service.dart';



class EditRecordScreen extends StatefulWidget {


  final HealthRecord record;


  const EditRecordScreen({

    super.key,

    required this.record,

  });





  @override
  State<EditRecordScreen> createState()

  => _EditRecordScreenState();


}









class _EditRecordScreenState

extends State<EditRecordScreen>{



  late TextEditingController titleController;


  late TextEditingController descriptionController;



  late String selectedType;



  late DateTime selectedDate;



  String? imageBase64;



  Uint8List? imageBytes;



  final ImagePicker picker = ImagePicker();







  final List<String> recordTypes=[


    "Laboratory",

    "Medication",

    "Symptom",

    "Imaging",

    "Surgery",

    "Exercise",

    "Sleep",

    "Weight",


  ];









  @override

  void initState(){


    super.initState();



    titleController = TextEditingController(

      text:widget.record.title,

    );



    descriptionController = TextEditingController(

      text:widget.record.description,

    );



    selectedType = widget.record.type;



    selectedDate =

    DateTime.parse(

      widget.record.date,

    );



    imageBase64 =

        widget.record.imageBase64;



    if(imageBase64!=null){


      imageBytes =

          base64Decode(imageBase64!);


    }



  }









  Future<void> pickImage() async{


    final XFile? image =

    await picker.pickImage(

      source: ImageSource.gallery,

    );



    if(image!=null){



      final bytes =

      await image.readAsBytes();



      setState((){


        imageBytes = bytes;


        imageBase64 =

        base64Encode(bytes);



      });



    }



  }









  Future<void> pickDate() async{



    final picked =

    await showDatePicker(



      context:context,


      initialDate:selectedDate,


      firstDate:DateTime(1900),


      lastDate:DateTime.now(),


    );



    if(picked!=null){


      setState((){


        selectedDate=picked;


      });



    }



  }









  Future<void> saveEdit() async{



    final updatedRecord = HealthRecord(



      id:

      widget.record.id,



      profileId:

      widget.record.profileId,



      title:

      titleController.text.trim(),



      description:

      descriptionController.text.trim(),



      type:

      selectedType,



      date:

      selectedDate.toString(),



      imageBase64:

      imageBase64,



    );






    await HealthDataService.updateRecord(

      updatedRecord,

    );






    if(mounted){



      Navigator.pop(

        context,

        true,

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

          "Edit Health Record",

        ),

      ),





      body:

      Padding(



        padding:

        const EdgeInsets.all(16),



        child:

        SingleChildScrollView(



          child:

          Column(



            children:[



              DropdownButtonFormField<String>(



                value:selectedType,



                items:

                recordTypes.map((e){


                  return DropdownMenuItem(


                    value:e,


                    child:Text(e),


                  );


                }).toList(),




                onChanged:(v){


                  setState((){


                    selectedType=v!;


                  });


                },



                decoration:

                const InputDecoration(


                  labelText:"Type",


                  border:

                  OutlineInputBorder(),


                ),



              ),





              const SizedBox(height:20),





              TextField(



                controller:titleController,



                decoration:

                const InputDecoration(


                  labelText:"Title",


                  border:

                  OutlineInputBorder(),


                ),


              ),






              const SizedBox(height:20),





              Row(



                mainAxisAlignment:

                MainAxisAlignment.spaceBetween,



                children:[



                  Text(

                    "${selectedDate.year}-"

                        "${selectedDate.month}-"

                        "${selectedDate.day}",

                  ),



                  ElevatedButton(


                    onPressed:pickDate,


                    child:

                    const Text(

                      "Choose Date",

                    ),


                  )



                ],



              ),





              const SizedBox(height:20),






              TextField(



                controller:

                descriptionController,



                maxLines:5,



                decoration:

                const InputDecoration(


                  labelText:"Description",


                  border:

                  OutlineInputBorder(),


                ),


              ),





              const SizedBox(height:20),






              ElevatedButton.icon(



                onPressed:pickImage,



                icon:

                const Icon(Icons.image),



                label:

                const Text(

                  "Change Image",

                ),



              ),







              if(imageBytes!=null)



                Padding(



                  padding:

                  const EdgeInsets.only(

                    top:15,

                  ),



                  child:

                  Image.memory(



                    imageBytes!,


                    height:180,


                    fit:

                    BoxFit.cover,


                  ),



                ),







              const SizedBox(height:30),






              SizedBox(



                width:

                double.infinity,



                child:

                ElevatedButton(



                  onPressed:

                  saveEdit,



                  child:

                  const Text(

                    "Save Changes",

                  ),



                ),



              )



            ],



          ),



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