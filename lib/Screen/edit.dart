import 'package:flutter/material.dart';
import 'package:notes_project/Screen/Add%20data.dart';
import 'package:notes_project/Service/database/Dbhelper.dart';
import 'package:notes_project/provider/note_provider.dart';
import 'package:provider/provider.dart';

import '../Theme/app_fonts.dart';

class Edit extends StatelessWidget {
  final int index;
  const Edit({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    return Consumer<Noteprovider>(
      builder: (context, provider, child) {
        var item = provider.getdata();
        if (index >= item.length) {
          return Scaffold(body: Center(child: Text("")));
        }
        var items = item[index];

        return Scaffold(
          appBar: AppBar(
            flexibleSpace: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF57ebde), Color(0xFFaefb2a)],
                ),
              ),
            ),

            leading: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(Icons.arrow_back, color: Color(0xFF004d40)),
            ),
            actions: [
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => Addata(
                        isEdit: true,
                        index: items[Dhelp.sr_no],
                        title: items[Dhelp.title],
                        description: items[Dhelp.des],
                      ),
                    ),
                  );
                },
                icon: Icon(Icons.edit, color: Color(0xFF004d40)),
              ),
              IconButton(
                onPressed: () {
                  Navigator.pop(context);
                  context.read<Noteprovider>().delete_note(items[Dhelp.sr_no]);
                },
                icon: Icon(Icons.delete, color: Color(0xFF004d40)),
              ),
            ],
          ),
          body: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF57ebde), Color(0xFFaefb2a)],
              ),
            ),
            child: Stack(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ListTile(
                      title: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Text(
                            items[Dhelp.title] ?? "NO title",
                            style: AppFonts().heading.copyWith(
                              fontSize: 20,
                              color: Color(0xFF004d40),
                            ),
                          ),

                          Text(
                            items[Dhelp.tim_dat] ?? "no data",
                            style: AppFonts().heading.copyWith(fontSize: 10),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                Positioned(
                  top: 100,
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Material(
                    elevation: 2.0,
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(30),
                      topLeft: Radius.circular(30),
                    ),

                    child: Container(
                      width: double.infinity,

                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          topRight: Radius.circular(30),
                          topLeft: Radius.circular(30),
                        ),
                      ),
                      child: SingleChildScrollView(
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 15,
                            vertical: 15,
                          ),
                          child: Text(
                            items[Dhelp.des] ?? "no des",
                            style: AppFonts().body.copyWith(
                              fontWeight: FontWeight.w400,
                              fontFamily: "Poppins",
                              letterSpacing: 0.2,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
