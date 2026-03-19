import 'package:examen_solarcalc/widget/champs_saisi.dart';
import 'package:examen_solarcalc/widget/couleurs.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const SolarCalc());
}

class SolarCalc extends StatelessWidget {
  const SolarCalc({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Examen SolarCalc",
      home: PageSolarCalc(),
    );
  }
}

class PageSolarCalc extends StatefulWidget {
  const PageSolarCalc({super.key});

  @override
  State<PageSolarCalc> createState() => _PageSolarCalcState();
}

class _PageSolarCalcState extends State<PageSolarCalc> {
  final TextEditingController champPuissance = TextEditingController();
  final TextEditingController champAmperage = TextEditingController();
  final TextEditingController champBatterie = TextEditingController();
  final TextEditingController champPuissanceSortie = TextEditingController();

  double? tempsMinimumCharge;
  double? tempsAutonomie;
  bool surcharge = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: secondaryColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        centerTitle: true,
        title: Text(
          "SolarCalc",
          style: GoogleFonts.kavoon(color: primaryColor, fontSize: 24),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(36.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ChampsSaisi(
              controller: champPuissance,
              textDuChamp: "Puissance panneau solaire (Watt)",
            ),
            SizedBox(height: 24),
            ChampsSaisi(
              controller: champAmperage,
              textDuChamp: "Amperage controlleur",
              surcharge: surcharge,
            ),
            SizedBox(height: 24),

            ChampsSaisi(
              controller: champBatterie,
              textDuChamp: "Capacite Batterie (AH)",
            ),
            SizedBox(height: 24),

            ChampsSaisi(
              controller: champPuissanceSortie,
              textDuChamp: "Puissance de Sortie",
            ),
            SizedBox(height: 24),

            ElevatedButton(
              onPressed: () {
                try {
                  final puissance = double.parse(champPuissance.text);
                  final capacite = double.parse(champBatterie.text);
                  final puissanceSortie = double.parse(
                    champPuissanceSortie.text,
                  );
                  if (puissance <= 0 || capacite <= 0 || puissanceSortie <= 0) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          "Les valeurs doivent etre superieures a zero",
                        ),
                        backgroundColor: accentColor,
                      ),
                    );
                    return;
                  }
                  final amperage = double.parse(champAmperage.text);
                  bool ilYaSurcharge = (puissance / 12) > amperage;

                  if (ilYaSurcharge) {
                    setState(() {
                      surcharge = true;
                    });
                  }

                  setState(() {
                    tempsMinimumCharge = (capacite * 12) / puissance;
                    tempsAutonomie = (capacite * 12) / puissanceSortie;
                    surcharge = ilYaSurcharge;
                  });
                } catch (e) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        "Veillez entrer des chiffres valides dans tous les champs",
                      ),
                      backgroundColor: accentColor,
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
                backgroundColor: primaryColor,
                foregroundColor: Colors.white,
              ),
              child: Text("Calculer", style: GoogleFonts.inter(fontSize: 14)),
            ),
            SizedBox(height: 32),
            Divider(),
            Row(
              children: [
                Text("Temps de charge min"),
                Container(
                  color: Colors.transparent,
                  height: 40,
                  child: VerticalDivider(
                    width: 16,
                    thickness: 1,
                    indent: 12,
                    endIndent: 12,
                  ),
                ),
                Text(
                  surcharge
                      ? "Surcharge"
                      : tempsMinimumCharge != null
                      ? "${tempsMinimumCharge!.toStringAsFixed(2)} h"
                      : "0 h",
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    color: surcharge ? accentColor : primaryColor,
                  ),
                ),
              ],
            ),
            Divider(),
            Row(
              children: [
                Text(
                  "Periode d'autonomie",
                  style: GoogleFonts.inter(fontSize: 14),
                ),
                Container(
                  color: Colors.transparent,
                  height: 40,
                  child: VerticalDivider(
                    width: 16,
                    thickness: 1,
                    indent: 12,
                    endIndent: 12,
                  ),
                ),
                Text(
                  surcharge
                      ? "Surcharge"
                      : tempsAutonomie != null
                      ? "${tempsAutonomie!.toStringAsFixed(2)} h"
                      : "0 h",
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    color: surcharge ? accentColor : primaryColor,
                  ),
                ),
              ],
            ),
            Divider(),
          ],
        ),
      ),
    );
  }
}
