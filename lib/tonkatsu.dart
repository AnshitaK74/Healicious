// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
//
// class tonkatsu extends StatefulWidget {
//   const tonkatsu({super.key});
//
//   @override
//   State<tonkatsu> createState() => _tonkatsuState();
// }
//
// class _tonkatsuState extends State<tonkatsu> {
//
//
//   final ScrollController _scrollController = ScrollController();
//
//   final List<String> impacts = [
//     "High Caloric Density: A typical serving of tonkatsu (150–200g) contains 350–500+ kcal and most of these calories come from fat (from deep frying) and refined carbs (breadcrumbs) and high-calorie foods promote excess energy intake, leading to weight gain.",
//     "Refined Carbohydrates in Breadcrumbs: Panko breadcrumbs are low in fiber and high in refined starch and this causes rapid spikes in blood sugar and insulin, promoting fat storage and increasing hunger soon after eating.",
//     "Low Fiber Content: Tonkatsu lacks vegetables or whole grains, meaning it has minimal fiber and low fiber meals reduce satiety, causing overeating and poor digestion.",
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//
//     final width = MediaQuery.of(context).size.width;
//     final height = MediaQuery.of(context).size.height;
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           "Tonkatsu",
//           style: TextStyle(
//             fontWeight: FontWeight.bold,
//             fontSize: width * 0.075,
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
//                 borderRadius: BorderRadius.circular(width * 0.025),
//               ),
//               child: ClipRRect(
//                 borderRadius: BorderRadius.circular(width * 0.025),
//                 child: Image.asset(
//                   'assets5/images5/tonkatsu.jpg',
//                   height: height * 0.28,
//                   width: width * 0.4,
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
//                   'Nutrients per 1 plate (with rice, cabbage and sauce)',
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
//                       'Amount per 1 plate',
//                       style: TextStyle(fontSize: width * 0.04),
//                     ),
//                   ),
//                 ],
//                 rows: [
//                   DataRow(cells: [
//                     DataCell(Text('Calorie', style: TextStyle(fontSize: width * 0.035))),
//                     DataCell(Text("700–850 kcal", style: TextStyle(fontSize: width * 0.035))),
//                   ]),
//                   DataRow(cells: [
//                     DataCell(Text('Carbohydrates', style: TextStyle(fontSize: width * 0.035))),
//                     DataCell(Text("65–80 g", style: TextStyle(fontSize: width * 0.035))),
//                   ]),
//                   DataRow(cells: [
//                     DataCell(Text('Fat', style: TextStyle(fontSize: width * 0.035))),
//                     DataCell(Text('30–35 g', style: TextStyle(fontSize: width * 0.035))),
//                   ]),
//                   DataRow(cells: [
//                     DataCell(Text('Fiber', style: TextStyle(fontSize: width * 0.035))),
//                     DataCell(Text('3–4 g', style: TextStyle(fontSize: width * 0.035))),
//                   ]),
//                   DataRow(cells: [
//                     DataCell(Text('Sodium', style: TextStyle(fontSize: width * 0.035))),
//                     DataCell(Text('800–1100 mg', style: TextStyle(fontSize: width * 0.035))),
//                   ]),
//                   DataRow(cells: [
//                     DataCell(Text('Protein', style: TextStyle(fontSize: width * 0.035))),
//                     DataCell(Text('30–35 g', style: TextStyle(fontSize: width * 0.035))),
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
//                   'Effects of Tonkatsu',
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

class tonkatsu extends StatefulWidget {
  const tonkatsu({super.key});

  @override
  State<tonkatsu> createState() => _tonkatsuState();
}

class _tonkatsuState extends State<tonkatsu> {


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
          "Tonkatsu",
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
            .collection('japanpcosdeepfriedtonkatsu') .doc('l9emb6Azf5xmIJZ9smJJ')// Make sure to specify the doc ID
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
                      'Effects of Tonkatsu',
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