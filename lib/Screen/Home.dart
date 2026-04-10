import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:notes_project/Screen/Add%20data.dart';
import 'package:notes_project/Screen/edit.dart';
import 'package:notes_project/Theme/app_fonts.dart';
import 'package:notes_project/provider/note_provider.dart';
import 'package:provider/provider.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<Noteprovider>().initialnote();
    context.read<Noteprovider>().isconnectivity();
  }

  final List<Color> noteColors = [
    Color(0xFFE8F5BD),
    Color(0xFFB2EBF2),
    Color(0xFFC8E6C9),
    Color(0xFFF8F3E1),
    Color(0xFFD1C4E9),
    Color(0xFF6FCF97),
    Color(0xFFFFCEE3),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],

      appBar: AppBar(
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF57ebde), Color(0xFFaefb2a)],
            ),
          ),
        ),
        title: Text(
          "Notes",
          style: AppFonts().heading.copyWith(
            fontSize: 26,
            color: Color(0xFF004d40),
          ),
        ),
      ),
      body: Consumer<Noteprovider>(
        builder: (context, provider, child) {
          var data = provider.getdata();
          if (data.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Lottie.asset(
                    "assets/lottie/Searching.json",
                    height: 200,
                    width: 300,
                    fit: BoxFit.contain,
                  ),
                  Text(
                    "No Note Created!",
                    style: AppFonts().heading.copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            );
          }
          return GridView.builder(
            padding: EdgeInsets.all(10),
            itemCount: data.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 1,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            itemBuilder: (context, index) {
              var item = data[index];
              return InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Edit(index: index)),
                  );
                },
                child: Material(
                  elevation: 1.0,
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: noteColors[index % noteColors.length],
                      border: Border.all(color: Colors.green, width: 0.2),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: noteColors[index % noteColors.length]
                              .withOpacity(0.5),
                          offset: Offset(1, 2),
                          blurRadius: 6,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item['title'],
                          maxLines: 1,
                          style: AppFonts().heading.copyWith(fontSize: 15),
                        ),
                        SizedBox(height: 7),
                        Text(
                          item['description'],
                          maxLines: 5,
                          style: AppFonts().heading.copyWith(
                            fontSize: 12,
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Spacer(),
                        Text(
                          item['col_time'],
                          maxLines: 1,
                          style: AppFonts().heading.copyWith(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Color(0xFFaefb2a),

        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Addata()),
          );
        },
        child: Icon(Icons.add, color: Colors.black),
      ),
    );
  }
}
