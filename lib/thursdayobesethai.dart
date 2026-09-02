// import 'package:flutter/material.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
//
// class thursdayddl extends StatefulWidget {
//   const thursdayddl({super.key});
//
//   @override
//   State<thursdayddl> createState() => _thursdayddlState();
// }
//
// class _thursdayddlState extends State<thursdayddl> {
//   final List<String> breakfast = [
//     "1 bowl Thai-style congee with vegetables (no oil)",
//     "Calories: 180 kcal",
//     "Carbohydrates: 28 g",
//     "Protein: 6 g",
//     "Fats: 3 g",
//     "Fibre: 2 g",
//     "1 boiled egg",
//     "Calories: 78 kcal",
//     "Carbohydrates: 1 g",
//     "Protein: 6 g",
//     "Fats: 5 g",
//     "Fibre: 0 g",
//     "1 cup lemongrass tea (no sugar)",
//     "Calories: 2 kcal",
//     "Carbohydrates: 0 g",
//     "Protein: 0 g",
//     "Fats: 0 g",
//     "Fibre: 0 g"
//   ];
//
//   final List<String> lunch = [
//     "1 bowl Thai green papaya salad (som tum, no peanuts)",
//     "Calories: 120 kcal",
//     "Carbohydrates: 15 g",
//     "Protein: 2 g",
//     "Fats: 5 g",
//     "Fibre: 3 g",
//     "1 medium bowl red rice",
//     "Calories: 160 kcal",
//     "Carbohydrates: 30 g",
//     "Protein: 4 g",
//     "Fats: 2 g",
//     "Fibre: 2 g",
//     "1 cup steamed tofu and vegetables with soy-lime dressing",
//     "Calories: 100 kcal",
//     "Carbohydrates: 8 g",
//     "Protein: 7 g",
//     "Fats: 4 g",
//     "Fibre: 3 g"
//   ];
//
//   final List<String> dinner = [
//     "1 bowl Thai spicy pumpkin soup (low-fat coconut milk)",
//     "Calories: 150 kcal",
//     "Carbohydrates: 16 g",
//     "Protein: 4 g",
//     "Fats: 6 g",
//     "Fibre: 3 g",
//     "1 cup sautéed bok choy with garlic and chili (low oil)",
//     "Calories: 80 kcal",
//     "Carbohydrates: 6 g",
//     "Protein: 3 g",
//     "Fats: 5 g",
//     "Fibre: 3 g"
//   ];
//
//   // Future<void> uploadMondayaData() async {
//   //   await FirebaseFirestore.instance
//   //       .collection('obese thai')
//   //       .doc('wednesday')
//   //       .set({
//   //     'breakfast': breakfast,
//   //     'lunch': lunch,
//   //     'dinner': dinner,
//   //   });
//   //
//   //   print("Data uploaded to Firestore");
//   // }
//   //
//   // @override
//   // void initState() {
//   //   super.initState();
//   //   uploadMondayaData(); // runs once when screen opens
//   // }
//
//   bool isFoodItem(String text) {
//     return !text.contains(':') && !text.toLowerCase().contains("calories");
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     // ✅ MediaQuery for responsive sizing
//     final screenWidth = MediaQuery.of(context).size.width;
//     final screenHeight = MediaQuery.of(context).size.height;
//     final imageWidth = screenWidth * 0.4;
//     final imageHeight = screenHeight * 0.25;
//     final padding = screenWidth * 0.04;
//     final fontSizeTitle = screenWidth * 0.05;
//     final fontSizeText = screenWidth * 0.04;
//
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'Thursday',
//           style: TextStyle(
//               fontWeight: FontWeight.bold,
//               fontSize: fontSizeTitle + 10,
//               color: Colors.green.shade800),
//         ),
//       ),
//       body: StreamBuilder<DocumentSnapshot>(
//         stream: FirebaseFirestore.instance
//             .collection('obese thai')
//         .doc('thursday') // ✅ corrected
//         .snapshots(),
//     builder: (context, snapshot) {
//
//     if (snapshot.connectionState == ConnectionState.waiting) {
//     return const Center(child: CircularProgressIndicator());
//     }
//
//     if (!snapshot.hasData || !snapshot.data!.exists) {
//     return const Center(child: Text("No data found"));
//     }
//
//     var data = snapshot.data!.data() as Map<String, dynamic>;
//
//     List<dynamic> breakfast = data['breakfast'] ?? [];
//     List<dynamic> lunch = data['lunch'] ?? [];
//     List<dynamic> dinner = data['dinner'] ?? [];
//     return SingleChildScrollView(
//     child: Column(
//     children: [
//     // BREAKFAST
//     Padding(
//     padding: EdgeInsets.all(padding),
//     child: Align(
//     alignment: Alignment.centerLeft,
//     child: Text(
//     'BREAKFAST',
//     style: TextStyle(
//     fontSize: fontSizeTitle,
//     fontWeight: FontWeight.normal,
//     color: Colors.green.shade800),
//     ),
//     ),
//     ),
//     Card(
//     elevation: 4,
//     shape:
//     RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//     child: ClipRRect(
//     borderRadius: BorderRadius.circular(10),
//     child: Image.asset(
//     'assets20/images20/b.jpeg',
//     height: imageHeight,
//     width: imageWidth,
//     fit: BoxFit.cover,
//     ),
//     ),
//     ),
//     ListView.builder(
//     shrinkWrap: true,
//     physics: NeverScrollableScrollPhysics(),
//     itemCount: breakfast.length,
//     itemBuilder: (context, index) {
//     return ListTile(
//     title: Text(
//     breakfast[index],
//     style: TextStyle(
//     fontSize: fontSizeText,
//     color: isFoodItem(breakfast[index])
//     ? Colors.green.shade700
//         : Colors.black,
//     fontWeight: isFoodItem(breakfast[index])
//     ? FontWeight.bold
//         : FontWeight.normal,
//     ),
//     ),
//     );
//     }),
//
//     // LUNCH
//     Align(
//     alignment: Alignment.centerLeft,
//     child: Transform.translate(
//     offset: Offset(padding, 0),
//     child: Text(
//     'LUNCH',
//     style: TextStyle(
//     fontSize: fontSizeTitle,
//     fontWeight: FontWeight.normal,
//     color: Colors.green.shade800),
//     ),
//     ),
//     ),
//     Card(
//     elevation: 4,
//     shape:
//     RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//     child: ClipRRect(
//     borderRadius: BorderRadius.circular(10),
//     child: Image.asset(
//     'assets20/images20/g.jpeg',
//     height: imageHeight,
//     width: imageWidth,
//     fit: BoxFit.cover,
//     ),
//     ),
//     ),
//     ListView.builder(
//     shrinkWrap: true,
//     physics: NeverScrollableScrollPhysics(),
//     itemCount: lunch.length,
//     itemBuilder: (context, index) {
//     return ListTile(
//     title: Text(
//     lunch[index],
//     style: TextStyle(
//     fontSize: fontSizeText,
//     color: isFoodItem(lunch[index])
//     ? Colors.green.shade700
//         : Colors.black,
//     fontWeight: isFoodItem(lunch[index])
//     ? FontWeight.bold
//         : FontWeight.normal,
//     ),
//     ),
//     );
//     }),
//
//     // DINNER
//     Align(
//     alignment: Alignment.centerLeft,
//     child: Transform.translate(
//     offset: Offset(padding, 0),
//     child: Text(
//     'DINNER',
//     style: TextStyle(
//     fontSize: fontSizeTitle,
//     fontWeight: FontWeight.normal,
//     color: Colors.green.shade800),
//     ),
//     ),
//     ),
//     Card(
//     elevation: 4,
//     shape:
//     RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
//     child: ClipRRect(
//     borderRadius: BorderRadius.circular(10),
//     child: Image.asset(
//     'assets11/images11/c.jpeg',
//     height: imageHeight,
//     width: imageWidth,
//     fit: BoxFit.cover,
//     ),
//     ),
//     ),
//     ListView.builder(
//     shrinkWrap: true,
//     physics: NeverScrollableScrollPhysics(),
//     itemCount: dinner.length,
//     itemBuilder: (context, index) {
//     return ListTile(
//     title: Text(
//     dinner[index],
//     style: TextStyle(
//     fontSize: fontSizeText,
//     color: isFoodItem(dinner[index])
//     ? Colors.green.shade700
//         : Colors.black,
//     fontWeight: isFoodItem(dinner[index])
//     ? FontWeight.bold
//         : FontWeight.normal,
//     ),
//     ),
//     );
//     }),
//     ],
//     ),
//     );
//
//     }
//       )
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class thursdayddl extends StatefulWidget {
  const thursdayddl({super.key});

  @override
  State<thursdayddl> createState() => _thursdayddlState();
}

class _thursdayddlState extends State<thursdayddl> {
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    final imageWidth = screenWidth * 0.4;
    final imageHeight = screenHeight * 0.32;
    final padding = screenWidth * 0.04;
    final fontSizeTitle = screenWidth * 0.05;
    final fontSizeText = screenWidth * 0.04;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Thursday',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: fontSizeTitle + 10,
            color: Colors.green.shade800,
          ),
        ),
      ),

      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection('thursdayobesethai')
            .doc('RAf0lvlRDmvfxbKHWvoJ')
            .snapshots(),

        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (!snapshot.hasData || !snapshot.data!.exists) {
            return const Center(
              child: Text("No data found"),
            );
          }

          final data =
          snapshot.data!.data() as Map<String, dynamic>;

          final List breakfast = data['breakfast'] ?? [];
          final List lunch = data['lunch'] ?? [];
          final List dinner = data['dinner'] ?? [];

          return SingleChildScrollView(
            child: Column(
              children: [

                // -------- BREAKFAST --------

                Padding(
                  padding: EdgeInsets.all(padding),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'BREAKFAST',
                      style: TextStyle(
                        fontSize: fontSizeTitle,
                        color: Colors.green.shade800,
                      ),
                    ),
                  ),
                ),

                if (breakfast.isNotEmpty)
                  Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(
                        breakfast[0]['image'],
                        height: imageHeight,
                        width: imageWidth,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                SizedBox(height: padding),

                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: breakfast.length,
                  itemBuilder: (context, index) {
                    final item = breakfast[index];

                    return Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: padding,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item['name'] ?? '',
                            style: TextStyle(
                              fontSize: fontSizeText,
                              color: Colors.green.shade700,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: padding),

                          Text(
                            item['nutrients'] ?? '',
                            style: TextStyle(
                              fontSize: fontSizeText,
                              height: 2.5,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),

                SizedBox(height: padding),

                // -------- LUNCH --------

                Align(
                  alignment: Alignment.centerLeft,
                  child: Transform.translate(
                    offset: Offset(padding, 0),
                    child: Text(
                      'lunch',
                      style: TextStyle(
                        color: Colors.green.shade800,
                        fontSize: fontSizeTitle,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: padding),

                if (lunch.isNotEmpty)
                  Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(
                        lunch[0]['image'],
                        height: imageHeight,
                        width: imageWidth,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                SizedBox(height: padding),

                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: lunch.length,
                  itemBuilder: (context, index) {
                    final item = lunch[index];

                    return Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: padding,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item['name'] ?? '',
                            style: TextStyle(
                              fontSize: fontSizeText,
                              color: Colors.green.shade700,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: padding),

                          Text(
                            item['nutrients'] ?? '',
                            style: TextStyle(
                              fontSize: fontSizeText,
                              height: 2.5,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),

                SizedBox(height: padding),

                // -------- DINNER --------

                Align(
                  alignment: Alignment.centerLeft,
                  child: Transform.translate(
                    offset: Offset(padding, 0),
                    child: Text(
                      'DINNER',
                      style: TextStyle(
                        color: Colors.green.shade800,
                        fontSize: fontSizeTitle,
                      ),
                    ),
                  ),
                ),

                SizedBox(height: padding),

                if (dinner.isNotEmpty)
                  Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(
                        dinner[0]['image'],
                        height: imageHeight,
                        width: imageWidth,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                SizedBox(height: padding),

                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: dinner.length,
                  itemBuilder: (context, index) {
                    final item = dinner[index];

                    return Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: padding,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item['name'] ?? '',
                            style: TextStyle(
                              fontSize: fontSizeText,
                              color: Colors.green.shade600,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: padding),

                          Text(
                            item['nutrients'] ?? '',
                            style: TextStyle(
                              fontSize: fontSizeText,
                              height: 2.5,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),

                SizedBox(height: padding),
              ],
            ),
          );
        },
      ),
    );
  }
}


