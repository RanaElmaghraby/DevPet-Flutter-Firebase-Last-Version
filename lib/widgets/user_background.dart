import 'package:material_ui/material_ui.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../services/database_service.dart';
import '../screens/dashboard/dashboard_data.dart';
import 'background_widget.dart';

class UserBackground extends StatefulWidget {
  const UserBackground({super.key});

  @override
  State<UserBackground> createState() => _UserBackgroundState();
}

class _UserBackgroundState extends State<UserBackground> {
  late final Stream<DashboardData> userStream;

  @override
  void initState() {
    super.initState();

    final uid = FirebaseAuth.instance.currentUser!.uid;

    userStream = DatabaseService().getUserData(uid);
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<DashboardData>(
      stream: userStream,
      builder: (context, snapshot) {
        if (!snapshot.hasData || snapshot.hasError) {
          return const SizedBox.expand();
        }

        return BackgroundWidget(level: snapshot.data!.level);
      },
    );
  }
}
