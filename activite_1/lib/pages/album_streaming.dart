import 'package:flutter/material.dart';

class AlbumStreaming extends StatelessWidget {
  final String tagStreaming;
  final String imageStream;
  final String nomString;
  final String chaineRadio;

  const AlbumStreaming({
    super.key,
    required this.tagStreaming,
    required this.imageStream,
    required this.nomString,
    required this.chaineRadio,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          nomString,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.deepPurple,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back, color: Colors.white),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.share, color: Colors.white),
          ),
        ],
      ),
      body: Column(
        children: [
          Hero(
            tag: tagStreaming,
            child: Image.asset(imageStream, fit: BoxFit.cover),
          ),

          Container(
            width: double.infinity,
            color: Colors.deepPurple,
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                Row(
                  children: [
                    Text(
                      nomString,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        fontSize: 18,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Text(
                      chaineRadio,
                      style: TextStyle(fontSize: 14, color: Colors.white70),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Text(
                      'Diffusions récentes',
                      style: TextStyle(fontSize: 10, color: Colors.white70),
                    ),
                  ],
                ),
              ],
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: 3,
              itemBuilder: (_, index) {
                return Container(
                  margin: const EdgeInsets.all(3),
                  child: Container(
                    margin: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(color: Colors.white, blurRadius: 2),
                      ],
                    ),
                    child: ListTile(
                      leading: Icon(Icons.volume_up, color: Colors.deepPurple),
                      title: Text('Diffusion ${index + 1}'),
                      subtitle: Text('Date: 2025-0${index + 1}-15'),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
