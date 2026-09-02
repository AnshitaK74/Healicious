// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
//
// class Sangkaya extends StatefulWidget {
//   const Sangkaya({super.key});
//
//   @override
//   State<Sangkaya> createState() => _SangkayaState();
// }
//
// class _SangkayaState extends State<Sangkaya> {
//   Future<void> uploadsangData() async {
//     await FirebaseFirestore.instance
//         .collection('food71')
//         .doc('sangkaya')
//         .set({
//       'name': 'sangkaya',
//       'image': 'assets5/images5/ramune.webp',
//       'serving': 'per 1 piece',
//
//       'nutrients': {
//         'calories': '120-150 kcal',
//         'carbohydrates': '20-25 g',
//         'protein': '1-2 g',
//         'fibre': '1-2 g',
//         'fat': '7-10 g',
//
//
//
//       },
//
//       'impacts': [
//     "High in sugar: Sangkaya is made with coconut milk and sugar, which can cause insulin spikes, worsening PCOS symptoms.",
//     "High in calories: Due to the sugar and coconut milk, it is calorie-dense, which can contribute to weight gain, a common concern in PCOS.",
//     "May lead to hormonal imbalance: High-sugar desserts can disrupt hormonal balance, making it harder to manage PCOS symptoms.",
//     "Can worsen insulin resistance: Consuming sugary foods like Sangkaya frequently can worsen insulin resistance, a key issue in PCOS."
//     ]
//     });
//   }
//   final ScrollController _scrollController = ScrollController();
//
//   final List<String> impacts = [
//     "High in sugar: Sangkaya is made with coconut milk and sugar, which can cause insulin spikes, worsening PCOS symptoms.",
//     "High in calories: Due to the sugar and coconut milk, it is calorie-dense, which can contribute to weight gain, a common concern in PCOS.",
//     "May lead to hormonal imbalance: High-sugar desserts can disrupt hormonal balance, making it harder to manage PCOS symptoms.",
//     "Can worsen insulin resistance: Consuming sugary foods like Sangkaya frequently can worsen insulin resistance, a key issue in PCOS."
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
//           "Sangkaya",
//           style: TextStyle(
//             fontWeight: FontWeight.bold,
//             fontSize: width * 0.075,
//             color: Colors.green.shade700,
//           ),
//         ),
//       ),
//       body: SingleChildScrollView(
//         controller: _scrollController,
//         padding: EdgeInsets.all(width * 0.04),
//         child: Column(
//           children: [
//             SizedBox(height: height * 0.025),
//             Card(
//               elevation: 6,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(width * 0.025),
//               ),
//               child: ClipRRect(
//                 borderRadius: BorderRadius.circular(width * 0.025),
//                 child: Image.asset(
//                   'assets20/images20/vha.jpeg',
//                   height: height * 0.31,
//                   width: width * 0.53,
//                   fit: BoxFit.cover,
//                 ),
//               ),
//             ),
//             SizedBox(height: height * 0.034),
//             Align(
//               alignment: Alignment.centerLeft,
//               child: Text(
//                 'Nutrients per 1 Piece',
//                 style: TextStyle(
//                   fontWeight: FontWeight.w500,
//                   fontSize: width * 0.05,
//                   color: Colors.green.shade700,
//                 ),
//               ),
//             ),
//             SizedBox(height: height * 0.037),
//             Container(
//               decoration: BoxDecoration(
//                 border: Border.all(color: Colors.grey.shade400),
//                 borderRadius: BorderRadius.circular(width * 0.015),
//               ),
//               child: DataTable(
//                 columnSpacing: width * 0.04,
//                 columns: [
//                   DataColumn(
//                     label: Text(
//                       'Nutrient',
//                       style: TextStyle(fontSize: width * 0.04),
//                     ),
//                   ),
//                   DataColumn(
//                     label: Text(
//                       'Amount per 1 piece',
//                       style: TextStyle(fontSize: width * 0.04),
//                     ),
//                   ),
//                 ],
//                 rows: [
//                   DataRow(cells: [
//                     DataCell(Text('Calories', style: TextStyle(fontSize: width * 0.035))),
//                     DataCell(Text("120-150 kcal", style: TextStyle(fontSize: width * 0.035))),
//                   ]),
//                   DataRow(cells: [
//                     DataCell(Text('Carbohydrates', style: TextStyle(fontSize: width * 0.035))),
//                     DataCell(Text("20-25 g", style: TextStyle(fontSize: width * 0.035))),
//                   ]),
//                   DataRow(cells: [
//                     DataCell(Text('Protein', style: TextStyle(fontSize: width * 0.035))),
//                     DataCell(Text('1-2 g', style: TextStyle(fontSize: width * 0.035))),
//                   ]),
//                   DataRow(cells: [
//                     DataCell(Text('Fiber', style: TextStyle(fontSize: width * 0.035))),
//                     DataCell(Text('1-2 g', style: TextStyle(fontSize: width * 0.035))),
//                   ]),
//                   DataRow(cells: [
//                     DataCell(Text('Fats', style: TextStyle(fontSize: width * 0.035))),
//                     DataCell(Text('7-10 g', style: TextStyle(fontSize: width * 0.035))),
//                   ]),
//                 ],
//               ),
//             ),
//             SizedBox(height: height * 0.034),
//             Align(
//               alignment: Alignment.centerLeft,
//               child: Text(
//                 'Effects of Sangkaya',
//                 style: TextStyle(
//                   fontSize: width * 0.05,
//                   color: Colors.green.shade700,
//                   fontWeight: FontWeight.w500,
//                 ),
//               ),
//             ),
//             SizedBox(height: height * 0.015),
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

class Sangkaya extends StatefulWidget {
  const Sangkaya({super.key});

  @override
  State<Sangkaya> createState() => _SangkayaState();
}

class _SangkayaState extends State<Sangkaya> {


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
          "Sangkaya",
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
            .collection('sangkaya') .doc('gDf6nZOAop368hSpOD6p')// Make sure to specify the doc ID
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
                      'Effects of Sangkaya',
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
















