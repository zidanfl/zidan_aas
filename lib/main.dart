import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'pages/transaction_list.dart';
import 'pages/login_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // GANTI DENGAN URL & KEY KAMU SENDIRI
  await Supabase.initialize(
    url: 'https://rtqiirhttezibmcirgjl.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InJ0cWlpcmh0dGV6aWJtY2lyZ2psIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjcxMTE0OTcsImV4cCI6MjA4MjY4NzQ5N30.JCGCZTnArZGxBlQWWaREJ56E-rRmkqQadG6eAoR2FMg',
  );

  runApp(const MyApp());
}

// Cari bagian MaterialApp di main.dart, lalu ubah 'home' nya
// Ganti bagian MyApp di main.dart menjadi seperti ini:
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Ambil sesi login saat ini
    final session = Supabase.instance.client.auth.currentSession;

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
      // Jika session ada, ke list. Jika tidak, ke login.
      home: session != null ? const TransactionListPage() : const LoginPage(),
    );
  }
}
