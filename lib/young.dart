// import 'package:flutter/material.dart';
//
// class EggFooYoung extends StatefulWidget {
//   const EggFooYoung({super.key});
//
//   @override
//   State<EggFooYoung> createState() => _EggFooYoungState();
// }
//
// class _EggFooYoungState extends State<EggFooYoung> {
//   final ScrollController _scrollController = ScrollController();
//
//   final List<String> impacts = [
//     "High in calories: Often deep-fried and served with rich gravy, increasing total calorie intake.",
//     "Sodium content: The gravy can contain 800–1200 mg sodium, contributing to water retention and high blood pressure.",
//     "Greasy texture: Excess oil can lead to indigestion, bloating, and gut discomfort in sensitive individuals.",
//     "Low fiber: Minimal vegetables and lack of whole grains reduce its gut-friendliness.",
//     "Inconsistent protein-to-fat ratio: Depending on how it’s made, it may have more fat than lean protein."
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
//           'Egg Foo Young',
//           style: TextStyle(
//             fontWeight: FontWeight.bold,
//             fontSize: width * 0.075, // responsive
//             color: Colors.green.shade800,
//           ),
//         ),
//       ),
//       body: SingleChildScrollView(
//         controller: _scrollController,
//         padding: EdgeInsets.all(width * 0.04),
//         child: Column(
//           children: [
//             // Image card
//             Card(
//               elevation: 6,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(width * 0.025),
//               ),
//               child: ClipRRect(
//                 borderRadius: BorderRadius.circular(width * 0.025),
//                 child: Image.asset(
//                   'assets16/images16/42.jpeg',
//                   height: height * 0.28,
//                   width: width * 0.5,
//                   fit: BoxFit.cover,
//                 ),
//               ),
//             ),
//             SizedBox(height: height * 0.035),
//
//             // Nutrient heading
//             Align(
//               alignment: Alignment.centerLeft,
//               child: Text(
//                 'Nutrients per serving',
//                 style: TextStyle(
//                   fontWeight: FontWeight.w500,
//                   fontSize: width * 0.05,
//                   color: Colors.green.shade800,
//                 ),
//               ),
//             ),
//             SizedBox(height: height * 0.03),
//
//             // Data Table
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
//                       'Amount',
//                       style: TextStyle(fontSize: width * 0.04),
//                     ),
//                   ),
//                 ],
//                 rows: [
//                   DataRow(cells: [
//                     DataCell(Text('Calories', style: TextStyle(fontSize: width * 0.035))),
//                     DataCell(Text('300–400 kcal', style: TextStyle(fontSize: width * 0.035))),
//                   ]),
//                   DataRow(cells: [
//                     DataCell(Text('Carbohydrates', style: TextStyle(fontSize: width * 0.035))),
//                     DataCell(Text('10–15 g', style: TextStyle(fontSize: width * 0.035))),
//                   ]),
//                   DataRow(cells: [
//                     DataCell(Text('Protein', style: TextStyle(fontSize: width * 0.035))),
//                     DataCell(Text('12–18 g', style: TextStyle(fontSize: width * 0.035))),
//                   ]),
//                   DataRow(cells: [
//                     DataCell(Text('Fat', style: TextStyle(fontSize: width * 0.035))),
//                     DataCell(Text('20–25 g', style: TextStyle(fontSize: width * 0.035))),
//                   ]),
//                   DataRow(cells: [
//                     DataCell(Text('Sodium', style: TextStyle(fontSize: width * 0.035))),
//                     DataCell(Text('800–1200 mg', style: TextStyle(fontSize: width * 0.035))),
//                   ]),
//                 ],
//               ),
//             ),
//             SizedBox(height: height * 0.035),
//
//             // Effects heading
//             Align(
//               alignment: Alignment.centerLeft,
//               child: Text(
//                 'Effects of Egg Foo Young',
//                 style: TextStyle(
//                   fontWeight: FontWeight.w500,
//                   fontSize: width * 0.05,
//                   color: Colors.green.shade800,
//                 ),
//               ),
//             ),
//             SizedBox(height: height * 0.015),
//
//             // Effects list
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

class EggFooYoung extends StatefulWidget {
  const EggFooYoung({super.key});

  @override
  State<EggFooYoung> createState() => _EggFooYoungState();
}

class _EggFooYoungState extends State<EggFooYoung> {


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
          "Egg Foo Young",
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
            .collection('eggfooyoung') .doc('eYt4twp0uxOwR0Fal8PN')// Make sure to specify the doc ID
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
                      'Effects of Egg Foo Young',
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