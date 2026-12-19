import 'package:material_ui/material_ui.dart';

import '../../core/theme/app_colors.dart';
import '../../models/github_repo_model.dart';
import '../../services/github_service.dart';
import '../../services/database_service.dart';
import '../../widgets/user_background.dart';

class BuildScreen extends StatefulWidget {
  const BuildScreen({super.key});

  @override
  State<BuildScreen> createState() => _BuildScreenState();
}

class _BuildScreenState extends State<BuildScreen> {
  final usernameController = TextEditingController();
  final repoController = TextEditingController();

  final usernameFormKey = GlobalKey<FormState>();
  final repoFormKey = GlobalKey<FormState>();

  final githubService = GithubService();
  final databaseService = DatabaseService();

  late Stream<Map<String, dynamic>> githubStream;

  bool isLoading = false;

  String? errorMessage;
  String? successMessage;

  @override
  void initState() {
    super.initState();
    githubStream = databaseService.getGithubData();
  }

  // Save GitHub account
  Future<void> saveAccount() async {
    if (isLoading) return;

    if (!usernameFormKey.currentState!.validate()) {
      return;
    }

    FocusScope.of(context).unfocus();

    setState(() {
      isLoading = true;
      errorMessage = null;
      successMessage = null;
    });

    try {
      final githubUser = await githubService.getUser(
        usernameController.text.trim(),
      );

      await databaseService.saveGithubAccount(
        githubUser,
      );

      if (!mounted) return;

      setState(() {
        successMessage = 'GitHub account saved!';
      });

    } catch (e) {
      if (!mounted) return;

      setState(() {
        errorMessage = e.toString();
      });

    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  // Verify and add project
  Future<void> addProject(int githubUserId) async {
    if (isLoading) return;

    if (!repoFormKey.currentState!.validate()) {
      return;
    }

    FocusScope.of(context).unfocus();

    setState(() {
      isLoading = true;
      errorMessage = null;
      successMessage = null;
    });

    try {
      final GithubRepoModel repo =
          await githubService.getRepository(
        repoController.text.trim(),
        expectedOwnerId: githubUserId,
      );

      final added = await databaseService.addProject(
        repo,
      );

      if (!mounted) return;

      setState(() {
        if (added) {
          successMessage = 'Project added successfully!';
          repoController.clear();
        } else {
          errorMessage = 'Project already added!';
        }
      });

    } catch (e) {
      if (!mounted) return;

      setState(() {
        errorMessage = e.toString();
      });

    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  @override
  void dispose() {
    usernameController.dispose();
    repoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,

      appBar: AppBar(
        title: const Text('Projects'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),

      body: Stack(
        fit: StackFit.expand,

        children: [
          const UserBackground(),

          SafeArea(
            child: StreamBuilder<Map<String, dynamic>>(
              stream: githubStream,

              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          'Unable to load projects',
                        ),

                        ElevatedButton(
                          onPressed: () {
                            setState(() {
                              githubStream =
                                  databaseService.getGithubData();
                            });
                          },
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  );
                }

                if (!snapshot.hasData) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                final data = snapshot.data!;

                final githubUserId =
                    (data['githubUserId'] as num?)?.toInt();

                final projects =
                    List<Map<String, dynamic>>.from(
                  data['completedProjects'] ?? [],
                );

                return SingleChildScrollView(
                  padding: const EdgeInsets.all(20),

                  child: Center(
                    child: Container(
                      constraints: const BoxConstraints(
                        maxWidth: 600,
                      ),

                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.stretch,

                        children: [
                          if (githubUserId == null)
                            buildAccountForm()
                          else ...[
                            buildProfileCard(data),

                            const SizedBox(height: 20),

                            buildProjectForm(githubUserId),
                          ],

                          const SizedBox(height: 15),

                          if (isLoading)
                            const Center(
                              child:
                                  CircularProgressIndicator(),
                            ),

                          if (errorMessage != null)
                            buildMessage(
                              errorMessage!,
                              Colors.red,
                            ),

                          if (successMessage != null)
                            buildMessage(
                              successMessage!,
                              Colors.green,
                            ),

                          if (githubUserId != null) ...[
                            const SizedBox(height: 25),

                            buildProjectsList(projects),
                          ],
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // Shared card design
  Widget buildCard(Widget child) {
    return Container(
      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(18),
      ),

      child: child,
    );
  }

  // First-time GitHub username form
  Widget buildAccountForm() {
    return buildCard(
      Form(
        key: usernameFormKey,

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,

          children: [
            const Icon(
              Icons.person,
              size: 60,
              color: AppColors.primary,
            ),

            const SizedBox(height: 15),

            const Text(
              'GitHub Profile',
              textAlign: TextAlign.center,

              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              'Enter your GitHub username once to add your projects.',
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 20),

            TextFormField(
              controller: usernameController,
              enabled: !isLoading,

              decoration: const InputDecoration(
                labelText: 'GitHub Username',
                hintText: 'your-username',
                prefixIcon: Icon(Icons.person_outline),
                border: OutlineInputBorder(),
              ),

              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Enter your GitHub username';
                }

                if (!GithubService.isValidUsername(value)) {
                  return 'Invalid GitHub username';
                }

                return null;
              },
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: isLoading ? null : saveAccount,
              child: const Text('Save GitHub Account'),
            ),
          ],
        ),
      ),
    );
  }

  // Saved GitHub profile
  Widget buildProfileCard(Map<String, dynamic> data) {
    final avatarUrl =
        data['githubAvatarUrl'] as String? ?? '';

    return buildCard(
      Row(
        children: [
          ClipOval(
            child: avatarUrl.isEmpty
                ? const Icon(Icons.person, size: 65)
                : Image.network(
                    avatarUrl,
                    width: 65,
                    height: 65,
                    fit: BoxFit.cover,

                    errorBuilder: (context, error, stack) {
                      return const Icon(
                        Icons.person,
                        size: 65,
                      );
                    },
                  ),
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  data['githubName'] ?? 'GitHub User',

                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),

                Text('@${data['githubUsername']}'),

                const SizedBox(height: 5),

                const Text(
                  'Account Saved',
                  style: TextStyle(
                    color: Colors.green,
                  ),
                ),
              ],
            ),
          ),

          const Icon(
            Icons.check_circle,
            color: Colors.green,
          ),
        ],
      ),
    );
  }

  // Add project form
  Widget buildProjectForm(int githubUserId) {
    return buildCard(
      Form(
        key: repoFormKey,

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,

          children: [
            const Text(
              'Add New Project',

              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              'Add a public repository from your saved GitHub account.',
            ),

            const SizedBox(height: 20),

            TextFormField(
              controller: repoController,
              enabled: !isLoading,

              decoration: const InputDecoration(
                labelText: 'Repository URL',
                hintText: 'https://github.com/user/repo',
                prefixIcon: Icon(Icons.link),
                border: OutlineInputBorder(),
              ),

              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Enter repository URL';
                }

                if (!GithubService.isValidRepoUrl(value)) {
                  return 'Invalid GitHub repository URL';
                }

                return null;
              },
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: isLoading
                  ? null
                  : () => addProject(githubUserId),

              child: const Text('Verify & Add Project'),
            ),
          ],
        ),
      ),
    );
  }

  // Saved projects
  Widget buildProjectsList(
    List<Map<String, dynamic>> projects,
  ) {
    return buildCard(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Text(
            'My Projects (${projects.length})',

            style: const TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),

          const SizedBox(height: 15),

          if (projects.isEmpty)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(20),

                child: Column(
                  children: [
                    Icon(
                      Icons.folder_outlined,
                      size: 50,
                      color: AppColors.primary,
                    ),

                    SizedBox(height: 10),

                    Text('No projects added yet'),
                  ],
                ),
              ),
            )
          else
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),

              itemCount: projects.length,

              itemBuilder: (context, index) {
                final project = projects[index];

                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(15),

                  decoration: BoxDecoration(
                    color: Colors.white.withValues(
                      alpha: 0.8,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),

                  child: Row(
                    children: [
                      const Icon(
                        Icons.folder,
                        color: AppColors.primary,
                        size: 30,
                      ),

                      const SizedBox(width: 12),

                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,

                          children: [
                            Text(
                              project['name'] ?? '',

                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: AppColors.primary,
                              ),
                            ),

                            const SizedBox(height: 5),

                            Text(
                              project['language'] ?? 'Unknown',
                            ),
                          ],
                        ),
                      ),

                      const Icon(
                        Icons.check_circle,
                        color: Colors.green,
                      ),
                    ],
                  ),
                );
              },
            ),
        ],
      ),
    );
  }

  // Success and error messages
  Widget buildMessage(String message, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),

      child: buildCard(
        Text(
          message.replaceFirst('Exception: ', ''),

          textAlign: TextAlign.center,

          style: TextStyle(
            color: color,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}