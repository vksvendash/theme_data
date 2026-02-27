
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:theme/modaltheme.dart';

class ThemeDataScreen extends StatefulWidget {
  final VoidCallback onToggleTheme;
  ThemeDataScreen({required this.onToggleTheme ,super.key});

  @override
  State<ThemeDataScreen> createState() => _ThemeDataScreenState();
}

class _ThemeDataScreenState extends State<ThemeDataScreen> {
  bool isGrid=true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Themes"),
        centerTitle: true,
        actions: [
          IconButton(onPressed: () {
            setState(() {
              isGrid=!isGrid;
            });
          }, icon: Icon(Icons.receipt)),
          IconButton(onPressed:
          widget.onToggleTheme,
              icon: Icon(Icons.brightness_4,)),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.red),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.black,
                  ),
                  title: Text("vikash kumar"),
                  subtitle: Text("sharma"),
                )
            ),
            Row(
              children: [
                Icon(Icons.add),
                Text("Home")
              ],
            )
          ],
        ),
      ),

      body:isGrid? MasonryGridView.builder(
          padding: EdgeInsets.symmetric(horizontal: 15,vertical: 10),
        itemCount: theme.length,
          crossAxisSpacing: 5,
          mainAxisSpacing: 5,
          gridDelegate: SliverSimpleGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
          ),
          itemBuilder: (context, index) {
          final z=theme[index];
            return Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),border: Border.all(color: Colors.grey)
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(z.title,style: TextStyle(fontWeight: FontWeight.bold),),
                   Text(z.subtitle),
                ],
              ),
            );
          },):
          ListView.builder(
            itemCount: theme.length,
            itemBuilder: (context, index) {
              var y=theme[index];
            return ListTile(
              title: SizedBox(height: 25,child: Text(y.title)),
              subtitle: Text(y.subtitle),
            );
          },)
    );
  }
}








