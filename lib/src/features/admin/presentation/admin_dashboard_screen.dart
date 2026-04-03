import 'package:flutter/material.dart';

import '../../../app.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  bool _loading = true;
  int _users = 0;
  int _listings = 0;
  int _reports = 0;
  int _featured = 0;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final backend = GidashScope.of(context).backendClient.backend;
    final summary = await backend.getAdminSummary();
    if (!mounted) {
      return;
    }
    setState(() {
      _users = summary.totalUsers;
      _listings = summary.totalListings;
      _reports = summary.totalReportsOpen;
      _featured = summary.totalFeatured;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(title: const Text('لوحة الإدارة (MVP)')),
        body: _loading
            ? const Center(child: CircularProgressIndicator())
            : ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  _AdminStatTile(label: 'إجمالي المستخدمين', value: _users),
                  _AdminStatTile(label: 'إجمالي الإعلانات', value: _listings),
                  _AdminStatTile(label: 'البلاغات المفتوحة', value: _reports),
                  _AdminStatTile(label: 'الإعلانات المميزة', value: _featured),
                  const SizedBox(height: 12),
                  const Text('عناصر التحكم الأساسية (هيكل مبدئي):'),
                  const SizedBox(height: 8),
                  const ListTile(
                    leading: Icon(Icons.verified),
                    title: Text('تفعيل/إيقاف تصنيف'),
                    subtitle: Text('هيكل فقط في Milestone 6'),
                  ),
                  const ListTile(
                    leading: Icon(Icons.flag),
                    title: Text('متابعة البلاغات'),
                    subtitle: Text('هيكل فقط في Milestone 6'),
                  ),
                ],
              ),
      ),
    );
  }
}

class _AdminStatTile extends StatelessWidget {
  const _AdminStatTile({required this.label, required this.value});

  final String label;
  final int value;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(label),
        trailing: Text(value.toString()),
      ),
    );
  }
}
