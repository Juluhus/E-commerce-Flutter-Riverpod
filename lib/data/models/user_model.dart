import '../../domain/entities/user.dart';

class UserModel {
  const UserModel({
    required this.id,
    required this.fullName,
    required this.email,
    required this.avatarUrl,
    required this.memberSince,
  });

  final String id;
  final String fullName;
  final String email;
  final String avatarUrl;
  final String memberSince;

  factory UserModel.mock() {
    return const UserModel(
      id: 'user-001',
      fullName: 'Jean Dupont',
      email: 'jean@example.com',
      avatarUrl:
          'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?auto=format&fit=crop&w=400&q=80',
      memberSince: 'Membre depuis 2023',
    );
  }

  UserProfile toEntity() {
    return UserProfile(
      id: id,
      fullName: fullName,
      email: email,
      avatarUrl: avatarUrl,
      memberSince: memberSince,
    );
  }
}
