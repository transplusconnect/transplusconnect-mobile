import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get_storage/get_storage.dart';
import 'package:transplusconnect/core/config/providers.dart';

import '../apiService/parser_result.dart';
import '../models/user_model.dart';
import '../utils/app_constants.dart';




class UserNotifier extends StateNotifier<UserModel?> {
  Ref ref;

  UserNotifier({required this.ref}) :super(null);

  getUserInfo() async {

    final user = ref.read(userController);
    FetchData f = await user.getUserInfo();
    if (f.data != null) {
      UserModel us = UserModel.fromJson(f.data['data'][0]);
      state = us;
    }
  }

  initState(UserModel user) async {
    state = user;
  }

}