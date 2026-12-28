import 'package:material_ui/material_ui.dart';

class CardView extends StatelessWidget {
  const CardView({super.key, required this.url});

  final String url;

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: .all(.circular(10))),
      clipBehavior: .antiAlias,
      child: Center(
        child: Image.network(
          url,
          fit: BoxFit.cover,
          width: .infinity,
          height: .infinity,
        ),
      ),
    );
  }
}
