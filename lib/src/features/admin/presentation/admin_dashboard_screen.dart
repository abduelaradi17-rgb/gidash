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

  Future<void> _featureFirstListing() async {
    final scope = GidashScope.of(context);
    final backend = scope.backendClient.backend;
    final allListings = scope.listings.all();
    if (allListings.isEmpty) {
      return;
    }
    final listing = allListings.first;
    try {
      await backend.setListingFeatured(listing.id, featured: true);
      await _load();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$e')));
    }
  }

  Future<void> _closeFirstReport() async {
    final backend = GidashScope.of(context).backendClient.backend;
    try {
      final reports = await backend.getReports();
      if (reports.isEmpty) {
        return;
      }
      final report = reports.first;
      await backend.moderateReport(
        reportId: report.id,
        status: 'closed',
        note: 'Closed from admin dashboard scaffold',
      );
      await _load();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$e')));
    }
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
                  const Text('إجراءات إدارية عبر وظائف خلفية (privileged):'),
                  const SizedBox(height: 8),
                  FilledButton.icon(
                    onPressed: _featureFirstListing,
                    icon: const Icon(Icons.star),
                    label: const Text('تمييز أول إعلان (تجريبي)'),
                  ),
                  const SizedBox(height: 8),
                  FilledButton.icon(
                    onPressed: _closeFirstReport,
                    icon: const Icon(Icons.gavel),
                    label: const Text('إغلاق أول بلاغ (تجريبي)'),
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
