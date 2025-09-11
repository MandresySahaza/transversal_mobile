import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'bottom_menu.dart';

class DirectionsScreen extends StatefulWidget {
  const DirectionsScreen({super.key});

  @override
  State<DirectionsScreen> createState() => _DirectionsScreenState();
}

class _DirectionsScreenState extends State<DirectionsScreen> {
  bool _showRouteDetails = false;

  void _handleMenuTap(String menuItem, BuildContext context) {
    switch (menuItem) {
      case 'dashboard':
        Navigator.pushReplacementNamed(context, '/dashboard');
        break;
      case 'report':
        Navigator.pushReplacementNamed(context, '/report');
        break;
      case 'directions':
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Vous êtes déjà sur l\'écran Itinéraire'),
            duration: Duration(seconds: 1),
          ),
        );
        break;
      case 'profile':
        Navigator.pushReplacementNamed(context, '/profile');
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    const Color secondaryColor = Color.fromRGBO(53, 129, 135, 1);

    // Départ: Andranobevava (start)
    final LatLng startPosition = LatLng(-18.8813673, 47.5424325);

    // Arrivée: Analamahitsy (end)
    final LatLng endPosition = LatLng(-18.87650, 47.54690);

    // Points intermédiaires ordonnés du départ vers l'arrivée (plus de points pour coller à la voirie)
    final List<LatLng> routePoints = [
      startPosition,
      LatLng(-18.881100, 47.542800),
      LatLng(-18.880600, 47.543600),
      LatLng(-18.880000, 47.544300),
      LatLng(-18.879500, 47.544900),
      LatLng(-18.879000, 47.545400),
      LatLng(-18.878500, 47.546000),
      LatLng(-18.877900, 47.546400),
      LatLng(-18.877200, 47.546700),
      endPosition,
    ];




    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Column(
        children: [
          // En-tête fixe avec border radius
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: secondaryColor,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 5),
                )
              ],
            ),
            child: SafeArea(
              child: Row(
                children: [
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Text(
                      'Calcul d\'Itinéraire',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Barre de recherche avec destination pré-remplie
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            color: Colors.white,
            child: Row(
              children: [
                const Icon(Icons.location_on, color: Colors.red, size: 20),
                const SizedBox(width: 10),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Départ',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                      Text(
                        'Andranobevava',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 20),
                const Icon(Icons.arrow_forward, color: Colors.grey, size: 16),
                const SizedBox(width: 20),
                const Icon(Icons.location_on, color: Colors.green, size: 20),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Destination',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                      Text(
                        'Analamahitsy, Antananarivo',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: secondaryColor,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.edit, color: secondaryColor, size: 20),
                  onPressed: () {
                    // Fonction pour modifier la destination
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Modification de destination'),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),

          // Carte avec itinéraire
          Expanded(
            child: Stack(
              children: [
                // Carte interactive
                FlutterMap(
                  options: MapOptions(
                    center: startPosition,
                    zoom: 13.0,
                  ),
                  children: [
                    TileLayer(
                      urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                      userAgentPackageName: 'com.roadwatchmada.app',
                    ),

                    // Ligne de l'itinéraire
                    PolylineLayer(
                      polylines: [
                        Polyline(
                          points: routePoints,
                          color: secondaryColor.withOpacity(0.7),
                          strokeWidth: 5.0,
                        ),
                      ],
                    ),

                    // Marqueur de départ
                    MarkerLayer(
                      markers: [
                        Marker(
                          point: startPosition,
                          width: 40,
                          height: 40,
                          builder: (ctx) => Container(
                            decoration: BoxDecoration(
                              color: Colors.red,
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

                    // Marqueur d'arrivée
                    MarkerLayer(
                      markers: [
                        Marker(
                          point: endPosition,
                          width: 40,
                          height: 40,
                          builder: (ctx) => Container(
                            decoration: BoxDecoration(
                              color: Colors.green,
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

                // Informations de l'itinéraire en superposition (plus transparent)
                Positioned(
                  top: 20,
                  left: 20,
                  right: 20,
                  child: Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.85), // Plus transparent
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
                      children: [
                        const Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Itinéraire optimisé',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            Icon(Icons.directions_car, color: Colors.blue),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _buildInfoItem(Icons.timer, '15 min', 'Durée'),
                            _buildInfoItem(Icons.aod, '7.2 km', 'Distance'),
                            _buildInfoItem(Icons.traffic, 'Fluide', 'Trafic'),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                // Bouton pour afficher/masquer les détails de l'itinéraire
                Positioned(
                  bottom: 100,
                  left: 20,
                  child: FloatingActionButton(
                    onPressed: () {
                      setState(() {
                        _showRouteDetails = !_showRouteDetails;
                      });
                    },
                    backgroundColor: secondaryColor,
                    mini: true,
                    child: Icon(
                      _showRouteDetails ? Icons.keyboard_arrow_down : Icons.keyboard_arrow_up,
                      color: Colors.white,
                    ),
                  ),
                ),

                // Bouton de démarrage de navigation
                Positioned(
                  bottom: 100,
                  right: 20,
                  child: FloatingActionButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Démarrage de la navigation'),
                          backgroundColor: Colors.green,
                        ),
                      );
                    },
                    backgroundColor: secondaryColor,
                    child: const Icon(Icons.navigation, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),

          // Détails de l'itinéraire (affichage conditionnel)
          if (_showRouteDetails)
            Container(
              padding: const EdgeInsets.all(15),
              color: Colors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // En-tête des détails avec bouton de fermeture
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Détails de l\'itinéraire:',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, size: 20),
                        onPressed: () {
                          setState(() {
                            _showRouteDetails = false;
                          });
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  _buildStep('1. Départ d’Andranobevava', Icons.flag),
                  _buildStep('2. Suivre la route principale en direction d’Analamahitsy', Icons.directions),
                  _buildStep('3. Continuer tout droit sur environ 1 km', Icons.straight),
                  _buildStep('4. Approcher du quartier Analamahitsy et suivre la voie d’accès', Icons.turn_right),
                  _buildStep('5. Arrivée à Analamahitsy', Icons.flag_circle),

                  // Bouton pour ranger les détails
                  // Center(
                  //   child: ElevatedButton.icon(
                  //     onPressed: () {
                  //       setState(() {
                  //         _showRouteDetails = false;
                  //       });
                  //     },
                  //     icon: const Icon(Icons.keyboard_arrow_up, size: 10),
                  //     label: const Text('Ranger les détails'),
                  //     style: ElevatedButton.styleFrom(
                  //       backgroundColor: secondaryColor,
                  //       foregroundColor: Colors.white,
                  //       shape: RoundedRectangleBorder(
                  //         borderRadius: BorderRadius.circular(20),
                  //       ),
                  //     ),
                  //   ),
                  // ),
                ],
              ),
            ),
        ],
      ),

      // Menu en bas
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(20),
        child: BottomMenu(
          currentScreen: 'directions',
          onMenuTap: (menuItem) => _handleMenuTap(menuItem, context),
        ),
      ),
    );
  }

  // Méthode pour construire un item d'information
  Widget _buildInfoItem(IconData icon, String value, String label) {
    return Column(
      children: [
        Icon(icon, color: Colors.blue, size: 20),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }

  // Méthode pour construire une étape de l'itinéraire
  Widget _buildStep(String text, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: Colors.blue, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}