import 'package:flutter/material.dart';

import 'faculty_login_page.dart';
import 'organiser_login_page.dart';
import 'student_login_page.dart';

class CategoryPage extends StatelessWidget {
  const CategoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = <_LoginCategory>[
      const _LoginCategory(
        title: 'Student',
        subtitle: 'Access complaints, support, and campus updates.',
        icon: Icons.school_outlined,
        color: Colors.indigo,
        destination: StudentLoginPage(),
      ),
      const _LoginCategory(
        title: 'Faculty',
        subtitle: 'Manage notices, requests, and academic communication.',
        icon: Icons.menu_book_outlined,
        color: Colors.teal,
        destination: FacultyLoginPage(),
      ),
      const _LoginCategory(
        title: 'Organiser',
        subtitle: 'Coordinate events, announcements, and campus activities.',
        icon: Icons.event_available_outlined,
        color: Colors.deepOrange,
        destination: OrganiserLoginPage(),
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Choose Your Role')),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF5F7FF), Color(0xFFE9ECFF)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 960),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Login to UniBridge',
                    style: Theme.of(context).textTheme.headlineMedium
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Select the portal that matches your campus role.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 32),
                  Wrap(
                    spacing: 20,
                    runSpacing: 20,
                    alignment: WrapAlignment.center,
                    children: categories
                        .map((category) => _CategoryCard(category: category))
                        .toList(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  final _LoginCategory category;

  const _CategoryCard({required this.category});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 280,
      child: Card(
        elevation: 3,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: category.color.withOpacity(0.12),
                child: Icon(category.icon, size: 30, color: category.color),
              ),
              const SizedBox(height: 16),
              Text(
                category.title,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                category.subtitle,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 20),
              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: category.color,
                  minimumSize: const Size.fromHeight(48),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (_) => category.destination,
                    ),
                  );
                },
                child: Text('Continue as ${category.title}'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LoginCategory {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final Widget destination;

  const _LoginCategory({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.destination,
  });
}
