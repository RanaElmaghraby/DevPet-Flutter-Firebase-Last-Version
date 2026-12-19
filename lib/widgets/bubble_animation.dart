import 'dart:async';
import 'package:material_ui/material_ui.dart';
import '../../core/theme/app_colors.dart';

class BubbleAnimation extends StatefulWidget {
  const BubbleAnimation({super.key});

  @override
  State<BubbleAnimation> createState() => _BubbleAnimationState();
}

class _BubbleAnimationState extends State<BubbleAnimation> {

  bool isUp = false;
  late Timer timer;

  @override
  void initState() {
    super.initState();

    timer = Timer.periodic(const Duration(seconds: 2), (timer) {
      setState(() {
        isUp = !isUp;
      });
    });
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return LayoutBuilder(
      builder: (context, constraints) {

        // Calculate bubble sizes based on available width
        final bubbleSize = (constraints.maxWidth * 0.045).clamp(10.0, 22.0).toDouble();
        final smallBubbleSize = bubbleSize * 0.6;

        // Calculate movement distance
        final movement = (constraints.maxWidth * 0.035).clamp(8.0, 18.0).toDouble();
        
        // Reserve enough space for vertical movement
        final animationHeight = bubbleSize + (movement * 2);

        return SizedBox(
          height: animationHeight,

          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [

              AnimatedContainer(
                duration: const Duration(seconds: 2),

                transform: Matrix4.translationValues(
                  0,
                  isUp ? -movement : movement,
                  0,
                ),

                width: bubbleSize,
                height: bubbleSize,

                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.bubble.withValues(alpha: 0.4),
                  border: Border.all(
                    color: AppColors.bubbleBorder,
                  ),
                ),
              ),

              AnimatedContainer(
                duration: const Duration(seconds: 2),

                transform: Matrix4.translationValues(
                  0,
                  isUp ? movement : -movement,
                  0,
                ),

                width: smallBubbleSize,
                height: smallBubbleSize,

                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.bubble.withValues(alpha: 0.4),
                  border: Border.all(
                    color: AppColors.bubbleBorder,
                  ),
                ),
              ),

            ],
          ),
        );
      },
    );
  }
}
