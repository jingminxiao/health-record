import 'package:flutter/material.dart';

import 'package:fl_chart/fl_chart.dart';



import '../services/health_data_service.dart';

import '../services/profile_service.dart';





class DashboardScreen extends StatefulWidget {



const DashboardScreen({

super.key,

});







@override

State<DashboardScreen> createState()

=>_DashboardScreenState();



}









class _DashboardScreenState

extends State<DashboardScreen>{



Map<String,int> categoryData={};



List<int> trendData=[];



int totalRecords=0;



String profileName="";







@override

void initState(){


super.initState();


loadData();


}







void loadData(){



final profile=

ProfileService.getCurrentProfile();




setState((){



profileName=

profile.name;




categoryData=

HealthDataService

.getCategoryStatistics(

profile.id

);





trendData=

HealthDataService

.getDailyTrend(

profile.id

);





totalRecords=

HealthDataService

.getTotalRecords(

profile.id

);



});



}









@override

Widget build(BuildContext context){



return Scaffold(



appBar:

AppBar(

title:

Text(

"$profileName Dashboard",

),

),






body:

SingleChildScrollView(



padding:

const EdgeInsets.all(16),



child:

Column(



children:[



Card(



child:

ListTile(



title:

Text(

"Total Records: $totalRecords",

),



subtitle:

Text(

"Profile: $profileName",

),



),

),





const SizedBox(

height:20,

),





SizedBox(

height:300,

child:

PieChart(

PieChartData(

sections:

categoryData.entries.map((e){

return PieChartSectionData(

value:

e.value.toDouble(),

title:

"${e.key}\n${e.value}",

);

}).toList(),

),

),

),







const SizedBox(

height:30,

),






SizedBox(

height:250,

child:

LineChart(

LineChartData(

lineBarsData:[



LineChartBarData(

spots:

trendData.asMap().entries.map((e){



return FlSpot(

e.key.toDouble(),

e.value.toDouble(),

);



}).toList(),

isCurved:true,

),



],



),

),

),





],



),



),



);



}



}