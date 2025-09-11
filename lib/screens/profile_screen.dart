import 'package:flutter/material.dart';
import 'bottom_menu.dart';

class ProfileScreen extends StatelessWidget {
  // Données statiques de l'utilisateur connecté
  final Map<String, dynamic> userData = {
    'nom': 'Rakoto',
    'prenom': 'Jean',
    'email': 'rakoto@gmail.com',
    'contact': '0344450043',
    'ville': 'Antananarivo',
    'dateNaissance': '1 janvier 1998',
    'note': 3, // Note sur 5
    'totalSignalements': 24,
    'badges': 5,
  };

  ProfileScreen({super.key});

  void _handleMenuTap(String menuItem, BuildContext context) {
    switch (menuItem) {
      case 'dashboard':
        Navigator.pushReplacementNamed(context, '/dashboard');
        break;
      case 'report':
        Navigator.pushReplacementNamed(context, '/report');
        break;
      case 'directions':
        Navigator.pushReplacementNamed(context, '/directions');
        break;
      case 'profile':
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Vous êtes déjà sur votre profil'),
            duration: Duration(seconds: 1),
          ),
        );
        break;
    }
  }

  void _logout(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Déconnexion'),
          content: const Text('Êtes-vous sûr de vouloir vous déconnecter ?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Annuler'),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.pushReplacementNamed(context, '/login');
              },
              child: const Text('Déconnexion', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  void _changePassword(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Redirection vers changement de mot de passe'),
        duration: Duration(seconds: 2),
      ),
    );
    // Navigator.push(context, MaterialPageRoute(builder: (context) => ChangePasswordScreen()));
  }

  void _viewReportHistory(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Redirection vers l\'historique des signalements'),
        duration: Duration(seconds: 2),
      ),
    );
    // Navigator.push(context, MaterialPageRoute(builder: (context) => ReportHistoryScreen()));
  }

  void _viewBadges(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Redirection vers les badges obtenus'),
        duration: Duration(seconds: 2),
      ),
    );
    // Navigator.push(context, MaterialPageRoute(builder: (context) => BadgesScreen()));
  }

  @override
  Widget build(BuildContext context) {
    const Color secondaryColor = Color.fromRGBO(53, 129, 135, 1);
    const Color primaryColor = Color.fromRGBO(53, 129, 135, 1);

    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: Column(
        children: [
          // En-tête fixe avec border radius (sans flèche de retour)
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
                  const SizedBox(width: 48), // Espacement pour centrer le titre
                  const Expanded(
                    child: Center(
                      child: Text(
                        'Mon Profil',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Contenu principal avec défilement
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  // Carte de profil
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        )
                      ],
                    ),
                    child: Column(
                      children: [
                        // Avatar et nom
                        CircleAvatar(
                          radius: 50,
                          backgroundColor: secondaryColor,
                          child: Text(
                            '${userData['prenom'][0]}${userData['nom'][0]}',
                            style: const TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        const SizedBox(height: 15),
                        Text(
                          '${userData['prenom']} ${userData['nom']}',
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          userData['email'],
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey[600],
                          ),
                        ),
                        const SizedBox(height: 15),

                        // Note du profil avec étoiles
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            _buildStarRating(userData['note']),
                            const SizedBox(width: 8),
                            Text(
                              '${userData['note']}/5',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),

                        // Informations personnelles
                        const Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Informations Personnelles',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                        const SizedBox(height: 15),

                        _buildInfoItem(Icons.phone, 'Contact', userData['contact']),
                        _buildInfoItem(Icons.location_city, 'Ville', userData['ville']),
                        _buildInfoItem(Icons.cake, 'Date de naissance', userData['dateNaissance']),
                        _buildInfoItem(Icons.person, 'Nom complet', '${userData['prenom']} ${userData['nom']}'),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Section Historique et Badges
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        )
                      ],
                    ),
                    child: Column(
                      children: [
                        // Historique des signalements
                        _buildProfileLink(
                          context,
                          icon: Icons.history,
                          title: 'Historique des signalements',
                          subtitle: '${userData['totalSignalements']} signalements effectués',
                          onTap: () => _viewReportHistory(context),
                        ),
                        const SizedBox(height: 15),

                        // Badges obtenus
                        _buildProfileLink(
                          context,
                          icon: Icons.emoji_events,
                          title: 'Badges obtenus',
                          subtitle: '${userData['badges']} badges collectés',
                          onTap: () => _viewBadges(context),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Boutons d'action
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        )
                      ],
                    ),
                    child: Column(
                      children: [
                        // Bouton Changer mot de passe
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: ElevatedButton(
                            onPressed: () => _changePassword(context),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: secondaryColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.lock, size: 20),
                                SizedBox(width: 10),
                                Text(
                                  'Changer le mot de passe',
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.white,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 15),

                        // Nouveau style pour le bouton Déconnexion
                        SizedBox(
                          width: double.infinity,
                          height: 50,
                          child: OutlinedButton(
                            onPressed: () => _logout(context),
                            style: OutlinedButton.styleFrom(
                              backgroundColor: Colors.transparent,
                              foregroundColor: Colors.red,
                              side: const BorderSide(color: Colors.red, width: 1.5),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              elevation: 0,
                            ),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.logout, size: 20),
                                SizedBox(width: 10),
                                Text(
                                  'Déconnexion',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Informations supplémentaires
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        )
                      ],
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'À propos de RoadWatchMada',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          'RoadWatchMada est votre application de confiance pour '
                              'la surveillance et l\'amélioration des routes à Madagascar. '
                              'Signalez les problèmes, trouvez les meilleurs itinéraires '
                              'et contribuez à rendre nos routes plus sûres.',
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                          textAlign: TextAlign.justify,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),

      // Menu en bas
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(20),
        child: BottomMenu(
          currentScreen: 'profile',
          onMenuTap: (menuItem) => _handleMenuTap(menuItem, context),
        ),
      ),
    );
  }

  // Méthode pour construire un item d'information
  Widget _buildInfoItem(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Icon(icon, color: Colors.blue, size: 22),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.grey,
                  ),
                ),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Méthode pour construire la notation par étoiles
  Widget _buildStarRating(int rating) {
    return Row(
      children: List.generate(5, (index) {
        return Icon(
          index < rating ? Icons.star : Icons.star_border,
          color: Colors.amber,
          size: 24,
        );
      }),
    );
  }

  // Méthode pour construire un lien de profil
  Widget _buildProfileLink(BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.grey[50],
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.grey[300]!),
        ),
        child: Row(
          children: [
            Icon(icon, color: const Color.fromRGBO(53, 129, 135, 1), size: 28),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}