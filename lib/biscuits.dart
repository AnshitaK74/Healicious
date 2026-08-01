// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
//
// class biscuits extends StatefulWidget {
//   const biscuits({super.key});
//
//   @override
//   State<biscuits> createState() => _biscuitsState();
// }
//
// class _biscuitsState extends State<biscuits> {
//
//   Future<void> uploadBiscuitsData() async {
//     await FirebaseFirestore.instance.collection('foods12').doc('biscuits').set({
//       'name': 'Biscuits',
//       'image': 'assets2/images2/b.jpg',
//
//       'nutrients': {
//         'calories': '110–130 kcal',
//         'carbs': '15–18 g',
//         'protein': '1–2 g',
//         'sugar': '6–8 g',
//         'fat': '5–7 g',
//       },
//
//       'impacts': [
//         "High fat: Biscuits are energy-dense due to their high fat and sugar content, contributing to excess calorie intake which results in weight gain.",
//         "Low nutrition: Biscuits provide empty calories which can worsen nutritional deficiencies, which are common in people with obesity.",
//         "Disruption of gut health: Some contain preservatives, emulsifiers, and additives that may negatively affect gut microbiota—potentially worsening metabolic health and obesity"
//       ]
//     });
//   }
//   final List<String> impacts = [
//     "High fat: Biscuits are energy-dense due to their high fat and sugar content, contributing to excess calorie intake which results in weight gain.",
//     "Low nutrition: Biscuits provide empty calories which can worsen nutritional deficiencies, which are common in people with obesity.",
//     "Disruption of gut health: Some contain preservatives, emulsifiers, and additives that may negatively affect gut microbiota—potentially worsening metabolic health and obesity",
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     final width = MediaQuery.of(context).size.width;
//     final height = MediaQuery.of(context).size.height;
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'Biscuits',
//           style: TextStyle(
//             fontSize: width * 0.075, // similar to pastry
//             fontWeight: FontWeight.bold,
//             color: Colors.green.shade800,
//           ),
//         ),
//       ),
//       body: SingleChildScrollView(
//         padding: EdgeInsets.all(width * 0.04),
//         child: Column(
//           children: [
//             Padding(
//               padding: EdgeInsets.only(top: height * 0.018),
//               child: Card(
//                 elevation: 6,
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(width * 0.025),
//                 ),
//                 child: ClipRRect(
//                   borderRadius: BorderRadius.circular(width * 0.025),
//                   child: Image.asset(
//                     'assets2/images2/b.jpg',
//                     height: height * 0.28,
//                     width: width * 0.4,
//                     fit: BoxFit.cover,
//                   ),
//                 ),
//               ),
//             ),
//             SizedBox(height: height * 0.035),
//
//             Align(
//               alignment: Alignment.centerLeft,
//               child: Text(
//                 'Nutrients per 1 biscuit',
//                 style: TextStyle(
//                   fontWeight: FontWeight.normal,
//                   fontSize: width * 0.05,
//                   color: Colors.green.shade800,
//                 ),
//               ),
//             ),
//             SizedBox(height: height * 0.04),
//
//             Container(
//               decoration: BoxDecoration(
//                 border: Border.all(color: Colors.black),
//                 borderRadius: BorderRadius.circular(width * 0.015),
//               ),
//               child: DataTable(
//                 columnSpacing: width * 0.04,
//                 columns: [
//                   DataColumn(
//                     label: Text(
//                       'Nutrients',
//                       style: TextStyle(fontSize: width * 0.04),
//                     ),
//                   ),
//                   DataColumn(
//                     label: Text(
//                       'Values',
//                       style: TextStyle(fontSize: width * 0.04),
//                     ),
//                   ),
//                 ],
//                 rows: [
//                   DataRow(cells: [
//                     DataCell(Text('Calories', style: TextStyle(fontSize: width * 0.035))),
//                     DataCell(Text('110–130 kcal', style: TextStyle(fontSize: width * 0.035))),
//                   ]),
//                   DataRow(cells: [
//                     DataCell(Text('Carbohydrates', style: TextStyle(fontSize: width * 0.035))),
//                     DataCell(Text('15–18 g', style: TextStyle(fontSize: width * 0.035))),
//                   ]),
//                   DataRow(cells: [
//                     DataCell(Text('Protein', style: TextStyle(fontSize: width * 0.035))),
//                     DataCell(Text('1–2 g', style: TextStyle(fontSize: width * 0.035))),
//                   ]),
//                   DataRow(cells: [
//                     DataCell(Text('Sugar', style: TextStyle(fontSize: width * 0.035))),
//                     DataCell(Text('6–8 g', style: TextStyle(fontSize: width * 0.035))),
//                   ]),
//                   DataRow(cells: [
//                     DataCell(Text('Fat', style: TextStyle(fontSize: width * 0.035))),
//                     DataCell(Text('5–7 g', style: TextStyle(fontSize: width * 0.035))),
//                   ]),
//                 ],
//               ),
//             ),
//             SizedBox(height: height * 0.04),
//
//             Align(
//               alignment: Alignment.centerLeft,
//               child: Text(
//                 'Effect of Biscuits:',
//                 style: TextStyle(
//                   fontWeight: FontWeight.normal,
//                   fontSize: width * 0.05,
//                   color: Colors.green.shade800,
//                 ),
//               ),
//             ),
//             SizedBox(height: height * 0.015),
//
//             ListView.builder(
//               shrinkWrap: true,
//               physics: NeverScrollableScrollPhysics(),
//               itemCount: impacts.length,
//               itemBuilder: (context, index) {
//                 return Padding(
//                   padding: EdgeInsets.only(bottom: height * 0.015),
//                   child: ListTile(
//                     title: Text(
//                       impacts[index],
//                       style: TextStyle(fontSize: width * 0.04),
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class biscuits extends StatefulWidget {
  const biscuits({super.key});

  @override
  State<biscuits> createState() => _biscuitsState();
}

class _biscuitsState extends State<biscuits> {


  @override
  Widget build(BuildContext context) {
    final width = MediaQuery
        .of(context)
        .size
        .width;
    final height = MediaQuery
        .of(context)
        .size
        .height;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Biscuits",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: width * 0.075,
            color: Colors.green.shade800,
          ),
        ),
      ),
      body: StreamBuilder<DocumentSnapshot>(
        // Change this to match your document path
        stream: FirebaseFirestore.instance
            .collection('indianobesitysugaryfoodbiscuits') .doc('lIPocIKw2qqD0tUfUiKJ')// Make sure to specify the doc ID
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || !snapshot.data!.exists) {
            return const Center(child: Text("No data found"));
          }

          final item = snapshot.data!.data() as Map<String, dynamic>;

          // Parsing your arrays from Firestore
          final List<Map<String, dynamic>> nutrients =
          List<Map<String, dynamic>>.from(item['nutrients'] ?? []);
          final List<String> impacts =
          List<String>.from(item['effects'] ?? []);

          return SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: height * 0.025),
                Card(
                  elevation: 6,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(width * 0.025),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(width * 0.025),
                    child: Image.asset(
                      item['image'], // Fetches from Firestore
                      height: height * 0.28,
                      width: width * 0.4,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                SizedBox(height: height * 0.025),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: EdgeInsets.only(
                        left: width * 0.05, top: height * 0.015),
                    child: Text(
                      'Nutrients per 1 plate',
                      style: TextStyle(
                        fontWeight: FontWeight.normal,
                        fontSize: width * 0.05,
                        color: Colors.green.shade800,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: height * 0.02),

                // Dynamic Table
                Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black),
                    borderRadius: BorderRadius.circular(width * 0.015),
                  ),
                  child: DataTable(
                    columnSpacing: width * 0.04,
                    columns: const [
                      DataColumn(label: Text('Nutrient')),
                      DataColumn(label: Text('Amount')),
                    ],
                    rows: nutrients.map((e) =>
                        DataRow(cells: [
                          DataCell(Text(e['name'] ?? '',
                              style: TextStyle(fontSize: width * 0.035))),
                          DataCell(Text(e['value'] ?? '',
                              style: TextStyle(fontSize: width * 0.035))),
                        ])).toList(),
                  ),
                ),

                SizedBox(height: height * 0.025),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: EdgeInsets.only(
                        top: height * 0.02, left: width * 0.05),
                    child: Text(
                      'Effects of Biscuits',
                      style: TextStyle(
                        fontSize: width * 0.05,
                        color: Colors.green.shade800,
                      ),
                    ),
                  ),
                ),

                // Dynamic Impacts List
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.all(width * 0.03),
                  itemCount: impacts.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: EdgeInsets.only(bottom: height * 0.015),
                      child: ListTile(
                        title: Text(
                          impacts[index],
                          style: TextStyle(fontSize: width * 0.04),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}




