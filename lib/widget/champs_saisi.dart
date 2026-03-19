import 'package:examen_solarcalc/widget/couleurs.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ChampsSaisi extends StatelessWidget {

  final TextEditingController controller;
  final String textDuChamp;
  final bool surcharge;
  const ChampsSaisi({super.key, required this.controller, required this.textDuChamp,  this.surcharge=false});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      style: GoogleFonts.inter(fontSize: 14),
      decoration: InputDecoration(
        hintText: textDuChamp,
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            color:surcharge?accentColor: primaryColor
          )),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(
            color:surcharge?accentColor: primaryColor
          )
        ),
      ),
    );
  }
}