import 'package:flutter/material.dart';
import 'widget/card_widget.dart';

class Module13Assignment extends StatelessWidget {
  const Module13Assignment({super.key});

  // Dummy data list
  final List<Map<String, String>> courses = const [
    {
      "img":
      "https://cdn.ostad.app/course/cover/2024-12-17T11-35-19.890Z-Course%20Thumbnail%2012.jpg",
      "title": "Full Stack Web Development with JavaScript (MERN)",
      "batch": "ব্যাচ ১১",
      "seat": "৬ সিট বাকি",
      "duration": "৬ দিন বাকি"
    },
    {
      "img":
      "https://cdn.ostad.app/course/cover/2024-12-19T15-48-52.487Z-Full-Stack-Web-Development-with-Python,-Django-&-React.jpg",
      "title": "Full Stack Web Development with Python, Django & React",
      "batch": "ব্যাচ ৬",
      "seat": "৮৬ সিট বাকি",
      "duration": "৪০ দিন বাকি"
    },
    {
      "img":
      "https://cdn.ostad.app/course/cover/2024-12-18T15-29-34.261Z-Untitled-1%20(23).jpg",
      "title": "Full Stack Web Development with ASP.Net Core",
      "batch": "ব্যাচ ৭",
      "seat": "৭৫ সিট বাকি",
      "duration": "৩৯ দিন বাকি"
    },
    {
      "img":
      "https://cdn.ostad.app/course/cover/2024-12-18T15-24-44.114Z-Untitled-1%20(21).jpg",
      "title": "SQA: Manual & Automated Testing",
      "batch": "ব্যাচ ১০",
      "seat": "৬৫ সিট বাকি",
      "duration": "৪১ দিন বাকি"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Assignment 13"),
        backgroundColor: Colors.transparent,
        centerTitle: true,
      ),
      body: LayoutBuilder(builder: (context, constraints) {
        // Screen width অনুযায়ী column সংখ্যা
        double ratio = 0.0;
        double width = constraints.maxWidth;

         if (width < 500) {
          ratio = 0.65; // medium screen
        } else {
          ratio = 0.80; // large screen
        }

        return GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            childAspectRatio: ratio, // এখন খুব strict নয়, Card flexible
          ),
          itemCount: courses.length,
          itemBuilder: (context, index) {
            final course = courses[index];
            return CardWidget(
              img: course["img"]!,
              title: course["title"]!,
              batch: course["batch"]!,
              seat: course["seat"]!,
              duration: course["duration"]!,
            );
          },
        );

      }),
      );
  }
}
