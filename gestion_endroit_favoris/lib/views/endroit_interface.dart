import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gestion_endroit_favoris/providers/endroits_provider.dart';
import 'package:gestion_endroit_favoris/views/ajout_endroit.dart';
import 'package:gestion_endroit_favoris/widgets/endroits_list.dart';

class EndroitInterface extends ConsumerWidget{
  @override
  Widget build(BuildContext context, WidgetRef ref) {
   final endroits = ref.watch(endroitsProvider);

   return Scaffold(
     backgroundColor: Colors.white,
     appBar: AppBar(
       backgroundColor: Colors.white70,
       title: Text('Mes endroits préférés', style: TextStyle(color: Colors.blue, fontSize: 18),),
       actions: [
         IconButton(onPressed: (){
          Navigator.of(context).push(MaterialPageRoute(builder: (_)=> AjoutEndroit()));
         },
             icon: Icon(Icons.add, size: 30,))
         ],
       ),
     body: Padding(
       padding: const EdgeInsets.all(8.0),
       child: EndroitsList(endroits: endroits),
     ),
   );
  }


}