import 'package:material_ui/material_ui.dart';

import 'package:basic_flutter_ui_part_2/cardview.dart';

class GridViewScreen extends StatelessWidget {
  const GridViewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 200,
      child: GridView.count(
        shrinkWrap: true,
        scrollDirection: Axis.horizontal,
        crossAxisCount: 1,
        children: List.generate(
          10,
          (index) =>
              CardView(url: 'https://picsum.photos/200/300?random=$index'),
        ),
      ),
    );
  }
}
