import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../../core/constants/app_colors.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _isLoading = false;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _acceptTerms = false;

  Future<void> _signUp() async {
    // Validation
    if (_nameController.text.isEmpty ||
        _emailController.text.isEmpty ||
        _phoneController.text.isEmpty ||
        _passwordController.text.isEmpty) {
      _showError('Veuillez remplir tous les champs');
      return;
    }

    if (_passwordController.text != _confirmPasswordController.text) {
      _showError('Les mots de passe ne correspondent pas');
      return;
    }

    if (_passwordController.text.length < 6) {
      _showError('Le mot de passe doit faire au moins 6 caractères');
      return;
    }

    if (!_acceptTerms) {
      _showError('Veuillez accepter les conditions d\'utilisation');
      return;
    }

    setState(() => _isLoading = true);

    try {
      // 1. Crée l'utilisateur dans Auth avec les métadonnées
      final authResponse = await Supabase.instance.client.auth.signUp(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
        data: {
          'full_name': _nameController.text.trim(),
          'phone': _phoneController.text.trim(),
        },
      );

      if (authResponse.user == null) {
        throw Exception('Erreur lors de la création du compte');
      }

      // 2. Crée le profil dans la table profiles
      await Supabase.instance.client.from('profiles').insert({
        'id': authResponse.user!.id,
        'full_name': _nameController.text.trim(),
        'phone': _phoneController.text.trim(),
        'role': 'passenger', // ← CORRIGÉ : 'role' au lieu de 'user_type'
      });

      // 3. Crée l'entrée dans la table drivers si besoin (optionnel pour passenger)
      // Pas nécessaire pour un passager, seulement pour driver

      if (mounted) {
        _showSuccess('Compte créé avec succès !');

        // Petite pause pour que l'utilisateur voie le message
        await Future.delayed(const Duration(seconds: 1));

        // Redirection vers le login ou home selon votre logique
        Navigator.pushReplacementNamed(context, '/login');
      }
    } on AuthException catch (error) {
      _showError(error.message);
    } on PostgrestException catch (error) {
      // Erreur spécifique à Supabase (contrainte DB, etc.)
      _showError('Erreur base de données: ${error.message}');
    } catch (error) {
      _showError('Erreur : $error');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _showSuccess(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: AppBar(
        backgroundColor: AppColors.black,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back, color: AppColors.primary),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🟡 LOGO
              Center(
                child: Column(
                  children: [
                    const Icon(
                      Icons.local_taxi,
                      size: 50,
                      color: AppColors.primary,
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      "NJO'O",
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // 📝 TITRE
              const Text(
                "Créer un compte",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              // Lien connexion
              Row(
                children: [
                  Text(
                    "Déjà inscrit ? ",
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.7),
                      fontSize: 14,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Text(
                      "Se connecter",
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 32),

              // 📝 NOM COMPLET
              _buildLabel("Nom complet"),
              const SizedBox(height: 8),
              _buildTextField(
                controller: _nameController,
                hint: "Jean Dupont",
                icon: Icons.person_outline,
              ),

              const SizedBox(height: 16),

              // 📧 EMAIL
              _buildLabel("Email"),
              const SizedBox(height: 8),
              _buildTextField(
                controller: _emailController,
                hint: "exemple@email.com",
                icon: Icons.email_outlined,
                keyboardType: TextInputType.emailAddress,
              ),

              const SizedBox(height: 16),

              // 📱 TÉLÉPHONE
              _buildLabel("Téléphone"),
              const SizedBox(height: 8),
              _buildTextField(
                controller: _phoneController,
                hint: "+243 XX XXX XXXX",
                icon: Icons.phone_outlined,
                keyboardType: TextInputType.phone,
              ),

              const SizedBox(height: 16),

              // 🔒 PASSWORD
              _buildLabel("Mot de passe"),
              const SizedBox(height: 8),
              _buildTextField(
                controller: _passwordController,
                hint: "Minimum 6 caractères",
                icon: Icons.lock_outline,
                isPassword: true,
                isConfirm: false,
              ),

              const SizedBox(height: 16),

              // 🔒 CONFIRM PASSWORD
              _buildLabel("Confirmer le mot de passe"),
              const SizedBox(height: 8),
              _buildTextField(
                controller: _confirmPasswordController,
                hint: "Répétez le mot de passe",
                icon: Icons.lock_outline,
                isPassword: true,
                isConfirm: true,
              ),

              const SizedBox(height: 20),

              // ✅ TERMS
              Row(
                children: [
                  SizedBox(
                    width: 24,
                    height: 24,
                    child: Checkbox(
                      value: _acceptTerms,
                      onChanged: (value) {
                        setState(() => _acceptTerms = value ?? false);
                      },
                      fillColor: WidgetStateProperty.all(
                        _acceptTerms ? AppColors.primary : Colors.transparent,
                      ),
                      checkColor: Colors.black,
                      side: BorderSide(color: AppColors.primary),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      "J'accepte les conditions d'utilisation et la politique de confidentialité",
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.7),
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 32),

              // 🔘 BOUTON REGISTER
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _signUp,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  child: _isLoading
                      ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.black,
                    ),
                  )
                      : const Text(
                    "S'inscrire",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 16,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    bool isPassword = false,
    bool isConfirm = false,
    TextInputType? keyboardType,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardDark,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[800]!),
      ),
      child: TextField(
        controller: controller,
        obscureText: isPassword
            ? (isConfirm ? _obscureConfirmPassword : _obscurePassword)
            : false,
        keyboardType: keyboardType,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(color: Colors.white.withOpacity(0.4)),
          prefixIcon: Icon(icon, color: Colors.grey[600]),
          suffixIcon: isPassword
              ? IconButton(
            icon: Icon(
              (isConfirm ? _obscureConfirmPassword : _obscurePassword)
                  ? Icons.visibility_off
                  : Icons.visibility,
              color: Colors.grey[600],
            ),
            onPressed: () {
              setState(() {
                if (isConfirm) {
                  _obscureConfirmPassword = !_obscureConfirmPassword;
                } else {
                  _obscurePassword = !_obscurePassword;
                }
              });
            },
          )
              : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        ),
      ),
    );
  }
}