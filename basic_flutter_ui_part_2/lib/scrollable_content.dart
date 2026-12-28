import 'package:material_ui/material_ui.dart';
import 'package:basic_flutter_ui_part_2/gridview.dart';
import 'package:basic_flutter_ui_part_2/container_button.dart';

class ScrollableContent extends StatefulWidget {
  const ScrollableContent({super.key});

  @override
  State<StatefulWidget> createState() => _ScrollableContentState();
}

class _ScrollableContentState extends State<ScrollableContent> {
  bool listA = true;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: SingleChildScrollView(
        child: Column(
          children: List.generate(
            7,
            (index) => switch (index) {
              0 => ListTile(
                title: Text(
                  'Good Morning, Ankit Gupta',
                  style: TextStyle(fontSize: 20, fontWeight: .bold),
                ),
                subtitle: Text(
                  'Welcome to the App!',
                  style: TextStyle(fontSize: 16, fontWeight: .w300),
                ),
              ),
              1 => ListTile(
                title: Text(
                  'Scenery',
                  style: TextStyle(fontSize: 30, fontWeight: .bold),
                ),
              ),
              2 => const GridViewScreen(),
              3 => const SizedBox(height: 20),
              4 => Row(
                children: [
                  Expanded(
                    child: ContainerButton(
                      action: () {
                        setState(() {
                          listA = true;
                        });
                      },
                      title: 'List 1',
                      color: Colors.amber,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: ContainerButton(
                      action: () {
                        setState(() {
                          listA = false;
                        });
                      },
                      title: 'List 2',
                      color: Colors.red,
                    ),
                  ),
                ],
              ),
              5 => SizedBox(height: 20),
              6 => ListView.builder(
                scrollDirection: .vertical,
                itemCount: 10,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) => Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.network(
                    'https://picsum.photos/200/300?random=$listA ? $index : ($index + 10)',
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              _ => const SizedBox.shrink(),
            },
          ),
        ),
      ),
    );
  }
}
