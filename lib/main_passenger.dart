import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'app/app.dart'; // adapte si nécessaire

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://egypmdcsstrljnmffvqf.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImVneXBtZGNzc3RybGpubWZmdnFmIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzA5ODEyNjYsImV4cCI6MjA4NjU1NzI2Nn0.4iqrDR-eJneZgkaDQt1hGLM6-SENh2SpLdTpRtlbcxE',
  );

  runApp(const NjooApp(userType: 'passenger'));
}
