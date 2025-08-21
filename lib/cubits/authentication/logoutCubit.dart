import 'package:e_demand/cubits/authentication/authenticationCubit.dart';
import 'package:e_demand/cubits/bookmarkCubits/bookmarkCubit.dart';
import 'package:e_demand/cubits/cart/getCartCubit.dart';
import 'package:e_demand/cubits/userDetailsCubit.dart' show UserDetailsCubit;
import 'package:e_demand/data/repository/authenticationRepository.dart';
import 'package:e_demand/utils/appQuickActions.dart';
import 'package:e_demand/utils/uiUtils.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

abstract class LogoutState {}

class LogoutInitial extends LogoutState {}

class LogoutLoading extends LogoutState {}

class LogoutSuccess extends LogoutState {}

class LogoutFailure extends LogoutState {}

class LogoutCubit extends Cubit<LogoutState> {
  final AuthenticationRepository authRepository;

  LogoutCubit(this.authRepository) : super(LogoutInitial());

  Future<void> logout(BuildContext context) async {
    emit(LogoutLoading());
    String fcmId = '';
    try {
      fcmId = await FirebaseMessaging.instance.getToken() ?? '';
    } catch (_) {}
    final error = await authRepository.logoutUser(
      fcmId: fcmId,
    );

    if (!error) {
      // Clear Cubits
      await UiUtils.clearUserData();
      context.read<AuthenticationCubit>().checkStatus();
      context.read<UserDetailsCubit>().clearCubit();
      context.read<CartCubit>().clearCartCubit();
      context.read<BookmarkCubit>().clearBookMarkCubit();

      AppQuickActions.createAppQuickActions();

      emit(LogoutSuccess());
    } else {
      emit(LogoutFailure());
    }
  }
}
