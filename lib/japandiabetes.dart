// import 'package:flutter/material.dart';
// import 'package:recepie_app/friday.dart';
// import 'package:recepie_app/japanalcohol.dart';
// import 'package:recepie_app/japanhighgi.dart';
// import 'package:recepie_app/japanhighgi2.dart';
// import 'package:recepie_app/mondaydiabetes.dart';
// import 'package:recepie_app/mondaydiabetesjapan.dart';
// import 'package:recepie_app/processedjapan.dart';
// import 'package:recepie_app/saturday.dart';
// import 'package:recepie_app/saturdayy.dart';
// import 'package:recepie_app/sugaryjapan3.dart';
// import 'package:recepie_app/thursdayk.dart';
// import 'package:recepie_app/tuesday2.dart';
// import 'package:recepie_app/tuesdaydiabetes.dart';
// class japandiabetes extends StatefulWidget {
//   const japandiabetes({super.key});
//
//   @override
//   State<japandiabetes> createState() => _japandiabetesState();
// }
//
// class _japandiabetesState extends State<japandiabetes> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//
//         title: Text('Diabetes',style: TextStyle(fontSize: 32,color: Colors.green.shade800,fontWeight: FontWeight.bold),),),
//
//
//
//       body: SingleChildScrollView(child: Column(
//           children: [
//             SizedBox(height: 14,),
//             Align(
//               alignment: Alignment.centerLeft,
//               child:Padding(padding: EdgeInsets.only(left: 25),
//                 child: Text('Food categories To Avoid', style: TextStyle(
//                     fontSize: 20, color: Colors.green.shade800),),
//               ),
//             ),
//             SizedBox(height: 20),
//             Container(
//               width: double.infinity,
//               padding: EdgeInsets.all(10),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   Column(
//                     children: [
//                       GestureDetector(
//                         onTap: (){
//                           Navigator.push(context, MaterialPageRoute(builder: (context)=>japanhighgi3()));
//                         },
//
//                         child: Card(
//                           elevation: 6,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(10)
//                           ),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(10),
//                             child: Image.asset('assets2/images2/paazta.jpeg',height: 200,width: 150,fit: BoxFit.cover,),
//                           ),
//                         ),
//                       ),
//                       Text('High GI',style: TextStyle(color: Colors.green.shade800,fontWeight: FontWeight.normal,fontSize: 20),)
//                     ],
//                   ),
//                   Column(
//                     children: [
//                       GestureDetector(
//                         onTap: (){
//                           Navigator.push(context, MaterialPageRoute(builder: (context)=>sugaryjapan3()));
//                         },
//
//                         child: Card(
//                           elevation: 6,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(10)
//                           ),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(10),
//                             child: Image.asset('assets2/images2/s.jpg',height: 200,width: 150,fit: BoxFit.cover,),
//                           ),
//                         ),
//                       ),
//                       Text('Sugary Food',style: TextStyle(color: Colors.green.shade800,fontWeight: FontWeight.normal,fontSize: 20),)
//                     ],
//                   ),
//
//                 ],
//               ),
//             ),
//             Container(
//               width: double.infinity,
//               padding: EdgeInsets.all(10),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   Column(
//                     children: [
//                       GestureDetector(
//                         onTap: (){
//                           Navigator.push(context, MaterialPageRoute(builder: (context)=>processedjapan()));
//                         },
//
//                         child: Card(
//                           elevation: 6,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(10)
//                           ),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(10),
//                             child: Image.asset('assets2/images2/butter.jpg',height: 200,width: 150,fit: BoxFit.cover,),
//                           ),
//                         ),
//                       ),
//                       Text('Processed Food',style: TextStyle(color: Colors.green.shade800,fontWeight: FontWeight.normal,fontSize: 20),)
//                     ],
//                   ),
//                   Column(
//                     children: [
//                       GestureDetector(
//                         onTap: (){
//                           Navigator.push(context, MaterialPageRoute(builder: (context)=>japanalcohol()));
//                         },
//
//                         child: Card(
//                           elevation: 6,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(10)
//                           ),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(10),
//                             child: Image.asset('assets2/images2/alcohol.jpg',height: 200,width: 150,fit: BoxFit.cover,),
//                           ),
//                         ),
//                       ),
//                       Text('Alcohol',style: TextStyle(color: Colors.green.shade800,fontWeight: FontWeight.normal,fontSize: 20),),
//                     ],
//                   ),
//
//                 ],
//               ),
//             ),
//             Column(
//               children: [
//                 Text('DIET PLAN',style: TextStyle(fontSize: 32,color: Colors.green.shade800,fontWeight: FontWeight.bold),),
//                 Container(
//
//
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                       children: [
//                         Column(
//                           children: [
//                             GestureDetector(
//                               onTap: (){
//                                 Navigator.push(context, MaterialPageRoute(builder: (context)=>mondaydiabetes()));
//
//                               },
//                               child: Card(
//                                 elevation: 4,
//                                 shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(10)
//                                 ),
//                                 child: ClipRRect(
//                                   borderRadius: BorderRadius.circular(10),
//                                   child: Image.asset('assets2/images2/idli.jpg',height: 200,width: 150,fit: BoxFit.cover,),
//                                 ),
//                               ),
//                             ),
//                             Text('Monday',style: TextStyle(color: Colors.green.shade800,fontWeight: FontWeight.normal,fontSize: 20),),
//                           ],
//                         ),
//                         Column(
//                           children: [
//                             GestureDetector(
//                               onTap: (){
//                                 Navigator.push(context, MaterialPageRoute(builder: (context)=>tuesdaydiabetes()));
//
//                               },
//                               child: Card(
//                                 elevation: 4,
//                                 shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(10)
//                                 ),
//                                 child: ClipRRect(
//                                   borderRadius: BorderRadius.circular(10),
//                                   child: Image.asset('assets2/images2/salad.jpeg',height: 200,width: 150,fit: BoxFit.cover,),
//                                 ),
//                               ),
//                             ),
//                             Text('Tuesday',style: TextStyle(color: Colors.green.shade800,fontWeight: FontWeight.normal,fontSize: 20),),
//
//                           ],
//                         ),
//
//                       ],
//                     )
//                 ),
//                 Container(
//
//
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                       children: [
//                         Column(
//                           children: [
//                             GestureDetector(
//                               onTap: (){
//                                 Navigator.push(context, MaterialPageRoute(builder: (context)=>wednesday()));
//
//                               },
//                               child: Card(
//                                 elevation: 4,
//                                 shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(10)
//                                 ),
//                                 child: ClipRRect(
//                                   borderRadius: BorderRadius.circular(10),
//                                   child: Image.asset('assets2/images2/chole.jpeg',height: 200,width: 150,fit: BoxFit.cover,),
//                                 ),
//                               ),
//                             ),
//                             Text('wednesday',style: TextStyle(color: Colors.green.shade800,fontWeight: FontWeight.normal,fontSize: 20),),
//                           ],
//                         ),
//                         Column(
//                           children: [
//                             GestureDetector(
//                               onTap: (){
//                                 Navigator.push(context, MaterialPageRoute(builder: (context)=>thursdayk()));
//
//                               },
//                               child: Card(
//                                 elevation: 4,
//                                 shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(10)
//                                 ),
//                                 child: ClipRRect(
//                                   borderRadius: BorderRadius.circular(10),
//                                   child: Image.asset('assets2/images2/plate.jpeg',height: 200,width: 150,fit: BoxFit.cover,),
//                                 ),
//                               ),
//                             ),
//                             Text('Thursday',style: TextStyle(color: Colors.green.shade800,fontWeight: FontWeight.normal,fontSize: 20),),
//                           ],
//                         ),
//
//                       ],
//                     )
//                 ),
//                 Container(
//
//
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                       children: [
//                         Column(
//                           children: [
//                             GestureDetector(
//                               onTap: (){
//                                 Navigator.push(context, MaterialPageRoute(builder: (context)=>friday()));
//
//                               },
//                               child: Card(
//                                 elevation: 4,
//                                 shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(10)
//                                 ),
//                                 child: ClipRRect(
//                                   borderRadius: BorderRadius.circular(10),
//                                   child: Image.asset('assets2/images2/sarso.jpeg',height: 200,width: 150,fit: BoxFit.cover,),
//                                 ),
//                               ),
//                             ),
//                             Text('Friday',style: TextStyle(color: Colors.green.shade800,fontWeight: FontWeight.normal,fontSize: 20),),
//                           ],
//                         ),
//                         Column(
//                           children: [
//                             GestureDetector(
//                               onTap: (){
//                                 Navigator.push(context, MaterialPageRoute(builder: (context)=>saturday()));
//
//                               },
//                               child: Card(
//                                 elevation: 4,
//                                 shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(10)
//                                 ),
//                                 child: ClipRRect(
//                                   borderRadius: BorderRadius.circular(10),
//                                   child: Image.asset('assets2/images2/dal.jpeg',height: 200,width: 150,fit: BoxFit.cover,),
//                                 ),
//                               ),
//                             ),
//                             Text('Saturday',style: TextStyle(color: Colors.green.shade800,fontWeight: FontWeight.normal,fontSize: 20),),
//                           ],
//                         ),
//
//                       ],
//                     )
//                 ),
//               ],
//             ),
//           ]
//
//       )
//       ),
//     );
//   }
// }
//


import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:recepie_app/artificialthai.dart';
import 'package:recepie_app/carbschina.dart';
import 'package:recepie_app/chinaalcohol.dart';
import 'package:recepie_app/chinacarbs2.dart';
import 'package:recepie_app/chinadiabetes.dart';
import 'package:recepie_app/chinafatty2.dart';
import 'package:recepie_app/chinajunk.dart';
import 'package:recepie_app/chinaprocess2.dart';
import 'package:recepie_app/croc.dart';
import 'package:recepie_app/dairychinapcos.dart';
import 'package:recepie_app/deepfriedjapan.dart';
import 'package:recepie_app/fridaychinagut.dart';
import 'package:recepie_app/glutenchina.dart';
import 'package:recepie_app/highgichina.dart';
import 'package:recepie_app/highgijapan.dart';
import 'package:recepie_app/japanalcohol.dart';
import 'package:recepie_app/japanhighgi2.dart';
import 'package:recepie_app/mondaychinagut.dart';
import 'package:recepie_app/processedjapan.dart';
import 'package:recepie_app/saturdaychinagut.dart';
import 'package:recepie_app/sodiumjapan.dart';
import 'package:recepie_app/sugardiabetesjapan.dart';
import 'package:recepie_app/sugaryjapan.dart';
import 'package:recepie_app/tuesdaygutchina.dart';
import 'package:recepie_app/thursdaychinagut.dart';
import 'package:recepie_app/wednesdaychinagut.dart';

class japandiabetes extends StatefulWidget {
  const japandiabetes({super.key});

  @override
  State<japandiabetes> createState() => _japandiabetesState();
}

class _japandiabetesState extends State<japandiabetes> {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    // Responsive values (same style as ChinaDiabetes)
    final imageHeight = screenHeight * 0.25;
    final imageWidth = screenWidth * 0.35;
    final cardRadius = screenWidth * 0.025;

    final horizontalPadding = screenWidth * 0.06;
    final verticalPadding = screenHeight * 0.015;

    final titleFontSize = screenWidth * 0.07;
    final subtitleFontSize = screenWidth * 0.05;
    final textFontSize = screenWidth * 0.045;

    return Scaffold(
        appBar: AppBar(
          title: Text(
            'Diabetes',
            style: TextStyle(
                fontSize: titleFontSize,
                color: Colors.green.shade800,
                fontWeight: FontWeight.bold),
          ),
        ),
        body: SingleChildScrollView(
            child: Column(children: [
              SizedBox(height: verticalPadding),
              Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: EdgeInsets.only(left: horizontalPadding),
                    child: Text('Food categories To Avoid',
                        style: TextStyle(
                            fontSize: subtitleFontSize,
                            color: Colors.green.shade800)),
                  )),

              StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance.collection('japandiabetes').snapshots(),
                builder:(context,snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                    return const Center(child: Text("No data found"));
                  }

                  final data = snapshot.data!.docs;

                  return GridView.builder(
                    shrinkWrap: true,
                    // 🔥 important inside scroll
                    physics: NeverScrollableScrollPhysics(),
                    // 🔥 disable inner scroll
                    padding: EdgeInsets.all(horizontalPadding),

                    itemCount: data.length,

                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 20,
                      childAspectRatio: 0.62,
                    ),

                    itemBuilder: (context, index) {
                      final item = data[index];

                      return Column(
                        children: [
                          GestureDetector(
                            onTap: () {
                              final route = item['route'];

                              if (route == 'High GI') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => japanhighgi3()),
                                );
                              } else if (route == 'Sugary Food') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => highgijapan12()),
                                );
                              } else if (route == 'Processed Food') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => processedjapan()),
                                );
                              } else if (route == 'Alcohol') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => japanalcohol()),
                                );
                              }
                            },

                            child: Card(
                              elevation: 6,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                    cardRadius),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(
                                    cardRadius),
                                child: Image.asset(
                                  item['image'],
                                  height: imageHeight,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),

                          SizedBox(height: screenHeight * 0.01),

                          Text(
                            item['name'],
                            style: TextStyle(
                              fontSize: textFontSize, // 🔥 fixed
                              color: Colors.green.shade800,
                            ),
                          ),
                        ],
                      );
                    },
                  );
                },
              ),


            ]
            )
        )
    );
  }
}



