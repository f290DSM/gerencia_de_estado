import 'package:flutter/material.dart';

class ThemeConfigurationPage extends StatefulWidget {
  const ThemeConfigurationPage({super.key});

  @override
  State<ThemeConfigurationPage> createState() => _ThemeConfigurationPageState();
}

class _ThemeConfigurationPageState extends State<ThemeConfigurationPage> {
  String _selectedTheme = 'light';

  final List<Map<String, dynamic>> _themeOptions = [
    {'value': 'light', 'title': 'Tema Claro', 'icon': Icons.light_mode},
    {'value': 'dark', 'title': 'Tema Escuro', 'icon': Icons.dark_mode},
    {'value': 'system', 'title': 'Padrão do Sistema', 'icon': Icons.settings},
  ];

  final fonts = [
    'Roboto',
    'Open Sans',
    'Lato',
    'Montserrat',
    'Poppins',
    'Nunito',
    'Inter',
    'Raleway',
    'Oswald',
    'Playfair Display',
  ];

  static final Set<String> languages = {'Português', 'Inglês', 'Francês'};
  String _selectedLanguage = languages.elementAt(0);

  MaterialColor _selectedColor = Colors.blue;
  String _selectedFontTitle = 'Roboto';
  String _selectedFontBody = 'Roboto';

  final Map<String, bool> _selectedNotifications = {
    'Agendamentos de Mentorias': false,
    'Calendário Estudantil': false,
    'Eventos Acadêmicos': false,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Configuração de Temas')),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              'Idioma Padrão',
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          SegmentedButton(
            segments: [
              ButtonSegment(
                value: languages.elementAt(0),
                label: Text(
                  languages.elementAt(0),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              ButtonSegment(
                value: languages.elementAt(1),
                label: Text(
                  languages.elementAt(1),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              ButtonSegment(
                value: languages.elementAt(2),
                label: Text(
                  languages.elementAt(2),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
            selected: {_selectedLanguage},
            onSelectionChanged: (Set<String> selection) {
              setState(() {
                _selectedLanguage = selection.first;
              });
            },
          ),
          Divider(height: 32),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Text(
              'Color Scheme',
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          RadioGroup<String>(
            groupValue: _selectedTheme,
            onChanged: (value) {
              setState(() {
                _selectedTheme = value!;
              });
            },
            child: Column(
              children: [
                ..._themeOptions.map((option) {
                  return RadioListTile<String>(
                    title: Text(option['title']),
                    value: option['value'],
                    secondary: Icon(option['icon']),
                  );
                }),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              'Primary Color',
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          Wrap(
            runSpacing: 1,
            spacing: 4,
            children: Colors.primaries.map((color) {
              return FilterChip(
                label: Icon(Icons.color_lens, color: color),
                selected: _selectedColor == color,
                onSelected: (selected) {
                  setState(() {
                    _selectedColor = color;
                  });
                },
              );
            }).toList(),
          ),
          const Divider(height: 24),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16.0),
            child: Text(
              'Tipografia',
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          Text('Titulos', style: Theme.of(context).textTheme.titleSmall),
          DropdownButton<String>(
            isExpanded: true,
            value: _selectedFontTitle,
            items: [
              ...fonts.map((font) {
                return DropdownMenuItem<String>(value: font, child: Text(font));
              }),
            ],
            onChanged: (value) {
              setState(() {
                _selectedFontTitle = value!;
              });
            },
          ),
          SizedBox(height: 16),
          Text('Corpo', style: Theme.of(context).textTheme.titleSmall),
          DropdownButton<String>(
            isExpanded: true,
            value: _selectedFontBody,
            items: [
              ...fonts.map((font) {
                return DropdownMenuItem<String>(value: font, child: Text(font));
              }),
            ],
            onChanged: (value) {
              setState(() {
                _selectedFontBody = value!;
              });
            },
          ),
          Divider(height: 24),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              'Notificações',
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          ..._selectedNotifications.keys.map((os) {
            return CheckboxListTile(
              secondary: Icon(Icons.notifications_outlined),
              selected: _selectedNotifications[os] ?? false,
              value: _selectedNotifications[os],
              title: Text(os, maxLines: 1, overflow: TextOverflow.ellipsis),
              onChanged: (value) {
                setState(() {
                  _selectedNotifications[os] = value!;
                });
              },
            );
          }),
        ],
      ),
    );
  }
}
