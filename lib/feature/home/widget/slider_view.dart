import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';

import '../../../core/utils/constimage.dart';

import 'package:material_ui/material_ui.dart';

import '../../../core/utils/color.dart';
import '../../../core/utils/style.dart';

class SliderView extends StatefulWidget {
  const SliderView({super.key});

  @override
  State<SliderView> createState() => _SliderViewState();
}

class _SliderViewState extends State<SliderView> {
  final List<int> items = [0, 1, 2, 3, 4];
  final List<Color> color = [
    AppColor.primaryColor,
    Colors.deepOrange,
    Colors.tealAccent,
    Colors.purpleAccent,
    Colors.cyanAccent,
  ];

  int currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CarouselSlider(
          items: items.map((i) {
            return Container(
              width: double.infinity,
              height: 135,
              decoration: BoxDecoration(
                color: color[i],
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text(
                    "Get Winter Discount\n20% Off\nFor Children",
                    style: AppStyle.buttonStyle,
                  ),
                  Image.asset(Constimage.imageSlider, width: 89, height: 140),
                ],
              ),
            );
          }).toList(),
          options: CarouselOptions(
            height: 140,
            viewportFraction: 1,
            autoPlay: true,
            enlargeFactor: 5,

            enlargeCenterPage: true,
            onPageChanged: (index, reason) {
              setState(() {
                currentPage = index;
              });
            },
          ),
        ),

        const SizedBox(height: 16),

        DotsIndicator(
          dotsCount: items.length,
          position: currentPage.toDouble(),
          decorator: const DotsDecorator(
            color: AppColor.grayColor,
            activeColor: AppColor.primaryColor,
            size: Size(8, 8),
            activeSize: Size(10, 10),
          ),
        ),
      ],
    );
  }
}
