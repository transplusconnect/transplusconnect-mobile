import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:transplusconnect/core/apiService/api_route.dart';
import 'package:transplusconnect/core/controllers/user_controller.dart';
import 'package:transplusconnect/core/repositories/user_repository.dart';

import '../apiService/dio_client.dart';


///Providers 

final pageStateProvider = StateProvider<int>((ref) => 0);
final dio = Provider((ref)=>DioClient(ApiRoute.baseAPIUrl));


//Repositories
final userRepository = Provider((ref)=>UserRepository(ref));

//Controllers
final userController = Provider((ref)=>UserController(ref));