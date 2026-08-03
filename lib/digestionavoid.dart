import 'package:flutter/material.dart';
import 'package:recepie_app/artificial.dart';
import 'package:recepie_app/carbonated.dart';
import 'package:recepie_app/fattydigestion.dart';
import 'package:recepie_app/fridayindia.dart';
import 'package:recepie_app/frieddigestion.dart';
import 'package:recepie_app/indiangutsodium.dart';
import 'package:recepie_app/mondayindiagut.dart';
import 'package:recepie_app/mondayindiangut.dart';
import 'package:recepie_app/only%20wednesday.dart';
import 'package:recepie_app/onlyfridya.dart';
import 'package:recepie_app/onlysaturday.dart';
import 'package:recepie_app/onlythursday.dart';
import 'package:recepie_app/saturdayindia.dart';
import 'package:recepie_app/thursdayindia.dart';
import 'package:recepie_app/tuesdayindiagut.dart';
import 'package:recepie_app/tuesdayindiangut.dart';
import 'package:recepie_app/wednesdaygutindia.dart';

class digestionavoid extends StatefulWidget {
  const digestionavoid({super.key});

  @override
  State<digestionavoid> createState() => _digestionavoidState();
}

class _digestionavoidState extends State<digestionavoid> {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
        appBar: AppBar(

          title: Text('Gut Problem', style: TextStyle( fontSize: screenWidth * 0.08,
              color: Colors.green.shade800,
              fontWeight: FontWeight.bold,)),),


        body: SingleChildScrollView(child: Column(
            children: [
              SizedBox(height: screenHeight * 0.018),
              Align(
                alignment: Alignment.centerLeft,
                child: Padding( padding: EdgeInsets.only(left: screenWidth * 0.06),
                  child: Text('Food categories To Avoid', style: TextStyle(
                      fontSize: screenWidth * 0.05, color: Colors.green.shade800),),
                ),
              ),
              SizedBox(height: screenHeight * 0.025),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(screenWidth * 0.025),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Column(
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.push(context, MaterialPageRoute(
                                builder: (context) => fattydigestion()));
                          },

                          child: Card(
                            elevation: 6,
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                BorderRadius.circular(screenWidth * 0.025),
                            ),
                            child: ClipRRect(
                              borderRadius:
                              BorderRadius.circular(screenWidth * 0.025),
                              child: Image.asset(
                                'assets2/images2/paazta.jpeg',height: screenHeight * 0.25,
                                width: screenWidth * 0.35,
                                fit: BoxFit.cover,),
                            ),
                          ),
                        ),
                        Text('High GI', style: TextStyle(
                            fontSize: screenWidth * 0.04, color: Colors.green.shade800))
                      ],
                    ),
                    Column(
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.push(context, MaterialPageRoute(
                                builder: (context) => carbonated()));
                          },

                          child: Card(
                            elevation: 6,
                            shape: RoundedRectangleBorder(
                                borderRadius:
                                BorderRadius.circular(screenWidth * 0.025),
                            ),
                            child: ClipRRect(
                              borderRadius:  BorderRadius.circular(screenWidth * 0.025),
                              child: Image.asset(
                                'assets3/imgaes4/al.webp',  height: screenHeight * 0.25,
                                width: screenWidth * 0.35,
                                fit: BoxFit.cover,),
                            ),
                          ),
                        ),
                        Text('Carbonated beverages', style: TextStyle(
                            fontSize: screenWidth * 0.04, color: Colors.green.shade800))
                      ],
                    ),

                  ],
                ),
              ),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(screenWidth * 0.025),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Column(
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.push(context, MaterialPageRoute(
                                builder: (context) => HighSodiumFoods6()));
                          },

                          child: Card(
                            elevation: 6,
                            shape: RoundedRectangleBorder(
                                borderRadius:       BorderRadius.circular(screenWidth * 0.025),
                            ),
                            child: ClipRRect(
                              borderRadius:   BorderRadius.circular(screenWidth * 0.025),
                              child: Image.asset(
                                'assets20/images20/nacl.jpeg',    height: screenHeight * 0.25,
                                width: screenWidth * 0.35,
                                fit: BoxFit.cover,),
                            ),
                          ),
                        ),
                        Text('High Sodium', style: TextStyle(
                            fontSize: screenWidth * 0.04, color: Colors.green.shade800))
                      ],
                    ),
                    Column(
                      children: [
                        GestureDetector(
                          onTap: () {
                            Navigator.push(context, MaterialPageRoute(
                                builder: (context) => frieddigestion()));
                          },

                          child: Card(
                            elevation: 6,
                            shape: RoundedRectangleBorder(
                                borderRadius:  BorderRadius.circular(screenWidth * 0.025),
                            ),
                            child: ClipRRect(
                              borderRadius:  BorderRadius.circular(screenWidth * 0.025),
                              child: Image.asset(
                                'assets3/imgaes4/cook.jpg', height: screenHeight * 0.25,
                                width: screenWidth * 0.35,
                                fit: BoxFit.cover,),
                            ),
                          ),
                        ),
                        Text('Fried Food', style: TextStyle(
                            fontSize: screenWidth * 0.04, color: Colors.green.shade800)),
                      ],
                    ),

                  ],
                ),
              ),
              Column(
                children: [
                  Text('DIET PLAN', style: TextStyle( fontSize: screenWidth * 0.08,
                      color: Colors.green.shade800,
                      fontWeight: FontWeight.bold),),
                  Container(


                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Column(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  Navigator.push(context, MaterialPageRoute(
                                      builder: (context) => mondayindiagut()));
                                },
                                child: Card(
                                  elevation: 4,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(
                                          screenWidth * 0.025)
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(
                                        screenWidth * 0.025),
                                    child: Image.asset(
                                      'assets5/images5/eggroll.jpeg',
                                      height: screenHeight * 0.25,
                                      width: screenWidth * 0.35,
                                      fit: BoxFit.cover,),
                                  ),
                                ),
                              ),
                              Text('Monday',style: TextStyle(
                                  fontSize: screenWidth * 0.04,
                                  color: Colors.green.shade800)),
                            ],
                          ),
                          Column(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  Navigator.push(context, MaterialPageRoute(
                                      builder: (context) => wednesdaygutindianr()));
                                },
                                child: Card(
                                  elevation: 4,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10)
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(10),
                                    child: Image.asset(
                                      'assets5/images5/matcha.webp',
                                      height: screenHeight * 0.25,
                                      width: screenWidth * 0.35,
                                      fit: BoxFit.cover,),
                                  ),
                                ),
                              ),
                              Text('Tuesday', style: TextStyle(
                                  fontSize: screenWidth * 0.04,
                                  color: Colors.green.shade800)),

                            ],
                          ),

                        ],
                      )
                  ),
                  Container(


                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Column(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  Navigator.push(context, MaterialPageRoute(
                                      builder: (context) =>
                                          wednesdaygutindianrr()));
                                },
                                child: Card(
                                  elevation: 4,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10)
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(10),
                                    child: Image.asset(
                                      'assets5/images5/edamame.jpg',
                                      height: screenHeight * 0.25,
                                      width: screenWidth * 0.35,
                                      fit: BoxFit.cover,),
                                  ),
                                ),
                              ),
                              Text('wednesday',style: TextStyle(
                                  fontSize: screenWidth * 0.04,
                                  color: Colors.green.shade800)),
                            ],
                          ),
                          Column(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  Navigator.push(context, MaterialPageRoute(
                                      builder: (context) =>
                                          thursdaygutindianr()));
                                },
                                child: Card(
                                  elevation: 4,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10)
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(10),
                                    child: Image.asset(
                                      'assets5/images5/choy.jpeg',height: screenHeight * 0.25,
                                      width: screenWidth * 0.35,
                                      fit: BoxFit.cover,),
                                  ),
                                ),
                              ),
                              Text('Thursday',style: TextStyle(
                                  fontSize: screenWidth * 0.04,
                                  color: Colors.green.shade800)),
                            ],
                          ),

                        ],
                      )
                  ),
                  Container(


                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Column(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  Navigator.push(context, MaterialPageRoute(
                                      builder: (context) => wednesdaygutindianrrr()));
                                },
                                child: Card(
                                  elevation: 4,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10)
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(10),
                                    child: Image.asset(
                                      'assets5/images5/anko.jpeg', height: screenHeight * 0.25,
                                      width: screenWidth * 0.35,
                                      fit: BoxFit.cover,),
                                  ),
                                ),
                              ),
                              Text('Friday', style: TextStyle(
                                  fontSize: screenWidth * 0.04,
                                  color: Colors.green.shade800)),
                            ],
                          ),
                          Column(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  Navigator.push(context, MaterialPageRoute(
                                      builder: (context) =>
                                          saturdaygutindiand()));
                                },
                                child: Card(
                                  elevation: 4,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10)
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(10),
                                    child: Image.asset(
                                      'assets5/images5/boil.jpg', height: screenHeight * 0.25,
                                      width: screenWidth * 0.35,
                                      fit: BoxFit.cover,),
                                  ),
                                ),
                              ),
                              Text('Saturday', style: TextStyle(
                                  fontSize: screenWidth * 0.04,
                                  color: Colors.green.shade800)),
                            ],
                          ),

                        ],
                      )
                  ),
                ],
              ),
            ]

        )
        )
    );
  }
}




// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:recepie_app/bread4.dart';
// import 'package:recepie_app/carbs%20second.dart';
// import 'package:recepie_app/carbs.dart';
// import 'package:recepie_app/carbschina.dart';
// import 'package:recepie_app/chinaalcohol.dart';
// import 'package:recepie_app/chinacarbs2.dart';
// import 'package:recepie_app/chinadiabetes.dart';
// import 'package:recepie_app/chinafatty2.dart';
// import 'package:recepie_app/chinajunk.dart';
// import 'package:recepie_app/chinaprocess2.dart';
// import 'package:recepie_app/croc.dart';
// import 'package:recepie_app/dairychinapcos.dart';
// import 'package:recepie_app/dairypcos.dart';
// import 'package:recepie_app/deepfriedjapan.dart';
// import 'package:recepie_app/fridaychinagut.dart';
// import 'package:recepie_app/fried%20food%20obesity.dart';
// import 'package:recepie_app/glutenchina.dart';
// import 'package:recepie_app/highgi.dart';
// import 'package:recepie_app/highgichina.dart';
// import 'package:recepie_app/highgijapan.dart';
// import 'package:recepie_app/indian%20samosa.dart';
// import 'package:recepie_app/indianpoori.dart';
// import 'package:recepie_app/indiarice.dart';
// import 'package:recepie_app/junkfoodpcos3.dart';
// import 'package:recepie_app/kachori44.dart';
// import 'package:recepie_app/limca.dart';
// import 'package:recepie_app/maaza.dart';
// import 'package:recepie_app/maidaobese.dart';
// import 'package:recepie_app/mondaychinagut.dart';
// import 'package:recepie_app/pakoda4.dart';
// import 'package:recepie_app/poha.dart';
// import 'package:recepie_app/processed.dart';
// import 'package:recepie_app/saturdaychinagut.dart';
// import 'package:recepie_app/sodiumjapan.dart';
// import 'package:recepie_app/sprite.dart';
// import 'package:recepie_app/sugaryfood.dart';
// import 'package:recepie_app/sugaryjapan.dart';
// import 'package:recepie_app/thumpsup.dart';
// import 'package:recepie_app/tuesdaygutchina.dart';
// import 'package:recepie_app/thursdaychinagut.dart';
// import 'package:recepie_app/wednesdaychinagut.dart';
//
// class digestionavoid extends StatefulWidget {
//   const digestionavoid({super.key});
//
//   @override
//   State<digestionavoid> createState() => _digestionavoidState();
// }
//
// class _digestionavoidState extends State<digestionavoid> {
//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     final screenHeight = MediaQuery.of(context).size.height;
//
//     // Responsive values (same style as ChinaDiabetes)
//     final imageHeight = screenHeight * 0.25;
//     final imageWidth = screenWidth * 0.35;
//     final cardRadius = screenWidth * 0.025;
//
//     final horizontalPadding = screenWidth * 0.06;
//     final verticalPadding = screenHeight * 0.015;
//
//     final titleFontSize = screenWidth * 0.07;
//     final subtitleFontSize = screenWidth * 0.05;
//     final textFontSize = screenWidth * 0.045;
//
//     return Scaffold(
//         appBar: AppBar(
//           title: Text(
//             'Gut',
//             style: TextStyle(
//                 fontSize: titleFontSize,
//                 color: Colors.green.shade800,
//                 fontWeight: FontWeight.bold),
//           ),
//         ),
//         body: SingleChildScrollView(
//             child: Column(children: [
//               SizedBox(height: verticalPadding),
//               Align(
//                   alignment: Alignment.centerLeft,
//                   child: Padding(
//                     padding: EdgeInsets.only(left: horizontalPadding),
//                     child: Text('Foods To Avoid',
//                         style: TextStyle(
//                             fontSize: subtitleFontSize,
//                             color: Colors.green.shade800)),
//                   )),
//
//               StreamBuilder<QuerySnapshot>(
//                 stream: FirebaseFirestore.instance.collection('indiadiabetesfriedfood').snapshots(),
//                 builder:(context,snapshot) {
//                   if (snapshot.connectionState == ConnectionState.waiting) {
//                     return const Center(child: CircularProgressIndicator());
//                   }
//
//                   if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
//                     return const Center(child: Text("No data found"));
//                   }
//
//                   final data = snapshot.data!.docs;
//
//                   return GridView.builder(
//                     shrinkWrap: true,
//                     // 🔥 important inside scroll
//                     physics: NeverScrollableScrollPhysics(),
//                     // 🔥 disable inner scroll
//                     padding: EdgeInsets.all(horizontalPadding),
//
//                     itemCount: data.length,
//
//                     gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                       crossAxisCount: 2,
//                       crossAxisSpacing: 10,
//                       mainAxisSpacing: 20,
//                       childAspectRatio: 0.62,
//                     ),
//
//                     itemBuilder: (context, index) {
//                       final item = data[index];
//
//                       return Column(
//                         children: [
//                           GestureDetector(
//                             onTap: () {
//                               final route = item['route'];
//
//                               if (route == 'Samosa') {
//                                 Navigator.push(
//                                   context,
//                                   MaterialPageRoute(
//                                       builder: (_) => SamosaInfo111()),
//                                 );
//                               } else if (route == 'Pakoda') {
//                                 Navigator.push(
//                                   context,
//                                   MaterialPageRoute(
//                                       builder: (_) => PakodaInfo333()),
//                                 );
//                               } else if (route == 'Kachori') {
//                                 Navigator.push(
//                                   context,
//                                   MaterialPageRoute(
//                                       builder: (_) =>KachoriInfo555()),
//                                 );
//                               } else if (route == 'Poori') {
//                                 Navigator.push(
//                                   context,
//                                   MaterialPageRoute(builder: (_) => PooriInfo00()),
//                                 );
//                               }
//                             },
//
//                             child: Card(
//                               elevation: 6,
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(
//                                     cardRadius),
//                               ),
//                               child: ClipRRect(
//                                 borderRadius: BorderRadius.circular(
//                                     cardRadius),
//                                 child: Image.asset(
//                                   item['image'],
//                                   height: imageHeight,
//                                   width: double.infinity,
//                                   fit: BoxFit.cover,
//                                 ),
//                               ),
//                             ),
//                           ),
//
//                           SizedBox(height: screenHeight * 0.01),
//
//                           Text(
//                             item['name'],
//                             style: TextStyle(
//                               fontSize: textFontSize, // 🔥 fixed
//                               color: Colors.green.shade800,
//                             ),
//                           ),
//                         ],
//                       );
//                     },
//                   );
//                 },
//               ),
//
//
//             ]
//             )
//         )
//     );
//   }
// }
//
//
//
//
//
//
