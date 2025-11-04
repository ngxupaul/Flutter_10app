import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:url_launcher/url_launcher.dart';

class NewsReaderScreen extends StatefulWidget {
  const NewsReaderScreen({super.key});

  @override
  State<NewsReaderScreen> createState() => _NewsReaderScreenState();
}

class _NewsReaderScreenState extends State<NewsReaderScreen> {
  final TextEditingController _apiKeyController = TextEditingController();
  Future<List<_Article>>? _future;

  Future<List<_Article>> _fetch(String apiKey) async {
    final uri = Uri.parse(
        'https://newsapi.org/v2/top-headlines?country=us&pageSize=30&apiKey=$apiKey');
    final resp = await http.get(uri);
    if (resp.statusCode != 200) {
      throw Exception('HTTP ${resp.statusCode}: ${resp.body}');
    }
    final data = json.decode(resp.body) as Map<String, dynamic>;
    if (data['status'] != 'ok') {
      throw Exception('API error: ${data['message'] ?? 'Unknown'}');
    }
    final List articles = data['articles'] as List;
    return articles
        .map((e) => _Article(
              title: (e['title'] ?? '') as String,
              description: (e['description'] ?? '') as String,
              url: (e['url'] ?? '') as String,
              imageUrl: (e['urlToImage'] ?? '') as String,
            ))
        .toList();
  }

  void _load() {
    final key = _apiKeyController.text.trim();
    if (key.isEmpty) return;
    setState(() {
      _future = _fetch(key);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('News Reader (NewsAPI.org)')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _apiKeyController,
                    obscureText: true,
                    decoration: const InputDecoration(
                      hintText: 'Enter NewsAPI API key',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _load(),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(onPressed: _load, child: const Text('Fetch')),
              ],
            ),
          ),
          Expanded(
            child: _future == null
                ? const Center(
                    child: Text('Enter your API key to load top headlines'),
                  )
                : FutureBuilder<List<_Article>>(
                    future: _future,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      if (snapshot.hasError) {
                        return Center(
                            child: Text('Error: ${snapshot.error}'));
                      }
                      final items = snapshot.data ?? [];
                      if (items.isEmpty) {
                        return const Center(child: Text('No articles'));
                      }
                      return ListView.separated(
                        itemCount: items.length,
                        separatorBuilder: (_, __) => const Divider(height: 1),
                        itemBuilder: (context, index) {
                          final a = items[index];
                          return ListTile(
                            leading: a.imageUrl.isEmpty
                                ? const SizedBox(width: 56)
                                : Image.network(a.imageUrl,
                                    width: 56, height: 56, fit: BoxFit.cover),
                            title: Text(a.title),
                            subtitle: Text(
                              a.description,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            onTap: () async {
                              final uri = Uri.tryParse(a.url);
                              if (uri != null && await canLaunchUrl(uri)) {
                                await launchUrl(uri,
                                    mode: LaunchMode.externalApplication);
                              }
                            },
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

class _Article {
  final String title;
  final String description;
  final String url;
  final String imageUrl;
  const _Article({
    required this.title,
    required this.description,
    required this.url,
    required this.imageUrl,
  });
}


