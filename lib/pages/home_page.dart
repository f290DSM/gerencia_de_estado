import 'package:flutter/material.dart';
import 'package:gerencia_de_estado/pages/widgets/destination_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home Page')),
      body: Column(
        children: [
          DestinationTileWidget(
            icon: Icons.add,
            title: 'Counter',
            subtitle: 'Um simples contador de cliques',
            destination: '/counter',
          ),
          DestinationTileWidget(
            icon: Icons.palette,
            title: 'Theme Configuration',
            subtitle: 'Configurar o tema da aplicação',
            destination: '/theme',
          ),
          DestinationTileWidget(
            icon: Icons.login,
            title: 'Login',
            subtitle: 'Fazer login na aplicação',
            destination: '/login',
          ),
          DestinationTileWidget(
            icon: Icons.info,
            title: 'Other',
            subtitle: 'Outra página',
            destination: '/other',
          ),
        ],
      ),
    );
  }
}
