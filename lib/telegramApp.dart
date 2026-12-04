
import 'package:flutter/material.dart';

class TelegramApp extends StatefulWidget {
  @override
  State<TelegramApp> createState() => TelegramAppState();
}

class TelegramAppState extends State<TelegramApp> {
  ThemeMode themeMode = ThemeMode.light;
  void toggleTheme() {
    setState(() {
      themeMode = themeMode == ThemeMode.light
          ? ThemeMode.dark
          : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.grey.shade200,
        colorSchemeSeed: Color(0xFF2AABEE),
        drawerTheme: DrawerThemeData(backgroundColor: Colors.white),
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.black,
        appBarTheme: AppBarTheme(backgroundColor: Colors.deepPurpleAccent),
        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: Colors.deepPurpleAccent,
        ),
      ),

      home: HomePage(onToggleTheme: toggleTheme,
      themeMode: themeMode),
      themeMode: themeMode,

    );
  }
}

class HomePage extends StatefulWidget {
  final VoidCallback onToggleTheme;
  final ThemeMode themeMode;
  const HomePage({
    super.key,
    required this.onToggleTheme,
    required this.themeMode,
    });

 @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  // Список экранов, которые будут переключаться по нажатию снизу
  final List<Widget> _screens = [
    ChatsPage(),
    CallPage(),
    ContacktPage(),
    SettingsPage(),
    /*Center(child: Text('Чаты', style: TextStyle(fontSize: 24))),
    Center(child: Text('Список звонков', style: TextStyle(fontSize: 24))),
    Center(child: Text('Список Контактов', style: TextStyle(fontSize: 24))),
    Center(child: Text('Настройки', style: TextStyle(fontSize: 24))),*/
  ];

  // Заголовки для AppBar
  final List<String> _titles = [
    'Telegram',
    'Звонки',
    'Контакты',
    'Настройки',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     
      body: _screens[_currentIndex],
      drawer: DrawerApp(
        onToggleTheme: widget.onToggleTheme,
        themeMode: widget.themeMode,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Color(0xFF2AABEE),
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.chat),
            label: 'Чаты',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.call),
            label: 'Звонки',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_4),
            label: 'Контакты',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Настройки',
          ),
        ],
      ),
    );
  }
}


class DrawerApp extends StatelessWidget {
  final VoidCallback onToggleTheme;
  final ThemeMode themeMode;
  const DrawerApp({
    super.key,
    required this.onToggleTheme,
    required this.themeMode,
  });
  @override
  Widget build(BuildContext context) {
    final telegramBlue = Color(0xFF2AABEE);
   

    return Drawer(
      child: ListView(
        padding: EdgeInsets.all(8),
        children: [
           SwitchListTile(secondary: Icon(Icons.dark_mode, color: Colors.deepPurple),
    title: Text('Темная тема '),
    value: themeMode == ThemeMode.dark,
    onChanged: (value) => onToggleTheme(),),
          Container(
            height: 170,
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(color: telegramBlue),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white,
                  child: Icon(
                    Icons.person_4,
                    size: 45,
                    color: Color(0xFF2AABEE),
                  ),
                ),
                SizedBox(height: 12),

                Text(
                  'Байымбет Аскат уулу',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text(
                  '+996 706 940 640 ',
                  style: TextStyle(color: Colors.white),
                ),
              ],
            ),
          ),
          drawerItem(
            context,
            icon: Icons.chat,
            title: 'Чаты',
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ChatsPage())),
          ),
          drawerItem(
            context,
            icon: Icons.call,
            title: 'Звонки',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => CallPage()),
            ),
          ),
          drawerItem(
            context,
            icon: Icons.person_4,
            title: 'Контакты',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => ContacktPage()),
            ),
          ),

          Divider(),
          drawerItem(
            context,
            icon: Icons.settings,
            title: 'Настроки',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => SettingsPage()),
            ),
          ),
          drawerItem(
            context,
            icon: Icons.help,
            title: 'Служба поддержки',
            onTap: () {},
          ),
        ],
      ),
    );
    
  }

  Widget drawerItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.deepPurple),
      title: Text(title),
      onTap: onTap,
      horizontalTitleGap: 8,
    );
  }
}



class ContacktPage extends StatelessWidget {
  const ContacktPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Контакты')),
      body: Center(
        child: Text('Список Контактов.', style: TextStyle(fontSize: 24)),
      ),
    );
  }
}

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Настройки')),
      body: Center(child: Text('Настройки', style: TextStyle(fontSize: 24))),
    );
  }
}
class ChatsPage extends StatelessWidget {
  const ChatsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final chats = [
      {'name': 'Алексей', 'msg': 'Привет! Как дела?', 'time': '12:30'},
      {'name': 'Flutter Group', 'msg': 'Новое задание 👨🏻‍💻', 'time': '11:15'},
      {'name': 'Мама', 'msg': 'Позвони мне', 'time': '10:02'},
      {'name': 'Telegram', 'msg': 'Обновление приложения', 'time': 'Вчера'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Чаты'), centerTitle: true),
    
      body: ListView.separated(  itemCount: chats.length,
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final chat = chats[index];
        final name = chat['name']!;
        return ListTile(
          leading: CircleAvatar(
            backgroundColor: Colors.blue.shade200,
            child: Text(
              name[0], // Первая буква имени
              style: const TextStyle(color: Colors.black87),
            ),
          ),
          title: Text(
            name,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text(chat['msg']!),
          trailing: Text(
            chat['time']!,
            style: const TextStyle(fontSize: 12, color: Colors.grey),
          ),
          onTap: () {},
        );
      
      },),
    );
  }
}
class CallPage extends StatelessWidget {
  const CallPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Звонки'), centerTitle: true),
      body: ListView(
        children: [
          ListTile(
            leading: CircleAvatar(backgroundColor: Colors.blue.shade100, child: Text('М')),
            title: Text('Мама'),
            subtitle: Text('Сегодня'),
            trailing: Icon(Icons.call_received, color: Colors.green),
          ),
          ListTile(
            leading: CircleAvatar(backgroundColor: Colors.blue.shade100, child: Text('А')),
            title: Text('Алексей'),
            subtitle: Text('Вчера'),
            trailing: Icon(Icons.call_made, color: Colors.green),
          ),
          ListTile(
            leading: CircleAvatar(backgroundColor: Colors.blue.shade100, child: Text('М')),
            title: Text('Мария'),
            subtitle: Text('20 мая'),
            trailing: Icon(Icons.call_received, color: Colors.green),
          ),
        ],
      ),
    );
  }
}