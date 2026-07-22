import 'package:flutter/material.dart';


class HealthCard extends StatelessWidget {


  final IconData icon;

  final String title;

  final String value;



  const HealthCard({

    super.key,

    required this.icon,

    required this.title,

    required this.value,

  });



  @override
  Widget build(BuildContext context) {


    return Card(

      margin:
      const EdgeInsets.only(
        bottom:12,
      ),


      child:
      ListTile(


        leading:
        Icon(

          icon,

          size:35,

          color:
          Colors.green,

        ),



        title:
        Text(

          title,

          style:
          const TextStyle(

            fontWeight:
            FontWeight.bold,

          ),

        ),



        subtitle:
        Text(value),


      ),

    );


  }


}