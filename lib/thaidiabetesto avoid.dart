// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:recepie_app/barbie.dart';
// import 'package:recepie_app/deepfriedthai.dart';
// import 'package:recepie_app/fridayddl.dart';
// import 'package:recepie_app/fridaypcosthai.dart';
// import 'package:recepie_app/fridaythai.dart';
// import 'package:recepie_app/highgithai.dart';
// import 'package:recepie_app/mondaythai.dart';
// import 'package:recepie_app/mondaythaidiabetes.dart';
// import 'package:recepie_app/saturdaypcosthai.dart';
// import 'package:recepie_app/saturdaythai.dart';
// import 'package:recepie_app/sodiumthai.dart';
// import 'package:recepie_app/sugardiabetesthai.dart';
// import 'package:recepie_app/sugarythai.dart';
// import 'package:recepie_app/thaidairy.dart';
// import 'package:recepie_app/thaidiabetes.dart';
// import 'package:recepie_app/thursdaypcosthai.dart';
// import 'package:recepie_app/thursdayq.dart';
// import 'package:recepie_app/tuesdaythai.dart';
// import 'package:recepie_app/tyesdaythaidiabetes.dart';
// import 'package:recepie_app/wednesdaydi.dart';
// import 'package:recepie_app/wednesdaypcosthai.dart';
//
// class thaidavoid extends StatefulWidget {
//   const thaidavoid({super.key});
//
//   @override
//   State<thaidavoid> createState() => _thaidavoidState();
// }
//
// class _thaidavoidState extends State<thaidavoid> {
//
//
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
//           'Diabetes',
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
//             Padding(
//               padding: EdgeInsets.all(horizontalPadding),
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
//                           Navigator.push(context, MaterialPageRoute(builder: (context)=>thaidiabetes()));
//                         },
//                         child: Card(
//                           elevation: 6,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(cardRadius)
//                           ),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(cardRadius),
//                             child: Image.asset('assets2/images2/img_17.png',
//                               height: imageHeight, width: imageWidth, fit: BoxFit.cover,),
//                           ),
//                         ),
//                       ),
//                       Text('High Gi',style: TextStyle(fontSize: textFontSize,color: Colors.green.shade800))
//                     ],
//                   ),
//                   Column(
//                     children: [
//                       GestureDetector(
//                         onTap: (){
//                           Navigator.push(context, MaterialPageRoute(builder: (context)=>thaidiabetes33()));
//                         },
//                         child: Card(
//                           elevation: 6,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(cardRadius)
//                           ),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(cardRadius),
//                             child: Image.asset('assets20/images20/13.jpeg',
//                               height: imageHeight, width: imageWidth, fit: BoxFit.cover,),
//                           ),
//                         ),
//                       ),
//                       Text('Carbs',style: TextStyle(fontSize: textFontSize,color: Colors.green.shade800))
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
//                           Navigator.push(context, MaterialPageRoute(builder: (context)=>thaidiabetes1111()));
//                         },
//                         child: Card(
//                           elevation: 6,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(cardRadius)
//                           ),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(cardRadius),
//                             child: Image.asset('assets20/images20/12.jpeg',
//                               height: imageHeight, width: imageWidth, fit: BoxFit.cover,),
//                           ),
//                         ),
//                       ),
//                       Text('Sugary Food',style: TextStyle(fontSize: textFontSize,color: Colors.green.shade800))
//                     ],
//                   ),
//                   Column(
//                     children: [
//                       GestureDetector(
//                         onTap: (){
//                           Navigator.push(context, MaterialPageRoute(builder: (context)=>thaidairy()));
//                         },
//                         child: Card(
//                           elevation: 6,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(cardRadius)
//                           ),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(cardRadius),
//                             child: Image.asset('assets20/images20/11.jpeg',
//                               height: imageHeight, width: imageWidth, fit: BoxFit.cover,),
//                           ),
//                         ),
//                       ),
//                       Text('Full Fat Dairy',style: TextStyle(fontSize: textFontSize,color: Colors.green.shade800)),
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
//             // Row Monday & Tuesday
//             Container(
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   Column(
//                     children: [
//                       GestureDetector(
//                         onTap: (){
//                           Navigator.push(context, MaterialPageRoute(builder: (context)=>mondaydthai()));
//                         },
//                         child: Card(
//                           elevation: 4,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(cardRadius)
//                           ),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(cardRadius),
//                             child: Image.asset('assets20/images20/g.jpeg',
//                               height: imageHeight, width: imageWidth, fit: BoxFit.cover,),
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
//                           Navigator.push(context, MaterialPageRoute(builder: (context)=>TuesdayDThai()));
//                         },
//                         child: Card(
//                           elevation: 4,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(cardRadius)
//                           ),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(cardRadius),
//                             child: Image.asset('assets20/images20/a.jpeg',
//                               height: imageHeight, width: imageWidth, fit: BoxFit.cover,),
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
//             // Row Wednesday & Thursday
//             Container(
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   Column(
//                     children: [
//                       GestureDetector(
//                         onTap: (){
//                           Navigator.push(context, MaterialPageRoute(builder: (context)=>WednesdayPCOSThaji()));
//                         },
//                         child: Card(
//                           elevation: 4,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(cardRadius)
//                           ),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(cardRadius),
//                             child: Image.asset('assets20/images20/b.jpeg',
//                               height: imageHeight, width: imageWidth, fit: BoxFit.cover,),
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
//                           Navigator.push(context, MaterialPageRoute(builder: (context)=>fridayddl()));
//                         },
//                         child: Card(
//                           elevation: 4,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(cardRadius)
//                           ),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(cardRadius),
//                             child: Image.asset('assets20/images20/c.jpeg',
//                               height: imageHeight, width: imageWidth, fit: BoxFit.cover,),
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
//             // Row Friday & Saturday
//             Container(
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   Column(
//                     children: [
//                       GestureDetector(
//                         onTap: (){
//                           Navigator.push(context, MaterialPageRoute(builder: (context)=>fridayddl()));
//                         },
//                         child: Card(
//                           elevation: 4,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(cardRadius)
//                           ),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(cardRadius),
//                             child: Image.asset('assets20/images20/d.jpeg',
//                               height: imageHeight, width: imageWidth, fit: BoxFit.cover,),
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
//                           Navigator.push(context, MaterialPageRoute(builder: (context)=>saturdaypcosjapan()));
//                         },
//                         child: Card(
//                           elevation: 4,
//                           shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(cardRadius)
//                           ),
//                           child: ClipRRect(
//                             borderRadius: BorderRadius.circular(cardRadius),
//                             child: Image.asset('assets20/images20/e.jpeg',
//                               height: imageHeight, width: imageWidth, fit: BoxFit.cover,),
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
import 'package:recepie_app/barbie.dart';
import 'package:recepie_app/carbs%20second.dart';
import 'package:recepie_app/carbs.dart';
import 'package:recepie_app/carbschina.dart';
import 'package:recepie_app/chinaalcohol.dart';
import 'package:recepie_app/chinacarbs2.dart';
import 'package:recepie_app/chinadiabetes.dart';
import 'package:recepie_app/chinafatty2.dart';
import 'package:recepie_app/chinajunk.dart';
import 'package:recepie_app/chinaprocess2.dart';
import 'package:recepie_app/croc.dart';
import 'package:recepie_app/dairychinapcos.dart';
import 'package:recepie_app/dairypcos.dart';
import 'package:recepie_app/deepfriedjapan.dart';
import 'package:recepie_app/deepfriedthai.dart';
import 'package:recepie_app/fridaychinagut.dart';
import 'package:recepie_app/fridayddl.dart';
import 'package:recepie_app/fried%20food%20obesity.dart';
import 'package:recepie_app/glutenchina.dart';
import 'package:recepie_app/highgi.dart';
import 'package:recepie_app/highgichina.dart';
import 'package:recepie_app/highgiindia.dart';
import 'package:recepie_app/highgijapan.dart';
import 'package:recepie_app/highgithai.dart';
import 'package:recepie_app/indianartificial.dart';
import 'package:recepie_app/indiandiabetesdrink.dart';
import 'package:recepie_app/indianfried2.dart';
import 'package:recepie_app/junkfoodpcos3.dart';
import 'package:recepie_app/laokhao.dart';
import 'package:recepie_app/mekhong2.dart';
import 'package:recepie_app/mondaychinagut.dart';
import 'package:recepie_app/mondaythaidiabetes.dart';
import 'package:recepie_app/processed.dart';
import 'package:recepie_app/saturdaychinagut.dart';
import 'package:recepie_app/saturdaythai.dart';
import 'package:recepie_app/sodiumjapan.dart';
import 'package:recepie_app/sodiumthai.dart';
import 'package:recepie_app/sugardiabetesthai.dart';
import 'package:recepie_app/sugaryfood.dart';
import 'package:recepie_app/sugaryjapan.dart';
import 'package:recepie_app/sugarythai.dart';
import 'package:recepie_app/thaibeer.dart';
import 'package:recepie_app/thaidairy.dart';
import 'package:recepie_app/thaidiabetes.dart';
import 'package:recepie_app/tuesdaygutchina.dart';
import 'package:recepie_app/thursdaychinagut.dart';
import 'package:recepie_app/tyesdaythaidiabetes.dart';
import 'package:recepie_app/wednesdaychinagut.dart';
import 'package:recepie_app/wednesdaydi.dart';
import 'package:recepie_app/yadong.dart';

class thaidavoid extends StatefulWidget {
  const thaidavoid({super.key});

  @override
  State<thaidavoid> createState() => _thaidavoidState();
}

class _thaidavoidState extends State<thaidavoid> {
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
                    child: Text('Foods To Avoid',
                        style: TextStyle(
                            fontSize: subtitleFontSize,
                            color: Colors.green.shade800)),
                  )),

              StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance.collection('thaidiabetesavoid').snapshots(),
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
                                      builder: (_) => thaiadiabetes()),
                                );
                              } else if (route == 'Carbs') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => thaidiabetes33()),
                                );
                              } else if (route == 'Sugary Food') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => thaidiabetes1111()),
                                );
                              } else if (route == 'Full Fat Dairy') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(builder: (_) => thaidairy()),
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
                stream: FirebaseFirestore.instance.collection('thaidiabetesdietplan').orderBy('index').snapshots(),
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
                                      builder: (_) => const mondaydthai()),
                                );
                              } else if (route == 'Tuesday') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const TuesdayDThai()),
                                );
                              } else if (route == 'Wednesday') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const WednesdayPCOSThaji()),
                                );
                              } else if (route == 'Thursday') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const fridayddl()),
                                );
                              } else if (route == 'Friday') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const fridayddl() ),
                                );
                              } else if (route == 'Saturday') {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (_) => const saturdaypcosjapan()),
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




