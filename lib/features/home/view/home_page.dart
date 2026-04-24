import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ping_me/features/home/bloc/home_bloc.dart';
import 'package:ping_me/features/home/repository/home_repository.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: "Logout",
            onPressed: () async {
              final shouldLogout = await showDialog<bool>(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text("Logout"),
                  content: const Text("Are you sure you want to logout?"),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context, false),
                      child: const Text("Cancel"),
                    ),
                    ElevatedButton(
                      onPressed: () => Navigator.pop(context, true),
                      child: const Text("Logout"),
                    ),
                  ],
                ),
              );

              if (shouldLogout == true) {
                await FirebaseAuth.instance.signOut();
              }
            },
          ),
        ],
        title: const Text("Home"),
        automaticallyImplyLeading: false,
      ),
      body: BlocProvider(
        create: (context) =>
            HomeBloc(repository: context.read<HomeRepository>())
              ..add(LoadUsers()),
        child: BlocConsumer<HomeBloc, HomeState>(
          listener: (context, state) {},
          builder: (context, state) {
            if (state.status == HomeStatus.loading) {
              return Center(child: CircularProgressIndicator());
            }
            if (state.status == HomeStatus.success) {
              return ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: state.users!.length,
                itemBuilder: (context, index) {
                  final user = state.users![index];

                  return Card(
                    elevation: 2,
                    margin: const EdgeInsets.only(bottom: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),

                      // 👤 Avatar
                      leading: CircleAvatar(
                        radius: 22,
                        backgroundColor: Colors.blue.shade100,
                        child: Text(
                          user['email'][0].toUpperCase(),
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.blue,
                          ),
                        ),
                      ),

                      // 📧 Email
                      title: Text(
                        user['email'],
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),

                      subtitle: const Text("Tap to start chat"),

                      trailing: const Icon(Icons.chat_bubble_outline),

                      onTap: () {
                        // next: chat screen
                        final receiverId = user['uid'];

                        context.push('/chat', extra: receiverId);
                      },
                    ),
                  );
                },
              );
            }
            if (state.status == HomeStatus.failure) {
              return Center(child: Text(state.errorMessage!));
            }

            return const SizedBox();
          },
        ),
      ),
    );
  }
}
