import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/user.dart';
import '../../domain/enums/user_role.dart';
import 'package:uuid/uuid.dart';

class AuthState {
  final User? currentUser;
  final bool isAuthenticated;

  AuthState({
    this.currentUser,
    this.isAuthenticated = false,
  });

  AuthState copyWith({
    User? currentUser,
    bool? isAuthenticated,
  }) {
    return AuthState(
      currentUser: currentUser ?? this.currentUser,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
    );
  }
}

class AuthNotifier extends StateNotifier<AuthState> {
  final Uuid _uuid = const Uuid();

  AuthNotifier() : super(AuthState());

  void login(String name, UserRole role) {
    final user = User(
      id: _uuid.v4(),
      name: name,
      role: role,
    );

    state = AuthState(
      currentUser: user,
      isAuthenticated: true,
    );
  }

  void logout() {
    state = AuthState();
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier();
});

