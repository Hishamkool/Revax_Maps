import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Rexav Maps")),
      body: Column(children: [
            
        ],
      ),
      floatingActionButton: FloatingActionButton(child: Icon(Icons.add), onPressed: () {
        showDetails(context);
      }),
    );
  }
  
  Future<void> showDetails(BuildContext context) async{
     showBottomSheet(context: context, builder: (context) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [

          ],
        );
     },);
  }
}
