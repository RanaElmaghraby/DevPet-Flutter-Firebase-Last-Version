import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import '../../widgets/fish_animation.dart';
import '../../widgets/bubble_animation.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,

        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(
              'assets/images/sea_background.png',
            ),
            fit: BoxFit.cover,
          ),
        ),

        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight,
                    maxWidth: 500,
                  ),

                  child: Padding(
                    padding: const EdgeInsets.all(24),

                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [

                        Text(
                          'DevPet',
                          style: Theme.of(context)
                              .textTheme.headlineLarge,
                        ),

                        const SizedBox(height: 25),

                        const FishAnimation(),

                        const SizedBox(height: 20),

                        const BubbleAnimation(),

                        const SizedBox(height: 25),

                        Text(
                          'Learn, Build, and Solve Problems',
                          textAlign: TextAlign.center,
                          style: Theme.of(context) .textTheme.bodyMedium,),

                        const SizedBox(height: 10),

                        Text(
                          'Watch your little fish grow '
                          'with every achievement',
                          textAlign: TextAlign.center,
                          style: Theme.of(context) .textTheme.bodyMedium,),

                        const SizedBox(height: 35),

                        FractionallySizedBox(
                          widthFactor: 0.40,
                          child: 
                        ElevatedButton(
                          onPressed: () {context.go('/login');},
                          child: const Text('Login'),
                        ),
                        ),

                        const SizedBox(height: 12),
                        
                        FractionallySizedBox(
                          widthFactor: 0.40,
                          child:
                        OutlinedButton(
                          onPressed: () {context.go('/register');},
                          child: const Text('Create Account'),
                        ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
