import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/datasources/auth_remote_datasource.dart';
import '../../data/datasources/auth_local_datasource.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;

  AuthBloc({
    required this.remoteDataSource,
    required this.localDataSource,
  }) : super(AuthInitial()) {
    on<RequestOtpEvent>(_onRequestOtp);
    on<VerifyOtpEvent>(_onVerifyOtp);
    on<SignOutEvent>(_onSignOut);
  }

  Future<void> _onRequestOtp(RequestOtpEvent event, Emitter<AuthState> emit) async {
    print('AuthBloc: Processing RequestOtpEvent for ${event.email}');
    emit(AuthLoading());
    try {
      await remoteDataSource.requestOtp(event.email);
      print('AuthBloc: OTP Request Successful');
      emit(AuthOtpSent(event.email));
    } catch (e) {
      print('AuthBloc: OTP Request Failed: $e');
      emit(AuthError(e.toString()));
    }
  }

  Future<void> _onVerifyOtp(VerifyOtpEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final response = await remoteDataSource.verifyOtp(event.email, event.otp);
      await localDataSource.saveToken(response.accessToken);
      emit(const AuthAuthenticated('dummy_token_or_read_from_storage'));
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }

  Future<void> _onSignOut(SignOutEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      await remoteDataSource.signOut();
      await localDataSource.clearToken();
      emit(AuthUnauthenticated());
    } catch (e) {
      emit(AuthError(e.toString()));
    }
  }
}
