import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext c1) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: jejeColors.stoneGrey,
          title: Column(
            children: [
              Text(
                "Hello Jumana, ",
                style: TextStyle(
                  color: const Color.fromARGB(255, 59, 58, 58),
                  fontSize: 20,
                ),
              ),
              Text(
                "You have work to do",
                style: TextStyle(
                  color: const Color.fromARGB(255, 105, 105, 104),
                  fontSize: 10,
                ),
              ),
            ],
          ),
          actions: [
            Icon(Icons.notifications_active),
            SizedBox(width: 10),
            Icon(Icons.menu),
          ],
        ),
        body: Padding(
          padding: EdgeInsets.only(top: 15, left: 15, right: 15),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.max,
              children: [
                customcard(),
                customtaskcard(),
                SizedBox(height: 10),
                Row(
                  children: [
                    add("Add more", Icons.add),
                    add("See the past tasks", Icons.search),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class cards extends StatelessWidget {
  const cards(
    this.text1,
    this.text2,
    this.iconData,
    this.backgroundcolor, {
    super.key,
  });

  final String text1;
  final String text2;
  final IconData iconData;
  final Color backgroundcolor;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: EdgeInsets.all(10),
        width: 230,
        height: 100,
        decoration: BoxDecoration(
          color: backgroundcolor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(iconData),
            SizedBox(height: 25),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(text1, style: TextStyle(fontSize: 15)),
                Text(text2, style: TextStyle(fontSize: 15)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class customcard extends StatelessWidget {
  const customcard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            cards("Today", "6", Icons.notifications, jejeColors.iceBlue),

            cards("Scheduled", "5", Icons.hourglass_bottom, jejeColors.iceBlue),
          ],
        ),
        SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            cards("All", "14", Icons.chat, jejeColors.iceBlue),
            cards("Overdue", "3", Icons.warning_sharp, jejeColors.iceBlue),
          ],
        ),
      ],
    );
  }
}

class taskcard extends StatelessWidget {
  const taskcard(
    this.text1,
    this.icon1,
    this.icon2,
    this.backcolor,
    this.text2,
  );

  final String text1;
  final String text2;
  final IconData icon1;
  final IconData icon2;
  final Color backcolor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(left: 20, right: 20, top: 15, bottom: 15),
      width: double.infinity,
      decoration: BoxDecoration(
        color: backcolor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(icon1),
          Text(text1, style: TextStyle(fontSize: 15)),
          Text(text2, textAlign: TextAlign.end, style: TextStyle(fontSize: 10)),
          Icon(icon2),
        ],
      ),
    );
  }
}

class customtaskcard extends StatelessWidget {
  const customtaskcard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        Text(
          "Today's Tasks : ",
          style: TextStyle(fontSize: 25, decoration: TextDecoration.underline),
        ),
        taskcard(
          "Gym (upper day)",
          Icons.circle,
          Icons.settings,
          jejeColors.pinkBlush,
          "Today, 7:00pm",
        ),
        SizedBox(height: 10),
        taskcard(
          "Cinema with Friends",
          Icons.circle_outlined,
          Icons.settings,
          jejeColors.pinkBlush,
          "Today, 11:30pm",
        ),
        SizedBox(height: 10),
        taskcard(
          "Finish your project",
          Icons.circle_outlined,
          Icons.settings,
          jejeColors.pinkBlush,
          "Deadline 4:00am",
        ),
      ],
    );
  }
}

class add extends StatelessWidget {
  const add(this.text1, this.icon1, {super.key});

  final String text1;
  final IconData icon1;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SizedBox(width: 10),
        Container(
          padding: EdgeInsets.only(top: 10, bottom: 10, right: 10),
          width: 220,
          height: 90,
          decoration: BoxDecoration(
            color: jejeColors.softYellow,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Column(
            children: [
              Icon(icon1),
              SizedBox(height: 10),
              Text(text1, style: TextStyle(fontSize: 12)),
            ],
          ),
        ),
      ],
    );
  }
}

class jejeColors {
  static Color periwinkleBlue = Color.fromARGB(255, 90, 114, 95);
  static Color softYellow = Color.fromARGB(255, 225, 219, 170);
  static Color mintGreen = Color.fromARGB(255, 130, 173, 161);
  static Color pinkBlush = Color.fromARGB(255, 235, 197, 229);
  static Color iceBlue = Color.fromARGB(255, 206, 213, 163);
  static Color royalBlue = Color.fromARGB(255, 200, 207, 145);
  static Color snowWhite = Color.fromARGB(255, 230, 243, 170);
  static Color stoneGrey = Color.fromARGB(255, 156, 181, 235);
  static Color transparent = Color.fromARGB(0, 107, 152, 138);
  static var purple;
  static var sWhite;
}
