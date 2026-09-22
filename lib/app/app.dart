import 'package:flutter/material.dart';
import '../labs/lab_01_i_am_rich/i_am_rich_page.dart';
import '../labs/lab_02_mi_card/mi_card_page.dart';
import '../labs/lab_03_dice/dice_page.dart';
import '../labs/lab_04_magic_8_ball/magic_8_ball_page.dart';
import '../labs/lab_05_xylophone/xylophone_page.dart';
import '../labs/lab_06_quizzler/quizzler_page.dart';
import '../labs/lab_07_destini/destini_page.dart';
import '../labs/lab_08_bmi/bmi_input_page.dart';
import '../labs/lab_09_clima/clima_page.dart';

class FlutterLabsApp extends StatelessWidget {
  const FlutterLabsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Labs',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),
      home: const LabsHomePage(),
    );
  }
}

class LabsHomePage extends StatelessWidget {
  const LabsHomePage({super.key});

  static const labs = <({String title, String subtitle, Widget page})>[
    (
      title: 'Lab 1 - I Am Rich',
      subtitle: 'Images & basic widgets',
      page: IAmRichPage(),
    ),
    (title: 'Lab 2 - MiCard', subtitle: 'Card & ListTile', page: MiCardPage()),
    (title: 'Lab 3 - Dice', subtitle: 'State & random', page: DicePage()),
    (
      title: 'Lab 4 - Magic 8 Ball',
      subtitle: 'State & random',
      page: Magic8BallPage(),
    ),
    (
      title: 'Lab 5 - Xylophone',
      subtitle: 'Audio & buttons',
      page: XylophonePage(),
    ),
    (
      title: 'Lab 6 - Quizzler',
      subtitle: 'Model & state',
      page: QuizzlerPage(),
    ),
    (
      title: 'Lab 7 - Destini',
      subtitle: 'Branching story',
      page: DestiniPage(),
    ),
    (
      title: 'Lab 8 - BMI Calculator',
      subtitle: 'Components & navigation',
      page: BmiInputPage(),
    ),
    (
      title: 'Lab 9 - Clima',
      subtitle: 'API, JSON & location',
      page: ClimaPage(),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Flutter Labs',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: labs.length,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final lab = labs[index];

          return Card(
            elevation: 0,
            clipBehavior: Clip.antiAlias,
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 18,
                vertical: 8,
              ),
              leading: CircleAvatar(
                child: Text(
                  '${index + 1}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              title: Text(
                lab.title,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(lab.subtitle),
              ),
              trailing: const Icon(Icons.arrow_forward_ios_rounded),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => lab.page),
              ),
            ),
          );
        },
      ),
    );
  }
}
