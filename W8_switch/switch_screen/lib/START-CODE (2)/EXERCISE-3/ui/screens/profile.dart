import 'package:flutter/material.dart';
import '../../model/profile_tile_model.dart';
import '../theme/theme.dart';
import '../../data/profile_data.dart';

class ProfileApp extends StatelessWidget {
  final ProfileData profileData;

  const ProfileApp({
    super.key,
    required this.profileData,
  });

  List<ProfileTile> getTileData() {
    return profileData.tiles
        .map(
          (item) => ProfileTile(
            icon: item.icon,
            title: item.title,
            data: item.value,
          ),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary.withAlpha(100),
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: const Text(
          'CADT student Profile',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const SizedBox(height: 40),

              // Profile Image
              CircleAvatar(
                radius: 60,
                backgroundImage: AssetImage(profileData.avatarUrl),
              ),

              const SizedBox(height: 20),

              // Profile Name
              Text(
                profileData.name,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),

              // Profile Position
              Text(
                profileData.position,
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 20),

              // Profile Information
              ...getTileData(),
            ],
          ),
        ),
      ),
    );
  }
}

class ProfileTile extends StatelessWidget {
  const ProfileTile({
    super.key,
    required this.icon,
    required this.title,
    required this.data,
  });

  final IconData icon;
  final String title;
  final String data;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Card(
        margin: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 4,
        ),
        child: ListTile(
          leading: Icon(
            icon,
            color: AppColors.primary,
          ),
          title: Text(title),
          subtitle: Text(data),
        ),
      ),
    );
  }
}
