import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:transplusconnect/core/models/transporter_model.dart';
import 'package:transplusconnect/core/models/used_transporter_model.dart';

class UsedTransporterNotifier extends StateNotifier<UsedTransporterModel?>{
  UsedTransporterNotifier():super(null);


  initTransporter(UsedTransporterModel transporter){

    state = transporter;
  }


}