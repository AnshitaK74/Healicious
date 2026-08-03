// import 'package:flutter/material.dart';
//
// class PearlMilkTea extends StatefulWidget {
//   const PearlMilkTea({super.key});
//
//   @override
//   State<PearlMilkTea> createState() => _PearlMilkTeaState();
// }
//
// class _PearlMilkTeaState extends State<PearlMilkTea> {
//   final ScrollController _scrollController = ScrollController();
//
//   final List<String> impacts = [
//     "Loaded with sugar: A typical serving contains 30–50 g of sugar, leading to rapid blood sugar spikes.",
//     "High glycemic index: Sweetened tea combined with tapioca pearls can significantly raise glucose levels.",
//     "Tapioca pearls: These are pure starch with minimal nutrients and can worsen insulin sensitivity.",
//     "Empty calories: Offers little nutritional benefit while adding unnecessary carbs and calories.",
//     "Hidden fats: Some milk teas use creamers or condensed milk that contain unhealthy fats, which worsen diabetes management."
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'Pearl Milk Tea',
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
//                   'assets16/images16/japan.jpeg', // Update image path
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
//                 child: Text('Nutrients per 1 cup (500 ml)',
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
//                     DataCell(Text('300–450 kcal')),
//                   ]),
//                   DataRow(cells: [
//                     DataCell(Text('Carbohydrates')),
//                     DataCell(Text('45–65 g')),
//                   ]),
//                   DataRow(cells: [
//                     DataCell(Text('Protein')),
//                     DataCell(Text('2–4 g')),
//                   ]),
//                   DataRow(cells: [
//                     DataCell(Text('Sodium')),
//                     DataCell(Text('50–100 mg')),
//                   ]),
//                   DataRow(cells: [
//                     DataCell(Text('Fat')),
//                     DataCell(Text('5–10 g')),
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
//                   'Effect of Pearl Milk Tea',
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

class PearlMilkTea extends StatefulWidget {
  const PearlMilkTea({super.key});

  @override
  State<PearlMilkTea> createState() => _PearlMilkTeaState();
}

class _PearlMilkTeaState extends State<PearlMilkTea> {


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
          "Pearl Milk Tea",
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
            .collection('tea') .doc('uQoqzhivg3PNLgjo73ZI')// Make sure to specify the doc ID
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
                      'Effects of Pearl Milk Tea',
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















