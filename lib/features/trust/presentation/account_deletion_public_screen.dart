import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../config/design_tokens.dart';

class AccountDeletionPublicScreen extends StatelessWidget {
  const AccountDeletionPublicScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: T.canvas,
        appBar: AppBar(
          title: const Text('FREIRAUM – Konto löschen'),
          actions: [
            TextButton(
              onPressed: () => context.go('/legal/privacy'),
              child: const Text('Datenschutz'),
            ),
          ],
        ),
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 720),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: T.surface,
                          borderRadius: BorderRadius.circular(T.radiusSpacious),
                          border: Border.all(color: T.line),
                          boxShadow: T.shadowSmall,
                        ),
                        child: const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.delete_forever_outlined,
                              size: 44,
                              color: T.success,
                            ),
                            SizedBox(height: 16),
                            Text(
                              'FREIRAUM Konto dauerhaft löschen',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            SizedBox(height: 12),
                            Text(
                              'Du kannst die Löschung deines Kontos direkt in FREIRAUM starten und abschließen. Eine E-Mail an den Support ist dafür nicht erforderlich.',
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),
                      const Card(
                        child: Padding(
                          padding: EdgeInsets.all(20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'So funktioniert es',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                              SizedBox(height: 12),
                              Text('1. Melde dich mit deinem FREIRAUM Konto an.'),
                              SizedBox(height: 8),
                              Text('2. Öffne Profil und wähle „Konto löschen“.'),
                              SizedBox(height: 8),
                              Text('3. Bestätige die Löschung mit deinem Passwort und dem Wort DELETE.'),
                              SizedBox(height: 8),
                              Text('4. Dein Konto wird dauerhaft deaktiviert und persönliche Profildaten werden gelöscht oder anonymisiert. Daten, die aufgrund gesetzlicher Pflichten aufbewahrt werden müssen, bleiben nur im erforderlichen Umfang erhalten.'),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),
                      SizedBox(
                        height: 52,
                        child: FilledButton.icon(
                          onPressed: () => context.go('/account/security'),
                          icon: const Icon(Icons.delete_forever_outlined),
                          label: const Text('Konto in FREIRAUM löschen'),
                        ),
                      ),
                      const SizedBox(height: 12),
                      OutlinedButton(
                        onPressed: () => context.go('/login'),
                        child: const Text('Zur FREIRAUM Anmeldung'),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      );
}
