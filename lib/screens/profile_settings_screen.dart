import 'package:flutter/material.dart';

class ProfileSettingsScreen extends StatelessWidget {
  const ProfileSettingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final sectionStyle = Theme.of(context)
        .textTheme
        .titleMedium
        ?.copyWith(fontWeight: FontWeight.w600);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile & Settings'),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          _SettingsSection(
            icon: Icons.person_outline,
            title: 'Profile',
            children: [
              ListTile(title: Text('Health Conditions')),
              ListTile(title: Text('Allergies')),
            ],
          ),
          _SettingsSection(
            icon: Icons.notifications_none,
            title: 'Notifications',
            children: [
              _ToggleSettingTile(title: 'Medicine', value: true),
              _ToggleSettingTile(title: 'Water Intake', value: false),
            ],
          ),
          _SettingsSection(
            icon: Icons.lock_outline,
            title: 'Security',
            children: [
              _ToggleSettingTile(title: 'Passcode', value: true),
              _ToggleSettingTile(title: 'Encryption', value: false),
            ],
          ),
          _SettingsSection(
            icon: Icons.sync,
            title: 'Sync',
            children: [
              _ToggleSettingTile(title: 'Cloud Backup', value: true),
              _ToggleSettingTile(title: 'Device Sync', value: false),
            ],
          ),
        ],
      ),
    );
  }
}

class _SettingsSection extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<Widget> children;

  const _SettingsSection({
    required this.title,
    required this.icon,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 3,
      child: ExpansionTile(
        tilePadding: const EdgeInsets.symmetric(horizontal: 16),
        iconColor: Colors.teal,
        collapsedIconColor: Colors.grey,
        leading: CircleAvatar(
          backgroundColor: Colors.teal.shade50,
          child: Icon(icon, color: Colors.teal),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        children: children,
      ),
    );
  }
}

class _ToggleSettingTile extends StatefulWidget {
  final String title;
  final bool value;
  // Optionally pass a setting key or id for API
  final String? settingKey;

  const _ToggleSettingTile(
      {required this.title, required this.value, this.settingKey});

  @override
  State<_ToggleSettingTile> createState() => _ToggleSettingTileState();
}

class _ToggleSettingTileState extends State<_ToggleSettingTile> {
  bool? _currentValue;
  bool _loading = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _fetchValue();
  }

  Future<void> _fetchValue() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      // TODO: Replace with your API call to fetch the setting value
      await Future.delayed(const Duration(milliseconds: 400));
      _currentValue = widget.value; // Replace with API result
    } catch (e) {
      _error = 'Failed to load';
    } finally {
      setState(() {
        _loading = false;
      });
    }
  }

  Future<void> _updateValue(bool val) async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      // TODO: Replace with your API call to update the setting value
      await Future.delayed(const Duration(milliseconds: 400));
      // If API call fails, throw Exception
      _currentValue = val;
    } catch (e) {
      _error = 'Failed to update';
    } finally {
      setState(() {
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return ListTile(
        title: Text(widget.title),
        trailing: const SizedBox(
          width: 24,
          height: 24,
          child: CircularProgressIndicator(strokeWidth: 2),
        ),
      );
    }
    if (_error != null) {
      return ListTile(
        title: Text(widget.title),
        subtitle: Text(_error!, style: const TextStyle(color: Colors.red)),
        trailing: IconButton(
          icon: const Icon(Icons.refresh),
          onPressed: _fetchValue,
        ),
      );
    }
    return SwitchListTile(
      title: Text(widget.title),
      value: _currentValue ?? false,
      onChanged: (val) => _updateValue(val),
      activeColor: Colors.teal,
    );
  }
}
