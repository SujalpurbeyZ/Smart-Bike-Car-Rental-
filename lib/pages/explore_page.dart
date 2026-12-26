import 'package:material_ui/material_ui.dart';



class ExplorePage extends StatelessWidget {
  const ExplorePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      
      appBar: AppBar(title: const Text('Explore Vehicles')),
      
      body: const Center(
        child: Text(
          'Explore available cars and bikes',
          style: TextStyle(fontSize: 17),
        ),
      ),
    );
  }
}