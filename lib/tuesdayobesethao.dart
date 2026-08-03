import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class tuesdaydthaid extends StatefulWidget {
  const tuesdaydthaid({super.key});

  @override
  State<tuesdaydthaid> createState() => _tuesdaydthaidState();
}

class _tuesdaydthaidState extends State<tuesdaydthaid> {
  final List<String> breakfast = [
    "1 bowl Thai pumpkin soup (no cream)",
    "Calories: 150 kcal",
    "Carbohydrates: 18 g",
    "Protein: 4 g",
    "Fats: 6 g",
    "Fibre: 3 g",
    "1 boiled egg",
    "Calories: 70 kcal",
    "Carbohydrates: 1 g",
    "Protein: 6 g",
    "Fats: 5 g",
    "Fibre: 0 g",
    "1 cup Thai herbal tea (unsweetened)",
    "Calories: 2 kcal",
    "Carbohydrates: 0.5 g",
    "Protein: 0 g",
    "Fats: 0 g",
    "Fibre: 0 g"
  ];

  final List<String> lunch = [
    "1 bowl grilled Thai chicken breast with mint chutney",
    "Calories: 250 kcal",
    "Carbohydrates: 3 g",
    "Protein: 35 g",
    "Fats: 10 g",
    "Fibre: 1 g",
    "1 bowl stir-fried mixed vegetables (less oil)",
    "Calories: 120 kcal",
    "Carbohydrates: 10 g",
    "Protein: 5 g",
    "Fats: 7 g",
    "Fibre: 3 g",
    "1 small portion red rice",
    "Calories: 110 kcal",
    "Carbohydrates: 23 g",
    "Protein: 2 g",
    "Fats: 1 g",
    "Fibre: 2 g"
  ];

  final List<String> dinner = [
    "1 bowl Thai-style mushroom tofu soup",
    "Calories: 180 kcal",
    "Carbohydrates: 8 g",
    "Protein: 15 g",
    "Fats: 9 g",
    "Fibre: 2 g",
    "1 small green mango salad (no sugar)",
    "Calories: 90 kcal",
    "Carbohydrates: 10 g",
    "Protein: 2 g",
    "Fats: 4 g",
    "Fibre: 2 g"
  ];
  Future<void> uploadMondayitData() async {
    await FirebaseFirestore.instance
        .collection('obese thai')
        .doc('tuesday')
        .set({
      'breakfast': breakfast,
      'lunch': lunch,
      'dinner': dinner,
    });

    print("Data uploaded to Firestore");
  }

  @override
  void initState() {
    super.initState();
    uploadMondayitData(); // runs once when screen opens
  }

  bool isFoodItem(String text) {
    return !text.contains(':') && !text.toLowerCase().contains("calories");
  }

  @override
  Widget build(BuildContext context) {
    // ✅ MediaQuery for responsive sizing
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final imageWidth = screenWidth * 0.4;
    final imageHeight = screenHeight * 0.25;
    final padding = screenWidth * 0.04;
    final fontSizeTitle = screenWidth * 0.05;
    final fontSizeText = screenWidth * 0.04;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Tuesday',
          style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: fontSizeTitle + 10,
              color: Colors.green.shade800),
        ),
      ),
      body:   StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection('obese thai')
        .doc('tuesday') // ✅ corrected
        .snapshots(),
    builder: (context, snapshot) {

    if (snapshot.connectionState == ConnectionState.waiting) {
    return const Center(child: CircularProgressIndicator());
    }

    if (!snapshot.hasData || !snapshot.data!.exists) {
    return const Center(child: Text("No data found"));
    }

    var data = snapshot.data!.data() as Map<String, dynamic>;

    List<dynamic> breakfast = data['breakfast'] ?? [];
    List<dynamic> lunch = data['lunch'] ?? [];
    List<dynamic> dinner = data['dinner'] ?? [];
return SingleChildScrollView(
        child: Column(
          children: [
            // BREAKFAST
            Padding(
              padding: EdgeInsets.all(padding),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'BREAKFAST',
                  style: TextStyle(
                      fontSize: fontSizeTitle,
                      fontWeight: FontWeight.normal,
                      color: Colors.green.shade800),
                ),
              ),
            ),
            Card(
              elevation: 4,
              shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  'assets20/images20/b.jpeg',
                  height: imageHeight,
                  width: imageWidth,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: breakfast.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(
                      breakfast[index],
                      style: TextStyle(
                        fontSize: fontSizeText,
                        color: isFoodItem(breakfast[index])
                            ? Colors.green.shade700
                            : Colors.black,
                        fontWeight: isFoodItem(breakfast[index])
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                  );
                }),

            // LUNCH
            Align(
              alignment: Alignment.centerLeft,
              child: Transform.translate(
                offset: Offset(padding, 0),
                child: Text(
                  'LUNCH',
                  style: TextStyle(
                      fontSize: fontSizeTitle,
                      fontWeight: FontWeight.normal,
                      color: Colors.green.shade800),
                ),
              ),
            ),
            Card(
              elevation: 4,
              shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  'assets20/images20/g.jpeg',
                  height: imageHeight,
                  width: imageWidth,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: lunch.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(
                      lunch[index],
                      style: TextStyle(
                        fontSize: fontSizeText,
                        color: isFoodItem(lunch[index])
                            ? Colors.green.shade700
                            : Colors.black,
                        fontWeight: isFoodItem(lunch[index])
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                    ),
                  );
                }),

            // DINNER
            Align(
              alignment: Alignment.centerLeft,
              child: Transform.translate(
                offset: Offset(padding, 0),
                child: Text(
                  'DINNER',
                  style: TextStyle(
                      fontSize: fontSizeTitle,
                      fontWeight: FontWeight.normal,
                      color: Colors.green.shade800),
                ),
              ),
            ),
            Card(
              elevation: 4,
              shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  'assets11/images11/c.jpeg',
                  height: imageHeight,
                  width: imageWidth,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: dinner.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(
                      dinner[index],
                      style: TextStyle(
                        fontSize: fontSizeText,
                        color: isFoodItem(dinner[index])
                            ? Colors.green.shade700
                            : Colors.black,
                        fontWeight: isFoodItem(dinner[index])
                            ? FontWeight.bold
                            : FontWeight.normal,
    ),
    ),
    );

    }),
    ],
    ),


    );
    }
    )
    );
  }
}