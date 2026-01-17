import 'package:flutter/material.dart';

import '../core/app_user.dart';
import '../core/user_role.dart';

import 'login_screen.dart';
import 'section_title.dart';
import 'alert_page.dart';
import 'research_page.dart';
import 'feed_repository.dart';

import 'widgets/alert_card.dart';
import 'widgets/research_card.dart';

class HomeScreen extends StatefulWidget {
  final AppUser user;

  const HomeScreen({super.key, required this.user});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Vet Preventive'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Sair',
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (_) => const LoginScreen(),
                ),
                (route) => false,
              );
            },
          ),
        ],
      ),

      /// FAB apenas para acadêmico e instituição
      floatingActionButton: widget.user.role != UserRole.citizen
          ? FloatingActionButton(
              child: const Icon(Icons.add),
              onPressed: () async {
                if (widget.user.role == UserRole.academic) {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ResearchPage(),
                    ),
                  );
                }

                if (widget.user.role == UserRole.institution) {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const AlertPage(),
                    ),
                  );
                }

                setState(() {}); // atualiza feed ao voltar
              },
            )
          : null,

      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          /// ALERTAS
          const SectionTitle('🚨 Alertas Oficiais'),

          if (FeedRepository.alerts.isEmpty)
            const Text('Nenhum alerta publicado'),

          ...FeedRepository.alerts
              .map((alert) => AlertCard(alert: alert))
              .toList(),

          const SizedBox(height: 24),

          /// PESQUISAS
          const SectionTitle('🧬 Divulgação Científica'),

          if (FeedRepository.researches.isEmpty)
            const Text('Nenhuma pesquisa publicada'),

          ...FeedRepository.researches
              .map((post) => ResearchCard(post: post))
              .toList(),
        ],
      ),
    );
  }
}
