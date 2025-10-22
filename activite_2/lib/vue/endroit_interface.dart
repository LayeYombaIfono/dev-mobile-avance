

import 'package:activite_2/providers/endroits_utilisateurs.dart';
import 'package:activite_2/vue/ajout_endroit.dart';
import 'package:activite_2/widgets/endroits_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class EndroitInterface extends ConsumerWidget{
  const EndroitInterface({super.key});

  
  @override
  Widget build(BuildContext context, WidgetRef ref) {
   final endroitsUtilisateur = ref.watch(endroitsProvider); 
  

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 241, 241, 241),
        title: const Text('Mes endroits préférés', style: TextStyle(color: Colors.blueAccent),),
      actions: [
        IconButton(onPressed: (){
          Navigator.of(context).push(
            MaterialPageRoute(builder: (context)=> AjoutEndroit())
          );
        },
         
        icon: Icon(Icons.add, color: Colors.blueAccent, size: 18,),
        ),
        
        
      ],
      ),
      body: Padding(
        padding:  const EdgeInsets.all(8),
        child: EndroitsList(endroits: endroitsUtilisateur)
        ),
    );
  }

  
}