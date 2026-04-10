import 'package:flutter/material.dart';
import 'package:notes_project/provider/note_provider.dart';
import 'package:provider/provider.dart';

import '../Theme/app_fonts.dart';

class Addata extends StatefulWidget {
  final String? title;
  final String? description;
  final bool isEdit;
  final int? index;
  const Addata({
    super.key,
    this.title,
    this.description,
    this.isEdit = false,
    this.index,
  });

  @override
  State<Addata> createState() => _AddataState();
}

class _AddataState extends State<Addata> {
  TextEditingController title_ctr = TextEditingController();
  TextEditingController des_ctr = TextEditingController();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    if (widget.isEdit) {
      title_ctr.text = widget.title ?? "";
      des_ctr.text = widget.description ?? "";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,

      appBar: AppBar(
        iconTheme: IconThemeData(color: Color(0xFF004d40)),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF57ebde), Color(0xFFaefb2a)],
            ),
          ),
        ),
        title: Text(
          widget.isEdit ? "Edit Note" : "Add Data",
          style: AppFonts().heading.copyWith(
            fontSize: 26,
            color: Color(0xFF004d40),
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 15),
            Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
              child: TextField(
                controller: title_ctr,
                decoration: InputDecoration(
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey),
                    borderRadius: BorderRadius.circular(13),
                  ),
                  hintText: "Title",

                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.green),
                    borderRadius: BorderRadius.circular(13),
                  ),
                ),
              ),
            ),
            SizedBox(height: 10),
            Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
              child: TextField(
                controller: des_ctr,
                maxLines: 15,
                decoration: InputDecoration(
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.grey),
                    borderRadius: BorderRadius.circular(13),
                  ),
                  hintText: "Description",

                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.green),
                    borderRadius: BorderRadius.circular(13),
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: 20),
              child: Container(
                height: 50,
                decoration: BoxDecoration(
                  borderRadius: BorderRadiusGeometry.circular(10),

                  gradient: LinearGradient(
                    colors: [Color(0xFF57ebde), Color(0xFFaefb2a)],
                  ),
                ),

                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    String title = title_ctr.text.trim();
                    String description = des_ctr.text.trim();

                    if (widget.isEdit) {
                      context.read<Noteprovider>().updat_note(
                        title,
                        description,
                        widget.index!,
                      );
                      Navigator.pop(context);
                    } else {
                      if (title.isNotEmpty || description.isNotEmpty) {
                        context.read<Noteprovider>().add_note(
                          title,
                          description,
                        );
                        Navigator.pop(context);
                      }
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadiusGeometry.circular(10),
                    ),
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                  ),
                  child: Text(
                    widget.isEdit ? "Update Note" : "Save Note",
                    style: AppFonts().heading.copyWith(
                      color: Color(0xFF004d40),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
