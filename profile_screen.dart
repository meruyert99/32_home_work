import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _name = TextEditingController();
  final _photo = TextEditingController();
  bool _loading = false;
  String? _msg;

  @override
  void initState() {
    super.initState();
    final u = FirebaseAuth.instance.currentUser!;
    _name.text = u.displayName ?? '';
    _photo.text = u.photoURL ?? '';
  }

  @override
  void dispose() {
    _name.dispose();
    _photo.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() {
      _loading = true;
      _msg = null;
    });

    try {
      final u = FirebaseAuth.instance.currentUser!;
      await u.updateDisplayName(_name.text.trim().isEmpty ? null : _name.text.trim());
      await u.updatePhotoURL(_photo.text.trim().isEmpty ? null : _photo.text.trim());
      await u.reload();

      setState(() => _msg = 'Профиль сохранён ✅');
    } catch (_) {
      setState(() => _msg = 'Не удалось сохранить профиль.');
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final u = FirebaseAuth.instance.currentUser!;

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            if (u.photoURL != null && u.photoURL!.isNotEmpty)
              CircleAvatar(radius: 32, backgroundImage: NetworkImage(u.photoURL!))
            else
              const CircleAvatar(radius: 32, child: Icon(Icons.person)),

            const SizedBox(height: 12),

            TextField(
              controller: _name,
              decoration: const InputDecoration(labelText: 'displayName'),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _photo,
              decoration: const InputDecoration(labelText: 'photoURL (https://...)'),
            ),
            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _loading ? null : _save,
                child: _loading
                    ? const SizedBox(height: 18, width: 18, child: CircularProgressIndicator(strokeWidth: 2))
                    : const Text('Save'),
              ),
            ),

            if (_msg != null) Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(_msg!),
            ),
          ],
        ),
      ),
    );
  }
}
