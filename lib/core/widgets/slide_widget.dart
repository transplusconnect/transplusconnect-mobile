import 'package:card_loading/card_loading.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sizer/sizer.dart';
import 'package:transplusconnect/core/config/app_routes.dart';
import 'package:transplusconnect/core/utils/app_color.dart';
import 'package:transplusconnect/core/widgets/app_text.dart';
import 'package:transplusconnect/gen/assets.gen.dart';
import 'package:transplusconnect/l10n/app_localizations.dart';

class SlideButton extends StatefulWidget {
  const SlideButton({super.key, this.title, this.onSlideEnd});
  final String? title;
  final void Function()? onSlideEnd;

  @override
  State<SlideButton> createState() => _SlideButtonState();
}

class _SlideButtonState extends State<SlideButton>
    with SingleTickerProviderStateMixin {
  double _position = 0;
  bool _isCompleted = false;
  late AnimationController _controller;
  late Animation<double> _animation;
  late double myWidth;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    myWidth = MediaQuery.of(context).size.width - 10.w;
  }

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _animation =
        Tween<double>(begin: 0, end: 0).animate(_controller)
          ..addListener(() {
            setState(() {
              _position = _animation.value;
            });
          })
          ..addStatusListener((status) {
            if (status == AnimationStatus.completed && _position == 0) {
              _isCompleted =
                  false; // Réinitialiser pour permettre d'autres tentatives
            }
          });
  }

  void _onPanUpdate(DragUpdateDetails details) {
    if (_isCompleted) return;

    setState(() {
      _position += details.delta.dx;
      _position = _position.clamp(0, myWidth - 70); // Limite du glissement
    });
  }

  void _onPanEnd(DragEndDetails details) {
    if (_position >= myWidth - 70) {
      setState(() {
        _isCompleted = true;
      });
      _onSlideComplete();
    } else {
      // Animation retour si le glissement n'est pas achevé
      _controller.reset();
      _controller.duration = const Duration(milliseconds: 600);
      Tween<double>(begin: _position, end: 0).animate(_controller);
      // ..addListener(() {
      //   setState(() {
      //     _position = animation.value;
      //   });
      // });
      _controller.forward();
    }
  }

  void _onSlideComplete() {
    if (widget.onSlideEnd != null) {
      widget.onSlideEnd!();
    } else {
      // context.go(AppRoute.register);
      context.go(AppRoute.startUpView);
    }
  }

  @override
  Widget build(BuildContext context) {
    final appLocalizations = AppLocalizations.of(context)!;

    return Stack(
      alignment: Alignment.centerLeft,
      children: [
        SizedBox(height: 75, width: myWidth),
        //
        Positioned(
          left: _position,
          child: Container(
            width: myWidth - _position,
            height: 75,
            decoration: BoxDecoration(
              color: AppColors.black100,
              borderRadius: BorderRadius.circular(40),
            ),
            child: CardLoading(
              height: 75,
              cardLoadingTheme: CardLoadingTheme(
                colorOne: AppColors.black300,
                colorTwo: AppColors.black400,
              ),
              width: myWidth - _position,
              borderRadius: BorderRadius.circular(40),
              curve: Curves.decelerate,
              child:
                  !(_position >= myWidth - 100)
                      ? Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Icon(
                              Icons.arrow_forward_ios_rounded,
                              color: AppColors.black100,
                              size: 20,
                            ),
                            Icon(
                              Icons.arrow_forward_ios_rounded,
                              color: AppColors.white100,
                              size: 20,
                            ),
                          ],
                        ),
                      )
                      : SizedBox(),
            ),
          ),
        ),

        Align(
          alignment: Alignment.center,
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 100),
            opacity:
                1 - (_position / (myWidth - 70)), // Diminue progressivement
            child: AppText(
              widget.title ?? appLocalizations.dragToBegin,
              weight: FontWeight.w600,
              size: 14,
              color: AppColors.white100,
            ),
          ),
        ),

        // Bouton glissant
        Positioned(
          left: _position,
          child: GestureDetector(
            onPanUpdate: _onPanUpdate,
            onPanEnd: _onPanEnd,
            child: Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                color: AppColors.orange500,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Assets.svgs.fastCar.svg(),
            ),
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
