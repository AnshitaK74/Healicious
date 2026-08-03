// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
//
// class PooriInfo00 extends StatefulWidget {
//   const PooriInfo00({super.key});
//
//   @override
//   State<PooriInfo00> createState() => _PooriInfo00State();
// }
//
// class _PooriInfo00State extends State<PooriInfo00> {
//   Future<void> pooriData() async {
//     await FirebaseFirestore.instance
//         .collection('indiapoori')
//         .doc('Poori')
//         .set({
//       'name': 'Poori',
//       'image': 'assets20/images20/poori.jpeg',
//       'serving': 'per 1 piece',
//
//       'nutrients': {
//         'calories': '280-350 kcal',
//         "carbohydrates":"30-40 g",
//         "protein":"4-6 g",
//         "sodium":"200-300 mg",
//         'Fat': '15-20 g'
//       },
//
//       'impacts': [
//     "High in refined flour: Poori is often made with maida or wheat flour, which can raise blood sugar levels rapidly.",
//     "Deep-fried: Absorbs a lot of oil during frying, increasing saturated fat and total calorie intake.",
//     "Low fiber: Lacks complex carbohydrates and fiber, which are important for stable blood sugar levels.",
//     "High glycemic load: Leads to quick spikes in blood glucose levels—especially risky for diabetics.",
//     "Increases insulin resistance risk: Regular consumption of deep-fried refined carbs can worsen metabolic health over time.",
//     ]
//
//     });
//   }
//   final ScrollController _scrollController = ScrollController();
//
//   final List<String> impacts = [
//     "High in refined flour: Poori is often made with maida or wheat flour, which can raise blood sugar levels rapidly.",
//     "Deep-fried: Absorbs a lot of oil during frying, increasing saturated fat and total calorie intake.",
//     "Low fiber: Lacks complex carbohydrates and fiber, which are important for stable blood sugar levels.",
//     "High glycemic load: Leads to quick spikes in blood glucose levels—especially risky for diabetics.",
//     "Increases insulin resistance risk: Regular consumption of deep-fried refined carbs can worsen metabolic health over time.",
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'Poori',
//           style: TextStyle(
//               fontWeight: FontWeight.bold,
//               color: Colors.green.shade800,
//               fontSize: 28),
//         ),
//       ),
//       body: SingleChildScrollView(
//         controller: _scrollController,
//         child: Padding(
//           padding: const EdgeInsets.all(16.0),
//           child: Column(children: [
//             Card(
//               elevation: 6,
//               shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(10)),
//               child: ClipRRect(
//                 borderRadius: BorderRadius.circular(10),
//                 child: Image.asset(
//                   'assets20/images20/poori.jpeg', // Replace with actual image path
//                   height: 200,
//                   width: 150,
//                   fit: BoxFit.cover,
//                 ),
//               ),
//             ),
//             SizedBox(height: 28),
//             Padding(
//               padding: EdgeInsets.only(left: 14),
//               child: Align(
//                 alignment: Alignment.centerLeft,
//                 child: Text('Nutrients per 2 Pooris ',
//                     style: TextStyle(
//                         fontWeight: FontWeight.normal,
//                         fontSize: 20,
//                         color: Colors.green.shade800)),
//               ),
//             ),
//             SizedBox(height: 30),
//             Container(
//               decoration: BoxDecoration(
//                 border: Border.all(color: Colors.black),
//                 borderRadius: BorderRadius.circular(5),
//               ),
//               child: DataTable(
//                 columns: const [
//                   DataColumn(label: Text('Nutrients')),
//                   DataColumn(label: Text('Values')),
//                 ],
//                 rows: const [
//                   DataRow(cells: [
//                     DataCell(Text('Calories')),
//                     DataCell(Text('280–350 kcal')),
//                   ]),
//                   DataRow(cells: [
//                     DataCell(Text('Carbohydrates')),
//                     DataCell(Text('30–40 g')),
//                   ]),
//                   DataRow(cells: [
//                     DataCell(Text('Protein')),
//                     DataCell(Text('4–6 g')),
//                   ]),
//                   DataRow(cells: [
//                     DataCell(Text('Sodium')),
//                     DataCell(Text('200–300 mg')),
//                   ]),
//                   DataRow(cells: [
//                     DataCell(Text('Fat')),
//                     DataCell(Text('15–20 g')),
//                   ]),
//                 ],
//               ),
//             ),
//             SizedBox(height: 30),
//             Padding(
//               padding: EdgeInsets.only(left: 14),
//               child: Align(
//                 alignment: Alignment.centerLeft,
//                 child: Text(
//                   'Effect of Poori on Diabetes',
//                   style: TextStyle(
//                       fontWeight: FontWeight.normal,
//                       fontSize: 20,
//                       color: Colors.green.shade800),
//                 ),
//               ),
//             ),
//             SizedBox(height: 10),
//             ListView.builder(
//               shrinkWrap: true,
//               physics: NeverScrollableScrollPhysics(),
//               itemCount: impacts.length,
//               itemBuilder: (context, index) {
//                 return Padding(
//                   padding: const EdgeInsets.only(bottom: 12),
//                   child: ListTile(
//                     title: Text(impacts[index]),
//                   ),
//                 );
//               },
//             )
//           ]),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class PooriInfo00 extends StatefulWidget {
  const PooriInfo00({super.key});

  @override
  State<PooriInfo00> createState() => _PooriInfo00State();
}

class _PooriInfo00State extends State<PooriInfo00> {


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
          "Poori",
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
            .collection('poori') .doc('BjViLPCQPIGWsvkT4ER3')// Make sure to specify the doc ID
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
                      'Effects of Poori',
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









