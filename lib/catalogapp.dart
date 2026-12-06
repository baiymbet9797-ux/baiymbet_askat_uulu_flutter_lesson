  import 'package:flutter/material.dart';

  void main() => runApp(CatalogApp());

  class CatalogApp extends StatelessWidget {
    @override
    Widget build(BuildContext context) {
      return MaterialApp(debugShowCheckedModeBanner: false, home: CatalogPage());
    }
  }

  class CatalogPage extends StatelessWidget {
    final List<Map<String, dynamic>> items = [
      {'icon': Icons.book, 
      'title': 'Item 1: Книга', 
      'desc': 'Гарри Потер'},
      {
        'icon': Icons.checkroom,
        'title': 'Item 2: Головной убор',
        'desc': 'Шляпа',
      },
      {'icon': Icons.face, 
      'title': 'Item 3: Косметика', 
      'desc': 'Крем для лица'},
      {
        'icon': Icons.bed,
        'title': 'Item 4: Для спальной комнаты',
        'desc': 'Подушка',
      },
      {'icon': Icons.build, 
      'title': 'Item 5: Хозтовары', 
      'desc': 'Лопата'},
      {
        'icon': Icons.devices,
        'title': 'Item 6: Электроника',
        'desc': 'Холодильник',
      },
      {
        'icon': Icons.directions_car,
        'title': 'Item 7: Авто товары',
        'desc': 'Полики',
      },
      {'icon': Icons.kitchen, 
      'title': 'Item 8: Посуда', 
      'desc': 'Кружка'},
      {
        'icon': Icons.local_drink,
        'title': 'Item 9: Молочные продукты',
        'desc': 'Сыр',
      },
      {
        'icon': Icons.set_meal,
        'title': 'Item 10: Мясо и море продукты',
        'desc': 'Форель',
      },
    ];

    @override
    Widget build(BuildContext context) {
      return Scaffold(
        appBar: AppBar(
          title: Text('Каталог'),
          backgroundColor: Colors.deepOrangeAccent,
          centerTitle: true,
        ),
        body: ListView.builder(
          itemCount: items.length,
          itemBuilder: (context, index) {
            final item = items[index];
            return Padding(
              padding: EdgeInsets.all(16),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.blue.shade100,
                  child: Icon(item['icon'], color: Colors.blue),
                ),
                title: Text(
                  item['title'],
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(item['desc']),
                trailing: Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DetailPage(
                        icon: item['icon'],
                        title: item['title'],
                        description: item['desc'],
                      ),
                    ),
                  );
                },
              ),
            );
          },
        ),
      );
    }
  }

  class DetailPage extends StatefulWidget {
    final IconData icon;
    final String title;
    final String description;

    DetailPage({
      super.key,
      required this.icon,
      required this.title,
      required this.description,
    });
    @override
    State<DetailPage> createState() => DetailPageState();
  }

  class DetailPageState extends State<DetailPage> {
    bool isFavorite = false;

    @override
    Widget build(BuildContext context) {
      return Scaffold(
        appBar: AppBar(
          title: Text(widget.title),
          centerTitle: true,
          backgroundColor: Colors.blue,
        ),
        body: Padding(
          padding: EdgeInsets.all(16),
          child: Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.title,
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 24),
                Text(
                  widget.description,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, color: Colors.grey.shade700),
                ),
                SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  height: 45,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isFavorite ? Colors.green : Colors.blue,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      setState(() {
                        isFavorite = !isFavorite;
                      });
                    },
                    icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
                    label: Text(isFavorite ? 'Добавлено в избранное' : 'Добавить в избранное',),
                  ),
                ),
                SizedBox(height: 16),

                TextButton(onPressed: () => Navigator.pop(context), 
                child: Text('Назад'))
              ],
            ),
          ),
        ),
      );
    }
  }
