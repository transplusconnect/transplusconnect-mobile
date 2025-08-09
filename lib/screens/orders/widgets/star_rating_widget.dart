import 'package:flutter/material.dart';
import 'package:transplusconnect/gen/assets.gen.dart';

class StarRatingWidget extends StatefulWidget {
  const StarRatingWidget({super.key, required this.onChangedRate});
  final void Function(int rate) onChangedRate;

  @override
  State<StarRatingWidget> createState() => _StarRatingWidgetState();
}

class _StarRatingWidgetState extends State<StarRatingWidget> {
  int rate = -1;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        5,
        (index) => Padding(
          padding: const EdgeInsets.all(8.0),
          child: InkWell(
            borderRadius: BorderRadius.circular(10),
            onTap: () {
              setState(() {
                rate = index;
              });
              widget.onChangedRate(rate);
            },
            child:
                (index <= rate)
                    ? Assets.svgs.starBold.svg()
                    : Assets.svgs.star.svg(),
          ),
        ),
      ),
    );
  }
}
