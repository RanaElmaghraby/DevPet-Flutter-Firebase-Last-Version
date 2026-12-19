import 'package:material_ui/material_ui.dart';

class BackgroundWidget extends StatelessWidget {
  final int level;

  const BackgroundWidget({
    super.key,
    required this.level,
  });

  @override
  Widget build(BuildContext context) {
    String backgroundImage;

    if (level == 1) {
      backgroundImage = 'assets/images/backgroundl1.png';
    } else if (level == 2) {
      backgroundImage = 'assets/images/backgroundl2.png';
    } else {
      backgroundImage = 'assets/images/backgroundl3.png';
    }

    return Container(
      width: double.infinity,
      height: double.infinity,

      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage(backgroundImage),
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
