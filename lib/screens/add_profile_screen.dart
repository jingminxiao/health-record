import 'package:flutter/material.dart';

import '../models/profile.dart';

import '../services/profile_service.dart';



class AddProfileScreen extends StatefulWidget {



const AddProfileScreen({

super.key,

});





@override

State<AddProfileScreen> createState()

=> _AddProfileScreenState();



}







class _AddProfileScreenState

extends State<AddProfileScreen>{



final nameController=

TextEditingController();



String gender="";

String relationship="Family";









Future<void> save() async{



if(nameController.text.trim().isEmpty){

return;

}



final profile=

Profile(



id:

DateTime.now()

.millisecondsSinceEpoch

.toString(),



name:

nameController.text.trim(),



gender:

gender,



birthday:"",



relationship:

relationship,



);



await ProfileService.addProfile(

profile,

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

"Add Family Member",

),

),





body:

Padding(



padding:

const EdgeInsets.all(16),



child:

Column(



children:[



TextField(



controller:

nameController,



decoration:

const InputDecoration(

labelText:"Name",

),

),






DropdownButtonFormField<String>(



value:

gender.isEmpty

?

null

:

gender,



hint:

const Text(

"Gender",

),



items:

const [

"Male",

"Female",

"Other",

]

.map((e){

return DropdownMenuItem(

value:e,

child:Text(e),

);

})

.toList(),



onChanged:(v){

setState((){

gender=v??"";

});

},

),






DropdownButtonFormField<String>(



value:

relationship,



items:

const [

"Family",

"Father",

"Mother",

"Child",

"Partner",

]

.map((e){

return DropdownMenuItem(

value:e,

child:Text(e),

);

})

.toList(),



onChanged:(v){

setState((){

relationship=v!;

});

},

),






const SizedBox(

height:30,

),






ElevatedButton(



onPressed:

save,



child:

const Text(

"Create",

),

),



],



),



),



);



}





@override

void dispose(){

nameController.dispose();

super.dispose();

}



}