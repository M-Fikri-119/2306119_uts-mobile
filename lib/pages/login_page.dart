import 'package:adventurer_guild/widgets/input_field_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _levelController = TextEditingController();
  final TextEditingController _rankController = TextEditingController();
  final TextEditingController _jobController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _levelController.dispose();
    _rankController.dispose();
    _jobController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorSheme = Theme.of(context).colorScheme;
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: NetworkImage('https://images.unsplash.com/photo-1578662996442-48f60103fc96?auto=format&fit=crop&w=1200&q=80'), // Fantasy castle background
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              Colors.black.withOpacity(0.6),
              BlendMode.darken,
            ),
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.7),
                      borderRadius: BorderRadius.circular(28),
                      border: Border.all(color: const Color(0xFFDAA520), width: 2),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.5),
                          blurRadius: 32,
                          offset: const Offset(0, 18),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Title with decorative line
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            color: const Color(0xFFDAA520).withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(color: const Color(0xFFDAA520), width: 1),
                          ),
                          child: Text(
                            '⚔ GUILD REGISTRATION ⚔',
                            style: GoogleFonts.cinzel(
                              textStyle: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFFDAA520),
                                letterSpacing: 2,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          "Enter your identity",
                          style: GoogleFonts.cinzel(
                            textStyle: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              letterSpacing: 1,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          "Before you enter the guild, fill the scroll with your true credentials.",
                          style: GoogleFonts.inter(
                            textStyle: TextStyle(fontSize: 13, color: Colors.white70, height: 1.6),
                          ),
                        ),
                        const SizedBox(height: 24),
                        Inputfieldwidget(
                          controller: _nameController,
                          label: "Name",
                          hintText: "Identify yourself, traveler..",
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Don't stand there silent! Fill out the scroll or move along.";
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 20),
                        Inputfieldwidget(
                          controller: _levelController,
                          keyboardType: TextInputType.number,
                          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                          label: "Level of Attainment",
                          hintText: "Show us the fruits of your labor...",
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Don't stand there silent! Fill out the scroll or move along.";
                            }
                            final parsed = int.tryParse(value);
                            if (parsed == null || parsed <= 0) {
                              return "Your level cannot be a negative value.";
                            }
                            if (value.length > 3) {
                              return "Keep your level number realistic.";
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 20),
                        Inputfieldwidget(
                          controller: _rankController,
                          maxLength: 2,
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(
                              RegExp('[a-z]', caseSensitive: false),
                            ),
                          ],
                          label: "Guild Rank",
                          hintText: "What is your place among the adventurers?",
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Fill out.";
                            }
                            if (!RegExp(r'^[A-Fa-f]{1,2}$').hasMatch(value)) {
                              return "The Guild only recognizes ranks from A through F.";
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 20),
                        Inputfieldwidget(
                          controller: _jobController,
                          label: "Job Class",
                          hintText: "Tell us your path to glory...",
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Don't stand there silent! Fill out the scroll or move along.";
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 28),
                        SizedBox(
                          height: 55,
                          width: double.infinity,
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFF8B4513), Color(0xFF6B3410)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: const Color(0xFFDAA520), width: 2),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFFDAA520).withValues(alpha: 0.4),
                                  blurRadius: 12,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: ElevatedButton(
                              onPressed: () {
                                if (_formKey.currentState!.validate()) {
                                  Navigator.pushReplacementNamed(
                                    context,
                                    "/home",
                                    arguments: {
                                      'name': _nameController.text,
                                      'level': int.parse(_levelController.text),
                                      'role': _jobController.text,
                                      'rank': _rankController.text.toUpperCase(),
                                    },
                                  );
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.transparent,
                                shadowColor: Colors.transparent,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: Text(
                                "⚔ ACCESS THE GUILD ⚔",
                                style: GoogleFonts.cinzel(
                                  textStyle: const TextStyle(
                                    letterSpacing: 2,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFFDAA520),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildBadge(colorSheme, Icons.shield, 'Secure', 'Guild access'),
                      _buildBadge(colorSheme, Icons.star, 'Legend', 'Prove yourself'),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBadge(ColorScheme colorSheme, IconData icon, String title, String detail) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 24,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          children: [
            Icon(icon, color: colorSheme.primary, size: 24),
            const SizedBox(height: 10),
            Text(title, style: TextStyle(fontWeight: FontWeight.w700, color: colorSheme.primary)),
            const SizedBox(height: 4),
            Text(detail, textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: Colors.grey.shade700)),
          ],
        ),
      ),
    );
  }
}
