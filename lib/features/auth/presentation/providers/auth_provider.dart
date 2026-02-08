import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/services/api_service.dart';
import '../../../../core/config/app.dart';
import '../../../../core/models/user_session.dart';
import '../../data/models/user_model.dart';
import '../../data/models/login_response_model.dart';
import '../../data/repositories/auth_repository.dart';

// Server Provider
final serverProvider = Provider<Server>((ref) {
  return Server.instance;
});

// Auth Repository Provider
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final server = ref.watch(serverProvider);
  return AuthRepository(server);
});

// Auth State
class AuthState {
  final UserSession? session;
  final bool isLoading;
  final bool isSessionLoading;
  final String? error;

  AuthState({
    this.session,
    this.isLoading = false,
    this.isSessionLoading = true,
    this.error,
  });

  bool get isAuthenticated => session != null && session!.isAuthenticated;
  bool get isReady => !isSessionLoading; // Session has finished loading
  
  UserModel? get user {
    if (session == null) return null;
    return UserModel(
      id: session!.userId,
      name: session!.name,
      email: session!.email,
      phone: session!.phone,
      gender: session!.gender,
      employeeCode: session!.employeeCode,
      profilePicture: session!.profilePicture,
      hrmId: session!.hrmId,
      departmentId: session!.departmentId,
      designationId: session!.designationId,
      wing: session!.wing,
      address: session!.address,
      emailVerifiedAt: session!.emailVerifiedAt,
      userType: session!.userType,
      isActive: session!.isActive,
      createdAt: session!.createdAt,
      updatedAt: session!.updatedAt,
    );
  }

  String? get token => session?.accessToken;

  AuthState copyWith({
    UserSession? session,
    bool? isLoading,
    bool? isSessionLoading,
    String? error,
  }) {
    return AuthState(
      session: session ?? this.session,
      isLoading: isLoading ?? this.isLoading,
      isSessionLoading: isSessionLoading ?? this.isSessionLoading,
      error: error,
    );
  }
}

// Auth Notifier
class AuthNotifier extends StateNotifier<AuthState> {
  final AuthRepository _repository;

  AuthNotifier(this._repository) : super(AuthState(isSessionLoading: true)) {
    _loadSession();
  }

  Future<void> _loadSession() async {
    try {
      final session = await App.getCurrentSession();

      if (session.isAuthenticated) {
        state = AuthState(
          session: session,
          isSessionLoading: false,
        );
      } else {
        state = AuthState(isSessionLoading: false);
      }
    } catch (e) {
      // Session load failed, user needs to login
      state = AuthState(isSessionLoading: false);
    }
  }

  Future<bool> login(String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final response = await _repository.login(email, password);

      if (response.status && response.data != null) {
        // Create UserSession from login response
        final user = response.data!.user;
        final session = UserSession(
          accessToken: response.data!.token,
          userId: user.id,
          email: user.email,
          name: user.name,
          phone: user.phone,
          gender: user.gender,
          employeeCode: user.employeeCode,
          profilePicture: user.profilePicture,
          hrmId: user.hrmId,
          departmentId: user.departmentId,
          designationId: user.designationId,
          wing: user.wing,
          address: user.address,
          emailVerifiedAt: user.emailVerifiedAt,
          userType: user.userType,
          isActive: user.isActive,
          createdAt: user.createdAt,
          updatedAt: user.updatedAt,
        );

        // Save session using App.setCurrentSession
        await App.setCurrentSession(session);

        state = AuthState(
          session: session,
          isLoading: false,
          isSessionLoading: false,
        );

        return true;
      } else {
        state = state.copyWith(
          isLoading: false,
          error: response.message,
        );
        return false;
      }
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
      return false;
    }
  }

  Future<void> logout() async {
    await App.logOut();
    state = AuthState(isSessionLoading: false);
  }
}

// Auth Provider
final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  final repository = ref.watch(authRepositoryProvider);
  return AuthNotifier(repository);
});
