import 'package:flutter/material.dart';
import 'pages/practical1_navigation.dart';
import 'pages/practical2_temperature.dart';
import 'pages/practical3_todo.dart';
import 'pages/practical4_student_records.dart';
import 'pages/practical5_registration.dart';
import 'pages/practical6_notes.dart';
import 'pages/practical7_product_catalog.dart';
import 'pages/practical8_api_data.dart';
import 'pages/practical9_login_auth.dart';
import 'pages/practical10_deployment.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final List<Map<String, dynamic>> practicals = [
    {
      'title': 'Navigation Basics',
      'subtitle': 'Learn Flutter navigation patterns',
      'icon': Icons.navigation,
      'color': Colors.blue,
      'widget': Practical1Navigation()
    },
    {
      'title': 'Temp. Converter',
      'subtitle': 'Convert between temperature units',
      'icon': Icons.thermostat,
      'color': Colors.orange,
      'widget': Practical2Temperature()
    },
    {
      'title': 'Todo Manager',
      'subtitle': 'Manage your daily tasks',
      'icon': Icons.check_circle,
      'color': Colors.green,
      'widget': Practical3Todo()
    },
    {
      'title': 'Student Records',
      'subtitle': 'Student management system',
      'icon': Icons.school,
      'color': Colors.purple,
      'widget': Practical4StudentRecords()
    },
    {
      'title': 'User Registration',
      'subtitle': 'User registration and forms',
      'icon': Icons.person_add,
      'color': Colors.teal,
      'widget': Practical5StudentRecordsApp()
    },
    {
      'title': 'Notes App',
      'subtitle': 'Create and manage notes',
      'icon': Icons.note_alt,
      'color': Colors.amber,
      'widget': Practical6Notes()
    },
    {
      'title': 'Product Catalog',
      'subtitle': 'Browse product listings',
      'icon': Icons.shopping_bag,
      'color': Colors.red,
      'widget': Practical7ProductCatalog()
    },
    {
      'title': 'API Integration',
      'subtitle': 'Fetch and display API data',
      'icon': Icons.api,
      'color': Colors.indigo,
      'widget': Practical8ApiDataApp()
    },
    {
      'title': 'Authentication',
      'subtitle': 'Login and user authentication',
      'icon': Icons.lock,
      'color': Colors.pink,
      'widget': Practical9LoginAuth()
    },
    {
      'title': 'App Deployment',
      'subtitle': 'Deploy your Flutter app',
      'icon': Icons.cloud_upload,
      'color': Colors.cyan,
      'widget': Practical10DeploymentInfo()
    },
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Practicals',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
        fontFamily: 'Roboto',
      ),
      home: PracticalHomePage(practicals: practicals),
      debugShowCheckedModeBanner: false,
    );
  }
}

class PracticalHomePage extends StatelessWidget {
  final List<Map<String, dynamic>> practicals;

  const PracticalHomePage({Key? key, required this.practicals}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200.0,
            floating: false,
            pinned: true,
            backgroundColor: Colors.blue[700],
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                'Flutter Practicals',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                ),
              ),
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Colors.blue[700]!,
                      Colors.blue[500]!,
                      Colors.lightBlue[400]!,
                    ],
                  ),
                ),
                child: Center(
                  child: Icon(
                    Icons.code,
                    size: 80,
                    color: Colors.white.withOpacity(0.3),
                  ),
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: EdgeInsets.all(16.0),
            sliver: SliverGrid(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.95,
                crossAxisSpacing: 16.0,
                mainAxisSpacing: 16.0,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  return _buildPracticalCard(context, practicals[index], index);
                },
                childCount: practicals.length,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPracticalCard(BuildContext context, Map<String, dynamic> practical, int index) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => practical['widget'],
              ),
            );
          },
          child: Padding(
            padding: EdgeInsets.all(12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  flex: 2,
                  child: Container(
                    padding: EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: practical['color'].withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      practical['icon'],
                      size: 28,
                      color: practical['color'],
                    ),
                  ),
                ),
                SizedBox(height: 8),
                Flexible(
                  flex: 2,
                  child: Text(
                    practical['title'],
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[800],
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(height: 4),
                Flexible(
                  flex: 2,
                  child: Text(
                    practical['subtitle'],
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.grey[600],
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(height: 8),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: practical['color'],
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: practical['color'].withOpacity(0.3),
                        blurRadius: 4,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Text(
                    'Practical ${index + 1}',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}