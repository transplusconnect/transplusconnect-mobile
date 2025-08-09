import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:transplusconnect/core/apiService/parser_result.dart';
import 'package:transplusconnect/core/config/providers.dart';
import 'package:transplusconnect/core/models/transporter_model.dart';
import 'package:transplusconnect/core/models/used_transporter_model.dart';
import 'package:transplusconnect/core/utils/app_func.dart';

class UserTransporterNotifier extends StateNotifier<UserTransporterModel?>{
  Ref ref;
  UserTransporterNotifier(this.ref):super(null);


  getUserTransporter()async{
    final transporterCont = ref.read(transporterController);
    FetchData f = await transporterCont.getUserTransporter();
    if(f.data != null){
      UserTransporterModel transporter = userTransporterModelFromJson(jsonEncode(f.data['data']));
      state = transporter;
    }else{
      logd(f.error);
    }

  }


  initTransporter(UserTransporterModel transporter){
    state = transporter;
  }


}