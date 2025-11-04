import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ProfileAppScreen extends StatelessWidget {
  const ProfileAppScreen({super.key});

  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Personal Profile'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              const CircleAvatar(
                radius: 60,
                backgroundImage: NetworkImage(
                  'https://via.placeholder.com/150/007bff/ffffff?text=You',
                ),
                backgroundColor: Colors.blue,
              ),
              const SizedBox(height: 20),
              Text(
                'Nguyễn Xuân Phong',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                'Software Developer',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: Colors.grey[600],
                    ),
              ),
              const SizedBox(height: 24),
              Card(
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text('Personal Information',
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold)),
                      SizedBox(height: 16),
                      ListTile(
                        leading: Icon(Icons.email),
                        title: Text('Email'),
                        subtitle: Text('your.email@example.com'),
                      ),
                      Divider(),
                      ListTile(
                        leading: Icon(Icons.phone),
                        title: Text('Phone'),
                        subtitle: Text('+1 (555) 123-4567'),
                      ),
                      Divider(),
                      ListTile(
                        leading: Icon(Icons.location_on),
                        title: Text('Location'),
                        subtitle: Text('Da Nang City, Country'),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Card(
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text('Skills',
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold)),
                      SizedBox(height: 16),
                      ListTile(
                        leading: Icon(Icons.code),
                        title: Text('Flutter Development'),
                        subtitle: Text('Expert'),
                      ),
                      Divider(),
                      ListTile(
                        leading: Icon(Icons.web),
                        title: Text('Web Development'),
                        subtitle: Text('Advanced'),
                      ),
                      Divider(),
                      ListTile(
                        leading: Icon(Icons.mobile_friendly),
                        title: Text('Mobile App Design'),
                        subtitle: Text('Advanced'),
                      ),
                      Divider(),
                      ListTile(
                        leading: Icon(Icons.cloud),
                        title: Text('Cloud Services'),
                        subtitle: Text('Intermediate'),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Card(
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Social Links',
                          style: TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 16),
                      ListTile(
                        leading: const Icon(Icons.link),
                        title: const Text('LinkedIn'),
                        subtitle: const Text('linkedin.com/in/yourprofile'),
                        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                        onTap: () => _launchURL('https://www.linkedin.com'),
                      ),
                      const Divider(),
                      ListTile(
                        leading: const Icon(Icons.code),
                        title: const Text('GitHub'),
                        subtitle: const Text('github.com/yourusername'),
                        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                        onTap: () => _launchURL('https://www.github.com'),
                      ),
                      const Divider(),
                      ListTile(
                        leading: const Icon(Icons.alternate_email),
                        title: const Text('Twitter'),
                        subtitle: const Text('@yourusername'),
                        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                        onTap: () => _launchURL('https://www.twitter.com'),
                      ),
                      const Divider(),
                      ListTile(
                        leading: const Icon(Icons.language),
                        title: const Text('Portfolio Website'),
                        subtitle: const Text('yourwebsite.com'),
                        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                        onTap: () => _launchURL('https://www.example.com'),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}


