// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
//
// class ramen extends StatefulWidget {
//   const ramen({super.key});
//
//   @override
//   State<ramen> createState() => _ramenState();
// }
//
// class _ramenState extends State<ramen> {
//
//
//   final ScrollController _scrollController = ScrollController();
//
//   final List<String> impacts = [
//     "Refined Carbs: Ramen noodles are made from refined wheat flour, which spikes insulin levels and worsens insulin resistance, a major concern in PCOS.",
//     "High Sodium Content: One serving of ramen can contain over 800–1000 mg of sodium, leading to water retention, bloating, and increased blood pressure.",
//     "Low Nutrient Density: Ramen is low in fiber, vitamins, and minerals, and lacks the nutrients needed for hormone balance and metabolic support.",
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
//           "Ramen Dish",
//           style: TextStyle(
//             fontWeight: FontWeight.bold,
//             fontSize: width * 0.075, // same style as takoyaki2
//             color: Colors.green.shade800,
//           ),
//         ),
//       ),
//       body: SingleChildScrollView(
//         controller: _scrollController,
//         child: Column(
//           children: [
//             SizedBox(height: height * 0.025),
//             Card(
//               elevation: 6,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(width * 0.025), // same as takoyaki2
//               ),
//               child: ClipRRect(
//                 borderRadius: BorderRadius.circular(width * 0.025),
//                 child: Image.asset(
//                   'assets5/images5/japan.jpg',
//                   height: height * 0.28, // changed to MediaQuery like takoyaki2
//                   width: width * 0.4,    // changed to MediaQuery like takoyaki2
//                   fit: BoxFit.cover,
//                 ),
//               ),
//             ),
//             SizedBox(height: height * 0.025),
//             Align(
//               alignment: Alignment.centerLeft,
//               child: Padding(
//                 padding: EdgeInsets.only(left: width * 0.05, top: height * 0.015),
//                 child: Text(
//                   'Nutrients per 1 bowl',
//                   style: TextStyle(
//                     fontWeight: FontWeight.normal,
//                     fontSize: width * 0.05,
//                     color: Colors.green.shade800,
//                   ),
//                 ),
//               ),
//             ),
//             SizedBox(height: height * 0.02),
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
//                       'Nutrient',
//                       style: TextStyle(fontSize: width * 0.04),
//                     ),
//                   ),
//                   DataColumn(
//                     label: Text(
//                       'Amount per 1 piece:',
//                       style: TextStyle(fontSize: width * 0.04),
//                     ),
//                   ),
//                 ],
//                 rows: [
//                   DataRow(cells: [
//                     DataCell(Text('Calorie', style: TextStyle(fontSize: width * 0.035))),
//                     DataCell(Text("400-500 kcal", style: TextStyle(fontSize: width * 0.035))),
//                   ]),
//                   DataRow(cells: [
//                     DataCell(Text('Carbohydrates', style: TextStyle(fontSize: width * 0.035))),
//                     DataCell(Text("50-60 g", style: TextStyle(fontSize: width * 0.035))),
//                   ]),
//                   DataRow(cells: [
//                     DataCell(Text('Fat', style: TextStyle(fontSize: width * 0.035))),
//                     DataCell(Text('14-20 g', style: TextStyle(fontSize: width * 0.035))),
//                   ]),
//                   DataRow(cells: [
//                     DataCell(Text('Sodium', style: TextStyle(fontSize: width * 0.035))),
//                     DataCell(Text('800-1000 mg', style: TextStyle(fontSize: width * 0.035))),
//                   ]),
//                   DataRow(cells: [
//                     DataCell(Text('Sugar', style: TextStyle(fontSize: width * 0.035))),
//                     DataCell(Text('1-2 g', style: TextStyle(fontSize: width * 0.035))),
//                   ]),
//                   DataRow(cells: [
//                     DataCell(Text('Protein', style: TextStyle(fontSize: width * 0.035))),
//                     DataCell(Text('8-12 g', style: TextStyle(fontSize: width * 0.035))),
//                   ]),
//                 ],
//               ),
//             ),
//             SizedBox(height: height * 0.025),
//             Align(
//               alignment: Alignment.centerLeft,
//               child: Padding(
//                 padding: EdgeInsets.only(top: height * 0.02, left: width * 0.05),
//                 child: Text(
//                   'Effects of Ramen',
//                   style: TextStyle(
//                     fontSize: width * 0.05,
//                     color: Colors.green.shade800,
//                     fontWeight: FontWeight.normal,
//                   ),
//                 ),
//               ),
//             ),
//             ListView.builder(
//               shrinkWrap: true,
//               physics: NeverScrollableScrollPhysics(),
//               padding: EdgeInsets.all(width * 0.03),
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

class ramen extends StatefulWidget {
  const ramen({super.key});

  @override
  State<ramen> createState() => _ramenState();
}

class _ramenState extends State<ramen> {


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
          "Ramen",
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
            .collection('japanpcoshighgiramendish') .doc('ky7wldDvAlBcqzPM10cf')// Make sure to specify the doc ID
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
                      'Effects of Teriyaki Sauce Dish',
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

