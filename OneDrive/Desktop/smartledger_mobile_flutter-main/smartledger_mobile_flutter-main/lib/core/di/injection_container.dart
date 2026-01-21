import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smartledger_ai_flutter/core/network/dio_client.dart';
import 'package:smartledger_ai_flutter/core/storage/token_storage.dart';
import 'package:smartledger_ai_flutter/features/auth/data/datasources/auth_local_datasource.dart';
import 'package:smartledger_ai_flutter/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:smartledger_ai_flutter/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:smartledger_ai_flutter/features/smart_uploads/data/datasources/smart_uploads_remote_datasource.dart';
import 'package:smartledger_ai_flutter/features/smart_uploads/presentation/bloc/smart_uploads_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  //! Features - Auth
  // Bloc
  sl.registerFactory(
    () => AuthBloc(
      remoteDataSource: sl(),
      localDataSource: sl(),
    ),
  );

  // Data Sources
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(dioClient: sl()),
  );
  sl.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(tokenStorage: sl()),
  );

  // Integrations Feature
  sl.registerFactory(() => SmartUploadsBloc(remoteDataSource: sl()));
  sl.registerLazySingleton<SmartUploadsRemoteDataSource>(() => SmartUploadsRemoteDataSourceImpl(dioClient: sl()));
  
  //! Core
  sl.registerLazySingleton(() => TokenStorage());
  sl.registerLazySingleton<GlobalKey<NavigatorState>>(() => GlobalKey<NavigatorState>());
  sl.registerLazySingleton(() => DioClient(tokenStorage: sl(), onUnauthorized: () {
     final navigatorKey = sl<GlobalKey<NavigatorState>>();
     navigatorKey.currentState?.pushNamedAndRemoveUntil('/login', (route) => false);
  }));

  //! External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);
}
