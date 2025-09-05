import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../controller/datacontroller.dart';

class Home extends ConsumerWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context,WidgetRef ref) {
    final data = ref.watch(getDataProvider);

    print('build');
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        title: Center(child: const Text('Posts')),
    ),
   body:Column(
     children: [
       data.listpostmodel.isEmpty?const Center(child: CircularProgressIndicator(),)
       :Expanded(child:Stack(children: [
         ListView.builder(
             itemBuilder: (context, index) {
               return Card(
                 child: ListTile(
                   title: Text(data.listpostmodel[index].title.toString(),style: const TextStyle(fontWeight: FontWeight.bold),),
                   subtitle: Text(data.listpostmodel[index].body.toString()),
                   leading: Container(
                       alignment: Alignment.center,
                       width: 30,
                       height: 30,
                       decoration: BoxDecoration(
                           color: Colors.blueAccent,
                           borderRadius: BorderRadius.circular(50)),
                       child: Text(data.listpostmodel[index].id.toString())),
                 ),
               );
             },
             itemCount: data.listpostmodel.length,),
         Positioned(
             right: 10,
             bottom: 10,
             child:
             ElevatedButton(
               onPressed: () {},
               child: const Icon(Icons.add,color: Colors.blueAccent,size: 25,),
             ),
         ),
       ],
       ),),
     ],
   ),
    );
  }
}