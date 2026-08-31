import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/user_model.dart';
import '../../domain/entities/user.dart';

final userProvider = Provider<UserProfile>((ref) {
  return UserModel.mock().toEntity();
});
