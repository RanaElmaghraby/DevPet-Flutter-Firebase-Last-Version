import 'dart:async';
import 'package:material_ui/material_ui.dart';

class FishAnimation extends StatefulWidget {
  final int level;

  const FishAnimation({
    super.key,
    this.level = 1,
  });

  @override
  State<FishAnimation> createState() => _FishAnimationState();
}

class _FishAnimationState extends State<FishAnimation> {

  bool isUp = false;
  late Timer timer;

  @override
  void initState() {
    super.initState();

    timer = Timer.periodic(
      const Duration(seconds: 2),
      (timer) {
        setState(() {
          isUp = !isUp;
        });
      },
    );
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    String fishImage;

    if (widget.level == 1) {
      fishImage = 'assets/images/fish_logo.png';
    } else if (widget.level == 2) {
      fishImage = 'assets/images/Cool_Fish.png';
    } else {
      fishImage = 'assets/images/Golden_Shark.png';
    }

    return LayoutBuilder(
      builder: (context, constraints) {

        final fishWidth = (constraints.maxWidth * 0.4).clamp(110.0, 190.0).toDouble();

        return AnimatedContainer(
          duration: const Duration(seconds: 2),
          curve: Curves.easeInOut,

          transform: Matrix4.translationValues(
            0,
            isUp ? -15 : 15,
            0,
          ),

          child: Image.asset(
            fishImage,
            width: fishWidth,
            fit: BoxFit.contain,
          ),
        );
      },
    );
  }
}
