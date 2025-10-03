import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Global Reciprocal Colleges',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Colors.redAccent,
        colorScheme: ColorScheme.fromSwatch().copyWith(
          primary: Colors.redAccent,
          secondary: Colors.red,
        ),
        scaffoldBackgroundColor: Colors.red[50],
      ),
      home: const MainPage(),
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPage();
}

class _MainPage extends State<MainPage> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const HomePage(),
    const InfoPage(
      title: "College of Education",
      description: "The College of Education offers BSEd and BEEd programs, preparing students to become skilled educators in various fields.",
      imageUrl: "https://raw.githubusercontent.com/susijade/Wala-lang/refs/heads/main/3.jpg",
    ),
    const InfoPage(
      title: "College of Accountancy",
      description: "The College of Accountancy provides a BS in Accountancy that prepares students for careers in auditing, taxation, and more.",
      imageUrl: "https://raw.githubusercontent.com/susijade/Wala-lang/refs/heads/main/1.jpg",
    ),
    const InfoPage(
      title: "College of Computer Studies",
      description: "BS in Information Technology program, designed to develop IT professionals in hardware and software technologies.",
      imageUrl: "https://raw.githubusercontent.com/susijade/Wala-lang/refs/heads/main/4.jpg",
    ),
    const InfoPage(
      title: "College of Business Administration",
      description: "The Business Administration program focuses on marketing, market research, advertising, and more.",
      imageUrl: "https://raw.githubusercontent.com/susijade/Wala-lang/refs/heads/main/2.jpg",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Global Reciprocal Colleges'),
        backgroundColor: Colors.red,
      ),
      body: Row(
        children: [
          Expanded(
            child: _pages[_currentIndex],
          ),
          NavigationDrawer(
            currentIndex: _currentIndex,
            onTap: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
          ),
        ],
      ),
    );
  }
}

class NavigationDrawer extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const NavigationDrawer({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 70,
      color: Colors.redAccent,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          IconButton(
            icon: const Icon(Icons.home),
            onPressed: () => onTap(0),
            color: currentIndex == 0 ? Colors.black87 : Colors.white70,
          ),
          IconButton(
            icon: const Icon(Icons.school),
            onPressed: () => onTap(1),
            color: currentIndex == 1 ? Colors.black87 : Colors.white70,
          ),
          IconButton(
            icon: const Icon(Icons.account_balance_rounded),
            onPressed: () => onTap(2),
            color: currentIndex == 2 ? Colors.black87 : Colors.white70,
          ),
          IconButton(
            icon: const Icon(Icons.computer_sharp),
            onPressed: () => onTap(3),
            color: currentIndex == 3 ? Colors.black87 : Colors.white70,
          ),
          IconButton(
            icon: const Icon(Icons.add_business_outlined),
            onPressed: () => onTap(4),
            color: currentIndex == 4 ? Colors.black87 : Colors.white70,
          ),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            "Welcome to GRC!",
            style: TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.bold,
              color: Colors.redAccent,
            ),
          ),
          const SizedBox(height: 30),

          // Image
          ClipOval(
            child: Image.network(
              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQBgVfZH7xXEGbLlbrzvsL73fpsXx3xs-L9QQ&s',
              width: 280,
              height: 280,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 30),

          // Side-by-side text
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Expanded(
                  child: Text(
                    "“GRC is creating a culture for successful, socially responsible, morally upright skilled workers and highly competent professionals through values-based quality education.”",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black87,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(width: 20),
                Expanded(
                  child: Text(
                    "“A global community of excellent individuals with values.”",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black87,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class InfoPage extends StatelessWidget {
  final String title;
  final String description;
  final String imageUrl;

  const InfoPage({
    super.key,
    required this.title,
    required this.description,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),
            Text(
              title,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.red,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [
                  BoxShadow(
                    color: Colors.black26,
                    offset: Offset(0, 4),
                    blurRadius: 6,
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.network(
                  imageUrl,
                  width: double.infinity,
                  height: 250,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                description,
                style: const TextStyle(fontSize: 16, color: Colors.black54),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
