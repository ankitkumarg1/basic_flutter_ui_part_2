import 'package:material_ui/material_ui.dart';
import 'package:basic_flutter_ui_part_2/scrollable_content.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => HomeViewState();
}

class HomeViewState extends State<HomeView> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Material UI Example',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: Scaffold(
        appBar: AppBar(title: const Text('Home')),
        body: ScrollableContent(),
      ),
    );
  }
}
