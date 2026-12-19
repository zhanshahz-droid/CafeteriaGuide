import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    const green = Color(0xFF2E7D32);
    const orange = Color(0xFFFFA000);

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // App header
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF2E7D32),
                    Color(0xFF66BB6A),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(28),
                boxShadow: [
                  BoxShadow(
                    color: green.withOpacity(0.25),
                    blurRadius: 14,
                    offset: const Offset(0, 7),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Container(
                    width: 92,
                    height: 92,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.12),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.restaurant_menu,
                      size: 48,
                      color: green,
                    ),
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    'Cafeteria Guide',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Discover delicious and affordable dishes around your university cafeteria.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 22),

            // App information
            _sectionTitle(
              icon: Icons.info_outline,
              title: 'About the App',
              color: green,
            ),
            const SizedBox(height: 10),

            Card(
              elevation: 2,
              shadowColor: Colors.black12,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  children: [
                    _infoRow(
                      icon: Icons.school_outlined,
                      title: 'Course',
                      value: 'CSCI 4311 Mobile Application Development',
                      color: green,
                    ),
                    const Divider(height: 24),
                    _infoRow(
                      icon: Icons.restaurant_outlined,
                      title: 'Purpose',
                      value:
                          'Find, search, and manage cafeteria dishes easily.',
                      color: orange,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Team section
            _sectionTitle(
              icon: Icons.groups_outlined,
              title: 'Developed By',
              color: green,
            ),
            const SizedBox(height: 10),

            _memberCard(
              number: '1',
              name: 'Wan Ammar Faeid Bin Wan Mohd Fadzil',
              matric: '2317263',
              color: green,
            ),
            _memberCard(
              number: '2',
              name: 'Shaik Abdul Hazim Bin Shaik Hussain',
              matric: '2318455',
              color: green,
            ),
            _memberCard(
              number: '3',
              name: 'Nur Adzhan Hanis Bin Mohd Shahzihan',
              matric: '2210403',
              color: green,
            ),
            _memberCard(
              number: '4',
              name: 'Rafiq Hamsyari Bin Mohd Azhar',
              matric: '2312887',
              color: green,
            ),

            const SizedBox(height: 20),

            Center(
              child: Text(
                'Made with Flutter',
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _sectionTitle({
    required IconData icon,
    required String title,
    required Color color,
  }) {
    return Row(
      children: [
        Icon(icon, color: color, size: 24),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  static Widget _infoRow({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: 22,
          backgroundColor: color.withOpacity(0.12),
          child: Icon(icon, color: color),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: TextStyle(
                  color: Colors.grey.shade700,
                  height: 1.3,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  static Widget _memberCard({
    required String number,
    required String name,
    required String matric,
    required Color color,
  }) {
    return Card(
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 10),
      shadowColor: Colors.black12,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 5,
        ),
        leading: CircleAvatar(
          backgroundColor: color,
          child: Text(
            number,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        title: Text(
          name,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
        subtitle: Text(
          'Matric No: $matric',
          style: TextStyle(
            color: Colors.grey.shade600,
          ),
        ),
        trailing: const Icon(
          Icons.verified_outlined,
          color: Color(0xFF2E7D32),
        ),
      ),
    );
  }
}
