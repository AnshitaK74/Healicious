// import 'package:flutter/material.dart';
// import 'package:recepie_app/chinafast.dart';
// import 'package:recepie_app/chinafried.dart';
// import 'package:recepie_app/chinasodium.dart';
// import 'package:recepie_app/fridaychin.dart';
// import 'package:recepie_app/monday%20china%20obese.dart';
// import 'package:recepie_app/saturadaychin.dart';
// import 'package:recepie_app/sugarchina.dart';
// import 'package:recepie_app/sugarychina.dart';
// import 'package:recepie_app/thursdaychin.dart';
// import 'package:recepie_app/tuesdaychindiet.dart';
// import 'package:recepie_app/wednesdaychin.dart';
//
// class chinaobeseavoidd extends StatefulWidget {
//   const chinaobeseavoidd({super.key});
//
//   @override
//   State<chinaobeseavoidd> createState() => _chinaobeseavoiddState();
// }
//
// class _chinaobeseavoiddState extends State<chinaobeseavoidd> {
//   @override
//   Widget build(BuildContext context) {
//     final screenWidth = MediaQuery.of(context).size.width;
//     final screenHeight = MediaQuery.of(context).size.height;
//
//     // Responsive values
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
//       appBar: AppBar(
//         title: Text(
//           'Obesity',
//           style: TextStyle(
//             fontSize: titleFontSize,
//             color: Colors.green.shade800,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//       ),
//
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             SizedBox(height: verticalPadding),
//             Padding(
//               padding: EdgeInsets.only(left: horizontalPadding),
//               child: Align(
//                 alignment: Alignment.centerLeft,
//                 child: Text(
//                   'Food categories To Avoid',
//                   style: TextStyle(
//                     fontSize: subtitleFontSize,
//                     color: Colors.green.shade800,
//                   ),
//                 ),
//               ),
//             ),
//
//             // Row 1
//             Container(
//               width: double.infinity,
//               padding: EdgeInsets.all(horizontalPadding),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   Column(
//                     children: [
//                       GestureDetector(
//                         onTap: (){
//                           Navigator.push(context, MaterialPageRoute(builder: (context)=>sugarychina()));
//                         },
//                         child: Card(
//                           elevation: 6,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(cardRadius)
//                           ),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(cardRadius),
//                             child: Image.asset(
//                               'assets16/images16/21.jpeg',
//                               height: imageHeight, width: imageWidth, fit: BoxFit.cover,
//                             ),
//                           ),
//                         ),
//                       ),
//                       Text('Sugary Beverages',
//                           style: TextStyle(fontSize: textFontSize, color: Colors.green.shade800))
//                     ],
//                   ),
//                   Column(
//                     children: [
//                       GestureDetector(
//                         onTap: (){
//                           Navigator.push(context, MaterialPageRoute(builder: (context)=>chinafried()));
//                         },
//                         child: Card(
//                           elevation: 6,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(cardRadius)
//                           ),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(cardRadius),
//                             child: Image.asset(
//                               'assets16/images16/22.jpeg',
//                               height: imageHeight, width: imageWidth, fit: BoxFit.cover,
//                             ),
//                           ),
//                         ),
//                       ),
//                       Text('Fried Foods',
//                           style: TextStyle(fontSize: textFontSize, color: Colors.green.shade800))
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//
//             // Row 2
//             Container(
//               width: double.infinity,
//               padding: EdgeInsets.all(horizontalPadding),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   Column(
//                     children: [
//                       GestureDetector(
//                         onTap: (){
//                           Navigator.push(context, MaterialPageRoute(builder: (context)=>chinafast()));
//                         },
//                         child: Card(
//                           elevation: 6,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(cardRadius)
//                           ),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(cardRadius),
//                             child: Image.asset(
//                               'assets16/images16/23.jpeg',
//                               height: imageHeight, width: imageWidth, fit: BoxFit.cover,
//                             ),
//                           ),
//                         ),
//                       ),
//                       Text('Fast Food',
//                           style: TextStyle(fontSize: textFontSize, color: Colors.green.shade800))
//                     ],
//                   ),
//                   Column(
//                     children: [
//                       GestureDetector(
//                         onTap: (){
//                           Navigator.push(context, MaterialPageRoute(builder: (context)=>chinasodium()));
//                         },
//                         child: Card(
//                           elevation: 6,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(cardRadius)
//                           ),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(cardRadius),
//                             child: Image.asset(
//                               'assets16/images16/24.jpeg',
//                               height: imageHeight, width: imageWidth, fit: BoxFit.cover,
//                             ),
//                           ),
//                         ),
//                       ),
//                       Text('High Sodium',
//                           style: TextStyle(fontSize: textFontSize, color: Colors.green.shade800)),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//
//             // Diet Plan Title
//             Text(
//               'DIET PLAN',
//               style: TextStyle(
//                 fontSize: titleFontSize,
//                 color: Colors.green.shade800,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//
//             // Monday & Tuesday
//             Container(
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   Column(
//                     children: [
//                       GestureDetector(
//                         onTap: (){
//                           Navigator.push(context, MaterialPageRoute(builder: (context)=>mondayChinDiet()));
//                         },
//                         child: Card(
//                           elevation: 4,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(cardRadius)
//                           ),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(cardRadius),
//                             child: Image.asset(
//                               'assets16/images16/25.jpeg',
//                               height: imageHeight, width: imageWidth, fit: BoxFit.cover,
//                             ),
//                           ),
//                         ),
//                       ),
//                       Text('Monday',style: TextStyle(fontSize: textFontSize,color: Colors.green.shade800)),
//                     ],
//                   ),
//                   Column(
//                     children: [
//                       GestureDetector(
//                         onTap: (){
//                           Navigator.push(context, MaterialPageRoute(builder: (context)=>tuesdayChinDiet()));
//                         },
//                         child: Card(
//                           elevation: 4,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(cardRadius)
//                           ),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(cardRadius),
//                             child: Image.asset(
//                               'assets16/images16/26.jpeg',
//                               height: imageHeight, width: imageWidth, fit: BoxFit.cover,
//                             ),
//                           ),
//                         ),
//                       ),
//                       Text('Tuesday',style: TextStyle(fontSize: textFontSize,color: Colors.green.shade800)),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//
//             // Wednesday & Thursday
//             Container(
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   Column(
//                     children: [
//                       GestureDetector(
//                         onTap: (){
//                           Navigator.push(context, MaterialPageRoute(builder: (context)=>wednesdayChinDiet()));
//                         },
//                         child: Card(
//                           elevation: 4,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(cardRadius)
//                           ),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(cardRadius),
//                             child: Image.asset(
//                               'assets16/images16/27.jpeg',
//                               height: imageHeight, width: imageWidth, fit: BoxFit.cover,
//                             ),
//                           ),
//                         ),
//                       ),
//                       Text('Wednesday',style: TextStyle(fontSize: textFontSize,color: Colors.green.shade800)),
//                     ],
//                   ),
//                   Column(
//                     children: [
//                       GestureDetector(
//                         onTap: (){
//                           Navigator.push(context, MaterialPageRoute(builder: (context)=>thursdayChinDiet()));
//                         },
//                         child: Card(
//                           elevation: 4,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(cardRadius)
//                           ),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(cardRadius),
//                             child: Image.asset(
//                               'assets16/images16/28.jpeg',
//                               height: imageHeight, width: imageWidth, fit: BoxFit.cover,
//                             ),
//                           ),
//                         ),
//                       ),
//                       Text('Thursday',style: TextStyle(fontSize: textFontSize,color: Colors.green.shade800)),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//
//             // Friday & Saturday
//             Container(
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   Column(
//                     children: [
//                       GestureDetector(
//                         onTap: (){
//                           Navigator.push(context, MaterialPageRoute(builder: (context)=>fridayChinDiet()));
//                         },
//                         child: Card(
//                           elevation: 4,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(cardRadius)
//                           ),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(cardRadius),
//                             child: Image.asset(
//                               'assets16/images16/29.jpeg',
//                               height: imageHeight, width: imageWidth, fit: BoxFit.cover,
//                             ),
//                           ),
//                         ),
//                       ),
//                       Text('Friday',style: TextStyle(fontSize: textFontSize,color: Colors.green.shade800)),
//                     ],
//                   ),
//                   Column(
//                     children: [
//                       GestureDetector(
//                         onTap: (){
//                           Navigator.push(context, MaterialPageRoute(builder: (context)=>saturdayChinDiet()));
//                         },
//                         child: Card(
//                           elevation: 4,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(cardRadius)
//                           ),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(cardRadius),
//                             child: Image.asset(
//                               'assets16/images16/30.jpeg',
//                               height: imageHeight, width: imageWidth, fit: BoxFit.cover,
//                             ),
//                           ),
//                         ),
//                       ),
//                       Text('Saturday',style: TextStyle(fontSize: textFontSize,color: Colors.green.shade800)),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:recepie_app/carbschina.dart';
import 'package:recepie_app/chinaalcohol.dart';
import 'package:recepie_app/chinacarbs2.dart';
import 'package:recepie_app/chinadiabetes.dart';
import 'package:recepie_app/chinafast.dart';
import 'package:recepie_app/chinafatty2.dart';
import 'package:recepie_app/chinafried.dart';
import 'package:recepie_app/chinajunk.dart';
import 'package:recepie_app/chinaprocess2.dart';
import 'package:recepie_app/chinasodium.dart';
import 'package:recepie_app/croc.dart';
import 'package:recepie_app/dairychinapcos.dart';
import 'package:recepie_app/fridaychin.dart';
import 'package:recepie_app/fridaychinagut.dart';
import 'package:recepie_app/glutenchina.dart';
import 'package:recepie_app/high.dart';
import 'package:recepie_app/highgichina.dart';
import 'package:recepie_app/justchina.dart';
import 'package:recepie_app/monday%20china%20obese.dart';
import 'package:recepie_app/mondaychinagut.dart';
import 'package:recepie_app/saturadaychin.dart';
import 'package:recepie_app/saturdaychinagut.dart';
import 'package:recepie_app/sugarychina.dart';
import 'package:recepie_app/thursdaychin.dart';
import 'package:recepie_app/tuesdaychindiet.dart';
import 'package:recepie_app/tuesdaygutchina.dart';
import 'package:recepie_app/thursdaychinagut.dart';
import 'package:recepie_app/wednesdaychin.dart';
import 'package:recepie_app/wednesdaychinagut.dart';

class chinaobeseavoidd extends StatefulWidget {
  const chinaobeseavoidd({super.key});

  @override
  State<chinaobeseavoidd> createState() => _chinaobeseavoiddState();
}

class _chinaobeseavoiddState extends State<chinaobeseavoidd> {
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
            'Obesity',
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
                stream: FirebaseFirestore.instance.collection('chinaobesity').snapshots(),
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

                              if (route == 'Sugary Beverages') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => sugarychina()),
                                );
                              } else if (route == 'Fried Foods') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => chinafried()),
                                );
                              } else if (route == 'Fast Food') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => chinafast()),
                                );
                              } else if (route == 'High Sodium') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => chinasodium()),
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

              SizedBox(height: verticalPadding * 2),

              // SECTION 2: WEEKLY DIET PLAN (MONDAY - SATURDAY)
              Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: EdgeInsets.only(left: horizontalPadding),
                  child: Text(
                    'Weekly Diet Plan',
                    style: TextStyle(
                      fontSize: subtitleFontSize,
                      color: Colors.green.shade800,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance.collection('chinaobesitydietplan').orderBy('index').snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                    return const Center(child: Text("No diet plan data found"));
                  }

                  final dietData = snapshot.data!.docs;

                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.all(horizontalPadding),
                    itemCount: dietData.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 20,
                      childAspectRatio: 0.62,
                    ),
                    itemBuilder: (context, index) {
                      final item = dietData[index];

                      return Column(
                        children: [
                          GestureDetector(
                            onTap: () {
                              final route = item['route'];

                              if (route == 'Monday') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const mondayChinDiet()),
                                );
                              } else if (route == 'Tuesday') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const tuesdayChinDiet()),
                                );
                              } else if (route == 'Wednesday') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const wednesdayChinDiet()),
                                );
                              } else if (route == 'Thursday') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const thursdayChinDiet()),
                                );
                              } else if (route == 'Friday') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const fridayChinDiet()),
                                );
                              } else if (route == 'Saturday') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const saturdayChinDiet()),
                                );
                              }
                            },
                            child: Card(
                              elevation: 6,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(cardRadius),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(cardRadius),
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
                              fontSize: textFontSize,
                              color: Colors.green.shade800,
                            ),
                          ),
                        ],
                      );
                    },
                  );
                },
              ),

              SizedBox(height: verticalPadding * 2),




            ]
            )
        )
    );
  }
}




