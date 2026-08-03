import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:recepie_app/gaitod.dart';
import 'package:recepie_app/mama.dart';
import 'package:recepie_app/pohthai.dart';
import 'package:recepie_app/wafers.dart';

class highgithai22222 extends StatefulWidget {
  const highgithai22222({super.key});

  @override
  State<highgithai22222> createState() => _highgithai22222State();
}

class _highgithai22222State extends State<highgithai22222> {
  Future<void> addtransfatthai() async {
    try {
      final ref = FirebaseFirestore.instance.collection('thai_transfat');

      await ref.doc('poh pia tod').set({
        "image": "assets20/images20/gai.jpeg",
        "name":"Poh Pia Tod",
        "createdAt": FieldValue.serverTimestamp(),
      });

      await ref.doc('Gia Tod').set({
        "image": "assets20/images20/gai.jpeg",
        "name": "Gia Tod",
        "createdAt": FieldValue.serverTimestamp(),
      });

      await ref.doc('Mama Noodles').set({
        "image": "assets20/images20/noodles.jpeg",
        "name": "Mama Noodles",
        "createdAt": FieldValue.serverTimestamp(),
      });

      await ref.doc('Wafers').set({
        "image": "assets20/images20/wafers.jpeg",
        "name": "Wafers",
        "createdAt": FieldValue.serverTimestamp(),
      });

      print("All cuisines added successfully");
    } catch (e) {
      print("Error adding cuisine: $e");
    }
  }

  void initState() {
    super.initState();
    Future.microtask(() => addtransfatthai());
  }
  @override
  Widget build(BuildContext context) {
    // 📱 Screen dimensions
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    // 📏 Sizes based on screen
    final imageHeight = screenHeight * 0.25;
    final imageWidth = screenWidth * 0.4;
    final cardRadius = screenWidth * 0.025;

    final titleFontSize = screenWidth * 0.08;
    final subtitleFontSize = screenWidth * 0.05;
    final textFontSize = screenWidth * 0.035;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Trans Fat',
          style: TextStyle(
            fontSize: titleFontSize,
            fontWeight: FontWeight.bold,
            color: Colors.green.shade800,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Subtitle
            Padding(
              padding: EdgeInsets.only(
                left: screenWidth * 0.05,
                top: screenHeight * 0.015,
              ),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Food Categories To Avoid',
                  style: TextStyle(
                    fontSize: subtitleFontSize,
                    color: Colors.green.shade800,
                  ),
                ),
              ),
            ),
            SizedBox(height: screenHeight * 0.025),

            // Row 1
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.push(context,
                            MaterialPageRoute(builder: (context) => pohpihatod()));
                      },
        child: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance.collection('thai_transfat').doc('Poh Pia Tod').snapshots(),
    builder: (context, snapshot) {
      final data = snapshot.data?.data() as Map<String, dynamic>?;
      final imagePath = data?['image'] ?? 'assets20/images20/gai.jpeg';
      return Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(cardRadius),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(cardRadius),
          child: Image.asset(
            'assets20/images20/gai.jpeg',
            height: imageHeight,
            width: imageWidth,
            fit: BoxFit.cover,
          ),
        ),
      );
    }
        )
                    ),
                    SizedBox(height: screenHeight * 0.01),
                    Text(
                      'Poh Pia Tod',
                      style: TextStyle(
                        fontSize: textFontSize,
                        color: Colors.green.shade800,
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.push(context,
                            MaterialPageRoute(builder: (context) => thaigo()));
                      },
    child: StreamBuilder<DocumentSnapshot>(
    stream: FirebaseFirestore.instance.collection('thai_transfat').doc('Gai Tod').snapshots(),
    builder: (context, snapshot) {
      final data = snapshot.data?.data() as Map<String, dynamic>?;
      final imagePath = data?['image'] ?? 'assets20/images20/gai.jpeg';
      return Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(cardRadius),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(cardRadius),
          child: Image.asset(
            'assets20/images20/gai.jpeg',
            height: imageHeight,
            width: imageWidth,
            fit: BoxFit.cover,
          ),
        ),
      );
    }
    )
                    ),
                    SizedBox(height: screenHeight * 0.01),
                    Text(
                      'Gai Tod',
                      style: TextStyle(
                        fontSize: textFontSize,
                        color: Colors.green.shade800,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: screenHeight * 0.02),

            // Row 2
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.push(context,
                            MaterialPageRoute(builder: (context) => mamanoodles()));
                      },
        child: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance.collection('thai_transfat').doc('Mama Noodles').snapshots(),
    builder: (context, snapshot) {
      final data = snapshot.data?.data() as Map<String, dynamic>?;
      final imagePath = data?['image'] ?? 'assets20/images20/noodles.jpeg';
      return Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(cardRadius),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(cardRadius),
          child: Image.asset(
            'assets20/images20/noodles.jpeg',
            height: imageHeight,
            width: imageWidth,
            fit: BoxFit.cover,
          ),
        ),
      );
    }
    )
                    ),
                    SizedBox(height: screenHeight * 0.01),
                    Text(
                      'Mama Noodles',
                      style: TextStyle(
                        fontSize: textFontSize,
                        color: Colors.green.shade800,
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.push(context,
                            MaterialPageRoute(builder: (context) => thaiwafers()));
                      },
    child: StreamBuilder<DocumentSnapshot>(
    stream: FirebaseFirestore.instance.collection('thai_transfat').doc('Wafers').snapshots(),
    builder: (context, snapshot) {
      final data = snapshot.data?.data() as Map<String, dynamic>?;
      final imagePath = data?['image'] ?? 'assets20/images20/wafers.jpeg';
      return
      Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(cardRadius),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(cardRadius),
          child: Image.asset(
            'assets20/images20/wafers.jpeg',
            height: imageHeight,
            width: imageWidth,
            fit: BoxFit.cover,
          ),
        ),
      );

    }
    )


                    ),
                    SizedBox(height: screenHeight * 0.01),
                    Text(
                      'Wafers',
                      style: TextStyle(
                        fontSize: textFontSize,
                        color: Colors.green.shade800,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
