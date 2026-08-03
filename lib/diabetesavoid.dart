// import 'package:flutter/material.dart';
// import 'package:recepie_app/alcohol.dart';
// import 'package:recepie_app/fridayjapan.dart';
// import 'package:recepie_app/highgijapan.dart';
// import 'package:recepie_app/highgijapandiabetes.dart';
// import 'package:recepie_app/japanhighgi2.dart';
// import 'package:recepie_app/japansugardiabetes.dart';
// import 'package:recepie_app/mondaydiabetesjapan.dart';
// import 'package:recepie_app/procesjapan11.dart';
// import 'package:recepie_app/saturdaydiabetes.dart';
// import 'package:recepie_app/sugardiabetesjapan.dart';
// import 'package:recepie_app/tuesdaydiabetes.dart';
//
//
// import 'package:recepie_app/wednesdayjapan.dart';
// import 'package:recepie_app/thursdaydiabetesjapan.dart';
//
// import 'package:recepie_app/ultrajapan.dart';
//
// class diabetesavoid extends StatefulWidget {
//   const diabetesavoid({super.key});
//
//   @override
//   State<diabetesavoid> createState() => _diabetesavoidState();
// }
//
// class _diabetesavoidState extends State<diabetesavoid> {
//   @override
//   Widget build(BuildContext context) {
//     final width = MediaQuery.of(context).size.width;
//     final height = MediaQuery.of(context).size.height;
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'Diabetes',
//           style: TextStyle(
//             fontSize: width * 0.07,
//             color: Colors.green.shade800,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//       ),
//       body: SingleChildScrollView(
//         child: Column(children: [
//           Padding(
//             padding: EdgeInsets.all(width * 0.05),
//             child: Align(
//               alignment: Alignment.centerLeft,
//               child: Text(
//                 'Food categories To Avoid',
//                 style: TextStyle(
//                   fontSize: width * 0.05,
//                   color: Colors.green.shade800,
//                 ),
//               ),
//             ),
//           ),
//           Container(
//             width: double.infinity,
//             padding: EdgeInsets.all(width * 0.025),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 Column(
//                   children: [
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(context,
//                             MaterialPageRoute(builder: (context) => highgijapan11()));
//                       },
//                       child: Card(
//                         elevation: 6,
//                         shape: RoundedRectangleBorder(
//                             borderRadius:
//                             BorderRadius.circular(width * 0.025)),
//                         child: ClipRRect(
//                           borderRadius:
//                           BorderRadius.circular(width * 0.025),
//                           child: Image.asset(
//                             'assets2/images2/paazta.jpeg',
//                             height: height * 0.28,
//                             width: width * 0.40,
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: height * 0.01),
//                     Text('High GI',
//                         style: TextStyle(
//                             color: Colors.green.shade800,
//                             fontSize: width * 0.04))
//                   ],
//                 ),
//                 Column(
//                   children: [
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(context,
//                             MaterialPageRoute(builder: (context) => highgijapan()));
//                       },
//                       child: Card(
//                         elevation: 6,
//                         shape: RoundedRectangleBorder(
//                             borderRadius:
//                             BorderRadius.circular(width * 0.025)),
//                         child: ClipRRect(
//                           borderRadius:
//                           BorderRadius.circular(width * 0.025),
//                           child: Image.asset(
//                             'assets5/images5/daifuku.jpeg',
//                             height: height * 0.28,
//                             width: width * 0.40,
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: height * 0.01),
//                     Text('Sugary Food',
//                         style: TextStyle(
//                             color: Colors.green.shade800,
//                             fontSize: width * 0.04))
//                   ],
//                 ),
//               ],
//             ),
//           ),
//           Container(
//             width: double.infinity,
//             padding: EdgeInsets.all(width * 0.025),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 Column(
//                   children: [
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(context,
//                             MaterialPageRoute(builder: (context) => highgijapan13()));
//                       },
//                       child: Card(
//                         elevation: 6,
//                         shape: RoundedRectangleBorder(
//                             borderRadius:
//                             BorderRadius.circular(width * 0.025)),
//                         child: ClipRRect(
//                           borderRadius:
//                           BorderRadius.circular(width * 0.025),
//                           child: Image.asset(
//                             'assets13/images13/l.jpeg',
//                             height: height * 0.28,
//                             width: width * 0.40,
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: height * 0.01),
//                     Text('Ultra Process Food',
//                         style: TextStyle(
//                             color: Colors.green.shade800,
//                             fontSize: width * 0.04))
//                   ],
//                 ),
//                 Column(
//                   children: [
//                     GestureDetector(
//                       onTap: () {
//                         Navigator.push(context,
//                             MaterialPageRoute(builder: (context) => alcohol()));
//                       },
//                       child: Card(
//                         elevation: 6,
//                         shape: RoundedRectangleBorder(
//                             borderRadius:
//                             BorderRadius.circular(width * 0.025)),
//                         child: ClipRRect(
//                           borderRadius:
//                           BorderRadius.circular(width * 0.025),
//                           child: Image.asset(
//                             'assets13/images13/m.jpeg',
//                             height: height * 0.28,
//                             width: width * 0.40,
//                             fit: BoxFit.cover,
//                           ),
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: height * 0.01),
//                     Text('Alcohol',
//                         style: TextStyle(
//                             color: Colors.green.shade800,
//                             fontSize: width * 0.04)),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//           Column(
//             children: [
//               Text(
//                 'DIET PLAN',
//                 style: TextStyle(
//                   fontSize: width * 0.07,
//                   color: Colors.green.shade800,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//               Container(
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                   children: [
//                     Column(
//                       children: [
//                         GestureDetector(
//                           onTap: () {
//                             Navigator.push(context,
//                                 MaterialPageRoute(builder: (context) => mondaydiabetesjapan()));
//                           },
//                           child: Card(
//                             elevation: 4,
//                             shape: RoundedRectangleBorder(
//                                 borderRadius:
//                                 BorderRadius.circular(width * 0.025)),
//                             child: ClipRRect(
//                               borderRadius:
//                               BorderRadius.circular(width * 0.025),
//                               child: Image.asset(
//                                 'assets5/images5/mix.jpeg',
//                                 height: height * 0.28,
//                                 width: width * 0.40,
//                                 fit: BoxFit.cover,
//                               ),
//                             ),
//                           ),
//                         ),
//                         SizedBox(height: height * 0.01),
//                         Text('Monday',
//                             style: TextStyle(
//                                 color: Colors.green.shade800,
//                                 fontSize: width * 0.04)),
//                       ],
//                     ),
//                     Column(
//                       children: [
//                         GestureDetector(
//                           onTap: () {
//                             Navigator.push(context,
//                                 MaterialPageRoute(builder: (context) => tuesdaydiabetesjapan()));
//                           },
//                           child: Card(
//                             elevation: 4,
//                             shape: RoundedRectangleBorder(
//                                 borderRadius:
//                                 BorderRadius.circular(width * 0.025)),
//                             child: ClipRRect(
//                               borderRadius:
//                               BorderRadius.circular(width * 0.025),
//                               child: Image.asset(
//                                 'assets16/images16/udon1.jpeg',
//                                 height: height * 0.28,
//                                 width: width * 0.40,
//                                 fit: BoxFit.cover,
//                               ),
//                             ),
//                           ),
//                         ),
//                         SizedBox(height: height * 0.01),
//                         Text('Tuesday',
//                             style: TextStyle(
//                                 color: Colors.green.shade800,
//                                 fontSize: width * 0.04)),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//               Container(
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                   children: [
//                     Column(
//                       children: [
//                         GestureDetector(
//                           onTap: () {
//                             Navigator.push(context,
//                                 MaterialPageRoute(builder: (context) => wednesdaydiabetesjapan()));
//                           },
//                           child: Card(
//                             elevation: 4,
//                             shape: RoundedRectangleBorder(
//                                 borderRadius:
//                                 BorderRadius.circular(width * 0.025)),
//                             child: ClipRRect(
//                               borderRadius:
//                               BorderRadius.circular(width * 0.025),
//                               child: Image.asset(
//                                 'assets16/images16/op.jpeg',
//                                 height: height * 0.28,
//                                 width: width * 0.40,
//                                 fit: BoxFit.cover,
//                               ),
//                             ),
//                           ),
//                         ),
//                         SizedBox(height: height * 0.01),
//                         Text('Wednesday',
//                             style: TextStyle(
//                                 color: Colors.green.shade800,
//                                 fontSize: width * 0.04)),
//                       ],
//                     ),
//                     Column(
//                       children: [
//                         GestureDetector(
//                           onTap: () {
//                             Navigator.push(context,
//                                 MaterialPageRoute(builder: (context) => thursdaydiabetesjapan()));
//                           },
//                           child: Card(
//                             elevation: 4,
//                             shape: RoundedRectangleBorder(
//                                 borderRadius:
//                                 BorderRadius.circular(width * 0.025)),
//                             child: ClipRRect(
//                               borderRadius:
//                               BorderRadius.circular(width * 0.025),
//                               child: Image.asset(
//                                 'assets16/images16/999.jpeg',
//                                 height: height * 0.28,
//                                 width: width * 0.40,
//                                 fit: BoxFit.cover,
//                               ),
//                             ),
//                           ),
//                         ),
//                         SizedBox(height: height * 0.01),
//                         Text('Thursday',
//                             style: TextStyle(
//                                 color: Colors.green.shade800,
//                                 fontSize: width * 0.04)),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//               Container(
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                   children: [
//                     Column(
//                       children: [
//                         GestureDetector(
//                           onTap: () {
//                             Navigator.push(context,
//                                 MaterialPageRoute(builder: (context) => fridaydiabetesjapan()));
//                           },
//                           child: Card(
//                             elevation: 4,
//                             shape: RoundedRectangleBorder(
//                                 borderRadius:
//                                 BorderRadius.circular(width * 0.025)),
//                             child: ClipRRect(
//                               borderRadius:
//                               BorderRadius.circular(width * 0.025),
//                               child: Image.asset(
//                                 'assets16/images16/img_1.png',
//                                 height: height * 0.28,
//                                 width: width * 0.40,
//                                 fit: BoxFit.cover,
//                               ),
//                             ),
//                           ),
//                         ),
//                         SizedBox(height: height * 0.01),
//                         Text('Friday',
//                             style: TextStyle(
//                                 color: Colors.green.shade800,
//                                 fontSize: width * 0.04)),
//                       ],
//                     ),
//                     Column(
//                       children: [
//                         GestureDetector(
//                           onTap: () {
//                             Navigator.push(context,
//                                 MaterialPageRoute(builder: (context) => saturdaydiabetesjapan()));
//                           },
//                           child: Card(
//                             elevation: 4,
//                             shape: RoundedRectangleBorder(
//                                 borderRadius:
//                                 BorderRadius.circular(width * 0.025)),
//                             child: ClipRRect(
//                               borderRadius:
//                               BorderRadius.circular(width * 0.025),
//                               child: Image.asset(
//                                 'assets16/images16/su.jpeg',
//                                 height: height * 0.28,
//                                 width: width * 0.40,
//                                 fit: BoxFit.cover,
//                               ),
//                             ),
//                           ),
//                         ),
//                         SizedBox(height: height * 0.01),
//                         Text('Saturday',
//                             style: TextStyle(
//                                 color: Colors.green.shade800,
//                                 fontSize: width * 0.04)),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ]),
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:recepie_app/alcohol.dart';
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
import 'package:recepie_app/fridayjapan.dart';
import 'package:recepie_app/glutenchina.dart';
import 'package:recepie_app/highgichina.dart';
import 'package:recepie_app/highgijapan.dart';
import 'package:recepie_app/highgijapandiabetes.dart';
import 'package:recepie_app/japanalcohol.dart';
import 'package:recepie_app/japanhighgi2.dart';
import 'package:recepie_app/mondaychinagut.dart';
import 'package:recepie_app/mondaydiabetesjapan.dart';
import 'package:recepie_app/procesjapan11.dart';
import 'package:recepie_app/processedjapan.dart';
import 'package:recepie_app/saturdaychinagut.dart';
import 'package:recepie_app/saturdaydiabetes.dart';
import 'package:recepie_app/sodiumjapan.dart';
import 'package:recepie_app/sugaryjapan.dart';
import 'package:recepie_app/thursdaydiabetesjapan.dart';
import 'package:recepie_app/tuesdaydiabetes.dart';
import 'package:recepie_app/tuesdaygutchina.dart';
import 'package:recepie_app/thursdaychinagut.dart';
import 'package:recepie_app/wednesdaychinagut.dart';
import 'package:recepie_app/wednesdayjapan.dart';

class diabetesavoid extends StatefulWidget {
  const diabetesavoid({super.key});

  @override
  State<diabetesavoid> createState() => _diabetesavoidState();
}

class _diabetesavoidState extends State<diabetesavoid> {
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
                                      builder: (_) => highgijapan11()),
                                );
                              } else if (route == 'Sugary Food') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => highgijapan()),
                                );
                              } else if (route == 'Processed Food') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => highgijapan13()),
                                );
                              } else if (route == 'Alcohol') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => alcohol()),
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
                stream: FirebaseFirestore.instance.collection('japandiabetesdietplan').orderBy('index').snapshots(),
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
                                      builder: (_) => const mondaydiabetesjapan()),
                                );
                              } else if (route == 'Tuesday') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const tuesdaydiabetesjapan()),
                                );
                              } else if (route == 'Wednesday') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const wednesdaydiabetesjapan()),
                                );
                              } else if (route == 'Thursday') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const thursdaydiabetesjapan()),
                                );
                              } else if (route == 'Friday') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const fridaydiabetesjapan()),
                                );
                              } else if (route == 'Saturday') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const saturdaydiabetesjapan()),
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




