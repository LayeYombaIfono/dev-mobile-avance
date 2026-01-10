import 'dart:convert';
import 'package:activite_acces_api/pages/donnees_meteo_widget.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';

class PrevisionInterface extends StatefulWidget {
  const PrevisionInterface({super.key});

  @override
  State<PrevisionInterface> createState() => _PrevisionInterfaceState();
}

class _PrevisionInterfaceState extends State<PrevisionInterface> {
  // controller pour recuperer la ville
  final TextEditingController _controller = TextEditingController();
  // etat de chargement
  bool _isLoading = false;
  // donnees meteo
  Map<String, dynamic>? _donneesMeteo;
  // message d'erreur
  String? _error;

  Future<void> _recupererDonneesMeteo() async {
    // afficher le chargement
    setState(() {
      _isLoading = true;
      _error = null;
    });
    // verifier si le champ est vide
    if (_controller.text.isEmpty) {
      setState(() {
        _isLoading = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        // ignore: use_build_context_synchronously
        const SnackBar(
          backgroundColor: Colors.red,
          content: Text("Veuillez saisir le nom d'une ville."),
        ),
      );
      return;
    }

    // recuperer les donnees de la ville
    final String ville = _controller.text.trim();
    final String apiKey = 'API KEY';
    final String url =
        'https://api.openweathermap.org/data/2.5/weather?q=$ville&appid=$apiKey&units=metric&lang=fr';
    // recuperer les donnees
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        setState(() {
          _donneesMeteo = json.decode(response.body);
          _error = null;
        });
      } else {
        final errorBody = json.decode(response.body);
        setState(() {
          _donneesMeteo = null;
          _error = errorBody["message"] ?? "Ville introuvable";
        });
        // ignore: use_build_context_synchronously
        ScaffoldMessenger.of(
          // ignore: use_build_context_synchronously
          context,
        ).showSnackBar(
          SnackBar(backgroundColor: Colors.red, content: Text(_error!)),
        );
      }
    } catch (e) {
      setState(() {
        _error = 'Erreur réseau: $e';
        _donneesMeteo = null;
      });
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(
        // ignore: use_build_context_synchronously
        context,
      ).showSnackBar(
        SnackBar(backgroundColor: Colors.red, content: Text(_error!)),
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  // nettoyer le controller
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text(
          'Prévision météo',
          style: TextStyle(color: Colors.white, fontSize: 20),
          textAlign: TextAlign.center,
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              const SizedBox(height: 16),
              TextField(
                controller: _controller,
                onSubmitted: (_) =>
                    _isLoading ? null : _recupererDonneesMeteo(),
                decoration: const InputDecoration(
                  labelText: 'Entrez le nom de la ville',
                  labelStyle: TextStyle(color: Colors.blue),
                  prefixIcon: Icon(Icons.location_city, color: Colors.blue),
                  hintText: 'Entrez le nom de la ville',
                  hintStyle: TextStyle(color: Colors.black54, fontSize: 16),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(10)),
                    borderSide: BorderSide(color: Colors.blue, width: 2),
                  ),
                ),
              ),
              const SizedBox(height: 27),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: const EdgeInsets.symmetric(
                    vertical: 12,
                    horizontal: 24,
                  ),
                ),
                onPressed: _isLoading ? null : () => _recupererDonneesMeteo(),
                label: const Text('Obtenir la météo'),
              ),
              const SizedBox(height: 27),
              _isLoading
                  ? const CircularProgressIndicator()
                  : _donneesMeteo != null
                  ? DonneesMeteoWidget(donneesMeteo: _donneesMeteo)
                  : (_error != null
                        ? Container(
                            padding: const EdgeInsets.all(16.0),
                            margin: const EdgeInsets.all(16.0),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: Colors.red,
                            ),
                            child: Text(
                              "Quelque chose c'est male passé ! ⚠️ $_error!",
                              style: const TextStyle(color: Colors.white),
                            ),
                          )
                        : const SizedBox.shrink()),
            ],
          ),
        ),
      ),
    );
  }
}
