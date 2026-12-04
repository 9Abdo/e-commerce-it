
import 'package:material_ui/material_ui.dart';

class CountButton extends StatelessWidget {
  const CountButton({super.key, required this.icon,required this.onTap});
  final void Function() onTap;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 26,

      decoration: BoxDecoration(border: BoxBorder.all(color: Colors.grey)),
      child: Center(
        child: GestureDetector(
          onTap:onTap,
          child: Icon(icon, size: 16),
        ),
      ),
    );
  }
}
