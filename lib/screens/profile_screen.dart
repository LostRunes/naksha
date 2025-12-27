import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF4EA), // soft pastel
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),

              // Profile Avatar
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.brown.withOpacity(0.15),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: const CircleAvatar(
                  radius: 55,
                  backgroundColor: Color(0xFFFFE0CC),
                  child: Icon(
                    Icons.person,
                    size: 60,
                    color: Colors.brown,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Name
              const Text(
                "Yogisha",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w600,
                  color: Colors.brown,
                ),
              ),

              const SizedBox(height: 6),

              // Subtitle
              Text(
                "Student",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.brown.withOpacity(0.6),
                ),
              ),

              const SizedBox(height: 30),

              // Info Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  vertical: 20,
                  horizontal: 18,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.brown.withOpacity(0.12),
                      blurRadius: 16,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  children: const [
                    _InfoRow(
                      icon: Icons.badge,
                      label: "Roll Number",
                      value: "2430256",
                    ),
                    SizedBox(height: 16),
                    _InfoRow(
                      icon: Icons.cake,
                      label: "Age",
                      value: "19",
                    ),
                    SizedBox(height: 16),
                    _InfoRow(
                      icon: Icons.school,
                      label: "Course",
                      value: "B.Tech ECSc",
                    ),
                    SizedBox(height: 16),
                    _InfoRow(
                      icon: Icons.location_on,
                      label: "University",
                      value: "KIIT University",
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Reusable row widget
class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: Colors.brown, size: 22),
        const SizedBox(width: 14),
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 14,
              color: Colors.brown.withOpacity(0.6),
            ),
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w500,
            color: Colors.brown,
          ),
        ),
      ],
    );
  }
}
