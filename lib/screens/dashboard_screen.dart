import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'bottom_menu.dart';

class DashboardScreen extends StatelessWidget {
  // Données statiques de l'utilisateur connecté
  final Map<String, dynamic> userData = {
    'nom': 'Rakoto',
    'prenom': 'Jean',
    'email': 'rakoto@gmail.com',
    'contact': '0344450043',
    'ville': 'Antananarivo',
    'dateNaissance': '1 janvier 1998'
  };

  DashboardScreen({super.key});

  void _handleMenuTap(String menuItem, BuildContext context) {
    switch (menuItem) {
      case 'dashboard':
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Vous êtes déjà sur l\'accueil'),
            duration: Duration(seconds: 1),
          ),
        );
        break;
      case 'report':
        Navigator.pushReplacementNamed(context, '/report'); // ← NAVIGATION VERS SIGNALER
        break;
      case 'directions':
        Navigator.pushReplacementNamed(context, '/directions');
        break;
      case 'profile':
        Navigator.pushReplacementNamed(context, '/profile');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    const Color secondaryColor = Color.fromRGBO(53, 129, 135, 1);

    // Coordonnées d'Antananarivo, Madagascar
    final LatLng antananarivo = LatLng(-18.8792, 47.5079);

    // Position simulée de l'appareil
    final LatLng devicePosition = LatLng(-18.9100, 47.5250);

    // Données des zones circulaires représentant l'état des routes
    // Ces coordonnées sont positionnées précisément sur les routes principales
    final List<Map<String, dynamic>> roadZones = [
      // Routes nationales autour d'Antananarivo
      {
        'position': LatLng(-18.8860, 47.5130), // RN1 - Sortie Tana
        'radius': 150, // en mètres
        'status': 'mauvais',
        'name': 'RN1 - Sortie Tana',
        'type': 'Nationale'
      },
      {
        'position': LatLng(-18.9180, 47.5410), // RN2 - Vers Toamasina
        'radius': 120,
        'status': 'bon',
        'name': 'RN2 - Vers Toamasina',
        'type': 'Nationale'
      },
      {
        'position': LatLng(-18.8430, 47.4730), // RN3 - Vers Anjozorobe
        'radius': 130,
        'status': 'moyen',
        'name': 'RN3 - Vers Anjozorobe',
        'type': 'Nationale'
      },
      {
        'position': LatLng(-18.9020, 47.5170), // Route Secondaire - Ivandry
        'radius': 100,
        'status': 'construction',
        'name': 'Route Secondaire - Ivandry',
        'type': 'Secondaire'
      },
      {
        'position': LatLng(-18.9220, 47.5450), // Périphérique Ouest
        'radius': 140,
        'status': 'bon',
        'name': 'Périphérique Ouest',
        'type': 'Nationale'
      },

      // Routes dans d'autres régions de Madagascar
      {
        'position': LatLng(-19.8700, 47.0380), // RN7 - Antsirabe
        'radius': 160,
        'status': 'mauvais',
        'name': 'RN7 - Antsirabe',
        'type': 'Nationale'
      },
      {
        'position': LatLng(-20.2880, 44.2880), // RN35 - Morondava
        'radius': 150,
        'status': 'moyen',
        'name': 'RN35 - Morondava',
        'type': 'Nationale'
      },
      {
        'position': LatLng(-21.4380, 47.0880), // RN7 - Fianarantsoa
        'radius': 140,
        'status': 'construction',
        'name': 'RN7 - Fianarantsoa',
        'type': 'Nationale'
      },
      {
        'position': LatLng(-12.2700, 49.2880), // RN5 - Antsiranana
        'radius': 170,
        'status': 'moyen',
        'name': 'RN5 - Antsiranana',
        'type': 'Nationale'
      },
      {
        'position': LatLng(-25.0380, 46.9880), // RN13 - Taolagnaro
        'radius': 180,
        'status': 'mauvais',
        'name': 'RN13 - Taolagnaro',
        'type': 'Nationale'
      },
      {
        'position': LatLng(-22.2000, 46.9000), // RN27 - Ihosy
        'radius': 120,
        'status': 'moyen',
        'name': 'RN27 - Ihosy',
        'type': 'Nationale'
      },
      {
        'position': LatLng(-15.7167, 46.3167), // RN6 - Mahajanga
        'radius': 150,
        'status': 'bon',
        'name': 'RN6 - Mahajanga',
        'type': 'Nationale'
      },
      {
        'position': LatLng(-17.7500, 48.7500), // RN2 - Moramanga
        'radius': 130,
        'status': 'construction',
        'name': 'RN2 - Moramanga',
        'type': 'Nationale'
      },
      {
        'position': LatLng(-20.2833, 44.2833), // RN8 - Toliara
        'radius': 160,
        'status': 'mauvais',
        'name': 'RN8 - Toliara',
        'type': 'Nationale'
      },
    ];

    // Fonction pour obtenir la couleur selon le statut
    Color getStatusColor(String status) {
      switch (status) {
        case 'mauvais':
          return Colors.red.withOpacity(0.6);
        case 'moyen':
          return Colors.orange.withOpacity(0.6);
        case 'bon':
          return Colors.green.withOpacity(0.6);
        case 'construction':
          return Colors.blue.withOpacity(0.6);
        default:
          return Colors.grey.withOpacity(0.6);
      }
    }

    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Stack(
        children: [
          // Carte interactive
          FlutterMap(
            options: MapOptions(
              center: antananarivo,
              zoom: 12.0,
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.roadwatchmada.app',
              ),

              // Couche de cercles pour représenter les zones d'état des routes
              CircleLayer(
                circles: roadZones.map((zone) {
                  return CircleMarker(
                    point: zone['position'],
                    color: getStatusColor(zone['status']),
                    borderColor: getStatusColor(zone['status']).withOpacity(0.8),
                    borderStrokeWidth: 2.0,
                    radius: zone['radius'].toDouble(),
                  );
                }).toList(),
              ),

              // Marqueur pour la position de l'appareil
              MarkerLayer(
                markers: [
                  Marker(
                    point: devicePosition,
                    width: 40,
                    height: 40,
                    builder: (ctx) => Container(
                      decoration: BoxDecoration(
                        color: Colors.blue.withOpacity(0.8),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      child: const Icon(
                        Icons.location_pin,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),

          // En-tête en superposition
          Positioned(
            top: 40,
            left: 20,
            right: 20,
            child: Column(
              children: [
                // Section Bonjour + notifications
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: secondaryColor,
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      )
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.waving_hand,
                          color: Colors.white,
                          size: 28,
                        ),
                      ),
                      const SizedBox(width: 15),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Bonjour!',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.white70,
                            ),
                          ),
                          Text(
                            userData['prenom'],
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      IconButton(
                        icon: const Icon(Icons.notifications, color: Colors.white),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Aucune nouvelle notification'),
                              duration: Duration(seconds: 1),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 15),

                // Champ de recherche
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(25),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      )
                    ],
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.search, color: secondaryColor),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: 'Rechercher une route, une ville...',
                            border: InputBorder.none,
                            hintStyle: TextStyle(color: Colors.grey[600]),
                          ),
                          onChanged: (value) {
                            // Fonctionnalité de recherche à implémenter
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Légende des statuts en superposition (positionnée plus bas)
          Positioned(
            top: 220, // Position plus basse
            right: 20,
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.85), // Fond semi-transparent
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  )
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'LÉGENDE',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 8),
                  _buildLegendItem('Mauvais', Colors.red),
                  _buildLegendItem('Moyen', Colors.orange),
                  _buildLegendItem('Bon', Colors.green),
                  _buildLegendItem('En construction', Colors.blue),
                ],
              ),
            ),
          ),

          // Menu en bas
          Positioned(
            bottom: 30,
            left: 20,
            right: 20,
            child: BottomMenu(
              currentScreen: 'dashboard',
              onMenuTap: (menuItem) => _handleMenuTap(menuItem, context),
            ),
          ),
        ],
      ),
    );
  }

  // Méthode pour construire un item de légende
  Widget _buildLegendItem(String text, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Container(
            width: 16,
            height: 16,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 1),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            text,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}