// import 'package:flutter/material.dart';
//
// class PakodaInfo333 extends StatefulWidget {
//   const PakodaInfo333({super.key});
//
//   @override
//   State<PakodaInfo333> createState() => _PakodaInfo333State();
// }
//
// class _PakodaInfo333State extends State<PakodaInfo333> {
//   final ScrollController _scrollController = ScrollController();
//
//   final List<String> impacts = [
//     "Deep-fried: Pakodas are typically deep-fried in oil, making them high in unhealthy fats which can worsen insulin resistance.",
//     "High in calories: A single serving can be calorie-dense, contributing to weight gain and poor diabetes control.",
//     "Refined flour use: Some versions may contain maida or suji, which can raise blood glucose levels rapidly.",
//     "Low fiber content: Most pakodas have minimal fiber, reducing satiety and affecting blood sugar regulation.",
//     "Excess salt: Street-style or packaged pakodas may contain excess sodium, which can increase blood pressure in diabetics.",
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'Pakoda',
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
//                   'assets20/images20/pakoda.jpeg', // Update the image path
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
//                 child: Text('Nutrients per 1 serving (3–4 pieces)',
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
//                     DataCell(Text('250–350 kcal')),
//                   ]),
//                   DataRow(cells: [
//                     DataCell(Text('Carbohydrates')),
//                     DataCell(Text('20–30 g')),
//                   ]),
//                   DataRow(cells: [
//                     DataCell(Text('Protein')),
//                     DataCell(Text('5–7 g')),
//                   ]),
//                   DataRow(cells: [
//                     DataCell(Text('Sodium')),
//                     DataCell(Text('400–500 mg')),
//                   ]),
//                   DataRow(cells: [
//                     DataCell(Text('Fat')),
//                     DataCell(Text('15–25 g')),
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
//                   'Effect of Pakoda on Diabetes',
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

class PakodaInfo333 extends StatefulWidget {
  const PakodaInfo333({super.key});

  @override
  State<PakodaInfo333> createState() => _PakodaInfo333State();
}

class _PakodaInfo333State extends State<PakodaInfo333> {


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
          "Pakoda",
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
            .collection('pakoda') .doc('zXyPzhtRQvBwbY89FfnM')// Make sure to specify the doc ID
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
                      'Effects of Pakoda',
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








