import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/profile_bloc.dart';
import '../bloc/profile_event.dart';
import '../bloc/profile_state.dart';
import '../repositories/profile_repository.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ProfileBloc(ProfileRepository()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Lab 10: Profile (Post 1)'),
          centerTitle: true,
        ),
        body: BlocBuilder<ProfileBloc, ProfileState>(
          builder: (context, state) {
            if (state is ProfileInitial) {
              return Center(
                child: ElevatedButton(
                  onPressed: () {
                    context.read<ProfileBloc>().add(const LoadProfile(1));
                  },
                  child: const Text('Load post 1'),
                ),
              );
            }

            if (state is ProfileLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is ProfileLoaded) {
              final p = state.profile;
              return Padding(
                padding: const EdgeInsets.all(16),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('userId: ${p.userId}'),
                      Text('id: ${p.id}'),
                      const SizedBox(height: 16),
                      const Text(
                        'Title:',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(p.title),
                      const SizedBox(height: 16),
                      const Text(
                        'Body:',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(p.body),
                    ],
                  ),
                ),
              );
            }

            if (state is ProfileError) {
              return Center(
                child: Text(
                  'Error: ${state.message}',
                  style: const TextStyle(color: Colors.red),
                  textAlign: TextAlign.center,
                ),
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
