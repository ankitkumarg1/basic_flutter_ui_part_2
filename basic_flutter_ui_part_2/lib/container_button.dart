import 'package:material_ui/material_ui.dart';

class ContainerButton extends StatelessWidget {
  final VoidCallback action;
  final String title;
  final Color? color;

  const ContainerButton({
    super.key,
    this.color,
    required this.title,
    required this.action,
  });
  @override
  Widget build(BuildContext context) {
    return FilledButton(
      style: FilledButton.styleFrom(backgroundColor: color),
      onPressed: action,
      child: Text(title),
    );
  }
}
