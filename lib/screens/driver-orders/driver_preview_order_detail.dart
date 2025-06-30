
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/utils/app_color.dart';
import '../../core/widgets/circula_app_bar_botton.dart';
import '../../l10n/app_localizations.dart';

class DriverPreviewOrderDetail extends ConsumerStatefulWidget {
  const DriverPreviewOrderDetail({super.key});

  @override
  ConsumerState<DriverPreviewOrderDetail> createState() => _DriverPreviewOrderDetailState();
}

class _DriverPreviewOrderDetailState extends ConsumerState<DriverPreviewOrderDetail> {
  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;

    return SafeArea(
      top: false,
        child: Scaffold(
          appBar: AppBar(
            leading: Padding(
              padding: const EdgeInsets.all(4.0),
              child: CircularAppBarBotton(
                onTap: () {
                  context.go('/');
                },
              ),
            ),
            title: Text(
              appLocalizations.orderDetails,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: AppColors.black400,
              ),
            ),
          ),
      body: Column(

      ),
    ));
  }
}
