import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:transplusconnect/core/apiService/api_route.dart';
import 'package:transplusconnect/core/controllers/nature_controller.dart';
import 'package:transplusconnect/core/controllers/notification_controller.dart';
import 'package:transplusconnect/core/controllers/payment_controller.dart';
import 'package:transplusconnect/core/controllers/promotion_controller.dart';
import 'package:transplusconnect/core/controllers/transporter_controller.dart';
import 'package:transplusconnect/core/controllers/user_controller.dart';
import 'package:transplusconnect/core/models/create_order_model.dart';
import 'package:transplusconnect/core/models/nature_model.dart';
import 'package:transplusconnect/core/models/order_model.dart';
import 'package:transplusconnect/core/models/transporter_model.dart';
import 'package:transplusconnect/core/models/used_transporter_model.dart';
import 'package:transplusconnect/core/notifiers/create_order_notifier.dart';
import 'package:transplusconnect/core/notifiers/nature_notifier.dart';
import 'package:transplusconnect/core/notifiers/pending_order_notifier.dart';
import 'package:transplusconnect/core/notifiers/transporter_notifier.dart';
import 'package:transplusconnect/core/notifiers/used_transporter_model.dart';
import 'package:transplusconnect/core/repositories/nature_repository.dart';
import 'package:transplusconnect/core/repositories/notification_repository.dart';
import 'package:transplusconnect/core/repositories/payment_repository.dart';
import 'package:transplusconnect/core/repositories/promotion_repository.dart';
import 'package:transplusconnect/core/repositories/transporter_repository.dart';
import 'package:transplusconnect/core/repositories/user_repository.dart';

import '../apiService/dio_client.dart';
import '../controllers/connection_controller.dart';
import '../controllers/order_controller.dart';
import '../models/user_model.dart';
import '../notifiers/connection_notifier.dart';
import '../notifiers/transporter_assigned_orders.dart';
import '../notifiers/user_notifier.dart';
import '../repositories/order_repository.dart';

///Providers
final pageStateProvider = StateProvider<int>((ref) => 0);
final dio = Provider((ref) => DioClient(ApiRoute.baseAPIUrl));

//Repositories
final userRepository = Provider((ref) => UserRepository(ref));
final natureRepository = Provider((ref) => NatureRepository(ref));
final orderRepositoryProvider = Provider((ref) => OrderRepository(ref));
final paymentRepositoryProvider = Provider((ref) => PaymentRepository(ref));
final notificationRepositoryProvider = Provider((ref)=>NotificationRepository(ref));
final promotionRepositoryProvider = Provider((ref)=>PromotionRepository(ref));

final transporterRepository = Provider((ref) => TransporterRepository(ref));

//Controllers
final userController = Provider((ref) => UserController(ref));
final natureController = Provider((ref) => NatureController(ref));
final orderControllerProvider = Provider((ref) => OrderController(ref));
final transporterController = Provider((ref) => TransporterController(ref));
final paymentControllerProvider = Provider((ref) => PaymentController(ref));
final notificationController = Provider((ref)=>NotificationController(ref));
final promotionController = Provider((ref)=>PromotionController(ref));
final connectionController = Provider((ref)=>ConnectionController(ref));

// notifier
final transporterStateNotifier =
    StateNotifierProvider<TransporterNotifier, Transporter>(
      (ref) => TransporterNotifier(ref: ref),
    );
final naturesStateNotifier =
    StateNotifierProvider<NatureNotifier, List<Nature>?>(
      (ref) => NatureNotifier(ref: ref),
    );
final userStateNotifier = StateNotifierProvider<UserNotifier, UserModel?>(
  (ref) => UserNotifier(ref: ref),
);

final createOrderNotifier =
    StateNotifierProvider<CreateOrderNotifier, CreateOrderModel>(
      (ref) => CreateOrderNotifier(ref),
    );

final userTransPorterStaterNotifier =
StateNotifierProvider<UserTransporterNotifier, UserTransporterModel?>(
        (ref) => UserTransporterNotifier(ref),
);

final pendingOrderStateNotifierProvider =
StateNotifierProvider<PendingOrderNotifier, List<OrderModel>>(
        (ref) => PendingOrderNotifier(ref),
);

final currentTransporterOrdersNotifier =
StateNotifierProvider<TransporterAssignedOrdersStaterNotifier, List<OrderModel>>(
        (ref) => TransporterAssignedOrdersStaterNotifier(ref),
);

final connectionStateNotifier = StateNotifierProvider<ConnectionNotifier, bool>(
    (ref)=>ConnectionNotifier(ref: ref),
);
