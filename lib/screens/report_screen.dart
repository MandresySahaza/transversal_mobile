import 'package:flutter/material.dart';
import 'bottom_menu.dart';

class ReportScreen extends StatelessWidget {
  const ReportScreen({super.key});

  void _handleMenuTap(String menuItem, BuildContext context) {
    switch (menuItem) {
      case 'dashboard':
        Navigator.pushReplacementNamed(context, '/dashboard');
        break;
      case 'report':
      // Déjà sur report, ne rien faire
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Vous êtes déjà sur l\'écran Signaler'),
            duration: Duration(seconds: 1),
          ),
        );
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

    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Stack(
        children: [
          Column(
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
                      // Suppression de la flèche retour
                      const SizedBox(width: 34), // Pour conserver l'espace
                      const Expanded(
                        child: Text(
                          'Signaler un problème',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const SizedBox(width: 34), // Pour équilibrer l'espace
                    ],
                  ),
                ),
              ),

              // Espace pour le contenu principal
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      const SizedBox(height: 60), // Espace pour le texte flottant

                      // Formulaire principal avec défilement
                      Column(
                        children: [
                          // Catégorie - Select
                          DropdownButtonFormField(
                            decoration: InputDecoration(
                              labelText: 'Catégorie',
                              prefixIcon: const Icon(Icons.category),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              filled: true,
                              fillColor: Colors.white,
                            ),
                            items: [
                              'Route endommagée',
                              'Accident',
                              'Obstacle',
                              'Travaux',
                              'Autre'
                            ].map((String value) {
                              return DropdownMenuItem(
                                value: value,
                                child: Text(value),
                              );
                            }).toList(),
                            onChanged: (value) {},
                          ),
                          const SizedBox(height: 20),

                          // Type - Select
                          DropdownButtonFormField(
                            decoration: InputDecoration(
                              labelText: 'Type de problème',
                              prefixIcon: const Icon(Icons.warning),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              filled: true,
                              fillColor: Colors.white,
                            ),
                            items: [
                              'Nid de poule',
                              'Chaussée déformée',
                              'Éboulement',
                              'Inondation',
                              'Signalisation manquante'
                            ].map((String value) {
                              return DropdownMenuItem(
                                value: value,
                                child: Text(value),
                              );
                            }).toList(),
                            onChanged: (value) {},
                          ),
                          const SizedBox(height: 20),

                          // Groupe Route/PK avec ombre
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 8,
                                  offset: const Offset(0, 4),
                                )
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Localisation par Route',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                    color: Colors.black87,
                                  ),
                                ),
                                const SizedBox(height: 15),

                                // Route - Select
                                DropdownButtonFormField(
                                  decoration: InputDecoration(
                                    labelText: 'Route',
                                    prefixIcon: const Icon(Icons.aod),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                  items: [
                                    'RN1 - Antananarivo à Toamasina',
                                    'RN2 - Antananarivo à Antsirabe',
                                    'RN3 - Antananarivo à Anjozorobe',
                                    'RN4 - Antananarivo à Mahajanga',
                                    'RN5 - Antananarivo à Toliara',
                                    'RN6 - Antananarivo à Fianarantsoa',
                                    'RN7 - Antananarivo à Toliara (Sud)'
                                  ].map((String value) {
                                    return DropdownMenuItem(
                                      value: value,
                                      child: Text(value),
                                    );
                                  }).toList(),
                                  onChanged: (value) {},
                                ),
                                const SizedBox(height: 15),

                                // PK1 et PK2 côte à côte
                                const Row(
                                  children: [
                                    Text(
                                      'Point Kilométrique :',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    Expanded(
                                      child: TextFormField(
                                        decoration: InputDecoration(
                                          labelText: 'PK Début',
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                        ),
                                        keyboardType: TextInputType.number,
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: TextFormField(
                                        decoration: InputDecoration(
                                          labelText: 'PK Fin',
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(8),
                                          ),
                                        ),
                                        keyboardType: TextInputType.number,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 20),

                          // Séparateur OU
                          const Row(
                            children: [
                              Expanded(
                                child: Divider(),
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 15),
                                child: Text(
                                  'OU',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.grey,
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Divider(),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),

                          // Groupe Ville/Quartier avec ombre
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 8,
                                  offset: const Offset(0, 4),
                                )
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Localisation par Ville',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                    color: Colors.black87,
                                  ),
                                ),
                                const SizedBox(height: 15),

                                // Ville - Select
                                DropdownButtonFormField(
                                  decoration: InputDecoration(
                                    labelText: 'Ville',
                                    prefixIcon: const Icon(Icons.location_city),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                  items: [
                                    'Antananarivo',
                                    'Antsirabe',
                                    'Fianarantsoa',
                                    'Mahajanga',
                                    'Toamasina',
                                    'Toliara',
                                    'Antsiranana'
                                  ].map((String value) {
                                    return DropdownMenuItem(
                                      value: value,
                                      child: Text(value),
                                    );
                                  }).toList(),
                                  onChanged: (value) {},
                                ),
                                const SizedBox(height: 15),

                                // Quartier - Select
                                DropdownButtonFormField(
                                  decoration: InputDecoration(
                                    labelText: 'Quartier',
                                    prefixIcon: const Icon(Icons.location_on),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                  items: [
                                    'Centre-ville',
                                    'Isoraka',
                                    'Analakely',
                                    'Andraharo',
                                    'Anosy',
                                    'Ivandry',
                                    'Ambohijatovo'
                                  ].map((String value) {
                                    return DropdownMenuItem(
                                      value: value,
                                      child: Text(value),
                                    );
                                  }).toList(),
                                  onChanged: (value) {},
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 20),

                          // Photo/Vidéo
                          TextFormField(
                            decoration: InputDecoration(
                              labelText: 'Photo/Vidéo',
                              prefixIcon: const Icon(Icons.photo_camera),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              filled: true,
                              fillColor: Colors.white,
                            ),
                            readOnly: true,
                            onTap: () {
                              // Fonction pour sélectionner des fichiers
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Fonctionnalité de sélection de fichier arrive bientôt!'),
                                ),
                              );
                            },
                          ),
                          const SizedBox(height: 20),

                          // Commentaire - Text Area
                          TextFormField(
                            decoration: InputDecoration(
                              labelText: 'Commentaire',
                              alignLabelWithHint: true,
                              prefixIcon: const Icon(Icons.comment),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              filled: true,
                              fillColor: Colors.white,
                            ),
                            maxLines: 4,
                            keyboardType: TextInputType.multiline,
                          ),
                          const SizedBox(height: 30),

                          // Bouton de validation
                          SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: ElevatedButton(
                              onPressed: () {
                                // Action de validation
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Signalement envoyé avec succès!'),
                                    backgroundColor: Colors.green,
                                  ),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: secondaryColor,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: const Text(
                                'Envoyer le signalement',
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          // Texte d'indication flottant en superposition
          Positioned(
            top: 70, // Position plus haute pour chevaucher l'en-tête
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
              margin: const EdgeInsets.symmetric(horizontal: 30),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.95),
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.15),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  )
                ],
                border: Border.all(
                  color: Colors.grey[300]!,
                  width: 0.5,
                ),
              ),
              child: Text(
                'Aidez-nous à améliorer les routes en signalant les problèmes',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey[800],
                  fontWeight: FontWeight.w500,
                  letterSpacing: 0.2,
                ),
              ),
            ),
          ),
        ],
      ),

      // Menu en bas
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(20),
        child: BottomMenu(
          currentScreen: 'report',
          onMenuTap: (menuItem) => _handleMenuTap(menuItem, context),
        ),
      ),
    );
  }
}