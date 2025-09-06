import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Saratov App',
      theme: ThemeData(
        primarySwatch: _createMaterialColor(Color(0xFF1E3A8A)), // Кастомный MaterialColor
        scaffoldBackgroundColor: Color(0xFF1E3A8A), // Темно-синий фон
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.transparent,
          elevation: 0,
          titleTextStyle: TextStyle(
            fontFamily: 'PaluiSPDemo',
            fontSize: 24,
            color: Color(0xFFD1D5DB), // Серый текст
          ),
        ),
        textTheme: TextTheme(
          headlineLarge: TextStyle(fontFamily: 'PaluiSPDemo', fontSize: 24, color: Color(0xFFD1D5DB)),
          bodyMedium: TextStyle(fontFamily: 'GrandisExtended', fontSize: 16, color: Color(0xFFD1D5DB)),
          labelLarge: TextStyle(fontFamily: 'GrandisExtended', fontSize: 14, color: Color(0xFF60A5FA)),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xFF1E3A8A), // Замена primary
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          ),
        ),
      ),
      home: LoginScreen(),
    );
  }

  // Функция для создания MaterialColor из Color
  MaterialColor _createMaterialColor(Color color) {
    List strengths = <double>[.05];
    Map<int, Color> swatch = {};
    final int r = color.red, g = color.green, b = color.blue;

    for (int i = 1; i < 10; i++) {
      strengths.add(0.1 * i);
    }
    for (var strength in strengths) {
      final double ds = 0.5 - strength;
      swatch[(strength * 1000).round()] = Color.fromRGBO(
        r + ((ds < 0 ? r : (255 - r)) * ds).round(),
        g + ((ds < 0 ? g : (255 - g)) * ds).round(),
        b + ((ds < 0 ? b : (255 - b)) * ds).round(),
        1,
      );
    }
    return MaterialColor(color.value, swatch);
  }
}

// Экран логина (псевдорегистрация)
class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  void _login() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => MainScreen(coins: 640)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Саратов'),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1E3A8A), Color(0xFF60A5FA)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Card(
              elevation: 8,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              color: Color(0xFF2A4370),
              child: Padding(
                padding: EdgeInsets.all(24.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: _usernameController,
                      style: TextStyle(color: Color(0xFFD1D5DB)),
                      decoration: InputDecoration(
                        labelText: 'Имя пользователя',
                        labelStyle: TextStyle(color: Color(0xFF60A5FA)),
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Color(0xFF60A5FA)),
                        ),
                        focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Color(0xFFD1D5DB)),
                        ),
                      ),
                    ),
                    TextField(
                      controller: _passwordController,
                      style: TextStyle(color: Color(0xFFD1D5DB)),
                      decoration: InputDecoration(
                        labelText: 'Пароль',
                        labelStyle: TextStyle(color: Color(0xFF60A5FA)),
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Color(0xFF60A5FA)),
                        ),
                        focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Color(0xFFD1D5DB)),
                        ),
                      ),
                      obscureText: true,
                    ),
                    SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: _login,
                      child: Text('Войти'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Главный экран (Frame 1)
class MainScreen extends StatefulWidget {
  final int coins;

  MainScreen({required this.coins});

  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> with SingleTickerProviderStateMixin {
  int _coins = 0;
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _coins = widget.coins;
    _controller = AnimationController(
      duration: Duration(milliseconds: 500),
      vsync: this,
    );
    _animation = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _showLandmarkInfo(String landmarkName) {
    String description;
    switch (landmarkName) {
      case 'Дост. 2':
        description = 'Цирк имени братьев никитиных - трам парам парам парам описание рифма дружу';
        break;
      default:
        description = 'Информация отсутствует.';
    }

    showModalBottomSheet(
      context: context,
      backgroundColor: Color(0xFF2A4370),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) => Container(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(landmarkName, style: Theme.of(context).textTheme.headlineLarge),
            SizedBox(height: 10),
            Text(description, style: Theme.of(context).textTheme.bodyMedium),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Закрыть'),
            ),
          ],
        ),
      ),
    );
  }

  void _openShop() {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (_, __, ___) => ShopScreen(),
        transitionsBuilder: (_, animation, __, child) => FadeTransition(opacity: animation, child: child),
        transitionDuration: Duration(milliseconds: 300),
      ),
    );
  }

  void _openProfile() {
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (_, __, ___) => ProfileScreen(),
        transitionsBuilder: (_, animation, __, child) => FadeTransition(opacity: animation, child: child),
        transitionDuration: Duration(milliseconds: 300),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/mapBackground.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          // Кнопка достопримечательности (только Дост. 2)
          Positioned(
            top: 200,
            right: 20,
            child: GestureDetector(
              onTap: () => _showLandmarkInfo('Дост. 2'),
              child: AnimatedBuilder(
                animation: _animation,
                builder: (context, child) => Transform.scale(
                  scale: _animation.value + 0.95,
                  child: Image.asset(
                    'assets/dostbutton.png',
                    width: 50,
                    height: 50,
                  ),
                ),
              ),
            ),
          ),
          // Количество монеток (открытие магазина)
          Positioned(
            top: 20,
            left: 20,
            child: GestureDetector(
              onTap: _openShop,
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                color: Color(0xFF2A4370),
                child: Padding(
                  padding: EdgeInsets.all(4.0),
                  child: Row(
                    children: [
                      Text('640', style: Theme.of(context).textTheme.bodyMedium),
                      SizedBox(width: 4),
                      Image.asset('assets/calach.png', width: 16, height: 16),
                    ],
                  ),
                ),
              ),
            ),
          ),
          // Кнопка профиля
          Positioned(
            bottom: 20,
            left: 20,
            child: GestureDetector(
              onTap: _openProfile,
              child: AnimatedBuilder(
                animation: _animation,
                builder: (context, child) => Transform.scale(
                  scale: _animation.value + 0.95,
                  child: CircleAvatar(
                    radius: 20,
                    backgroundColor: Color(0xFF2A4370),
                    child: CircleAvatar(
                      radius: 18,
                      backgroundImage: AssetImage('assets/avatar_placeholder.png'),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Экран магазина (Frame 3)


class ShopScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: CircleAvatar(
            backgroundColor: Colors.white,
            radius: 16,
            child: Icon(Icons.arrow_back, color: Color(0xFF1E3A8A), size: 20),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Саратов - Магазин', style: TextStyle(fontFamily: 'PaluiSPDemo', fontSize: 24, color: Color(0xFFD1D5DB))),
      ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/frame9.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: ListView(
          padding: EdgeInsets.all(16.0),
          children: [
            // Первый ряд больших карточек (горизонтальный скроллинг)
            SizedBox(
              height: 320,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 3,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.only(right: 10),
                    child: Column(
                      children: [
                        Card(
                          elevation: 6,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          clipBehavior: Clip.antiAlias,
                          child: InkWell(
                            onTap: () {},
                            borderRadius: BorderRadius.circular(16),
                            child: Image.asset(
                              'assets/item.jpg',
                              fit: BoxFit.cover,
                              width: 200,
                              height: 230,
                            ),
                          ),
                        ),
                        Container(
                          width: 200,
                          padding: EdgeInsets.all(8.0),
                          decoration: BoxDecoration(
                            color: Colors.blue,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                '256',
                                style: TextStyle(
                                  fontFamily: 'PaluiSPDemo',
                                  fontSize: 20,
                                  color: Color(0xFF60A5FA),
                                ),
                              ),
                              SizedBox(width: 4),
                              Image.asset('assets/calach.png', width: 20, height: 20),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 20),
            // Ряд категорий
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildCategoryChip(context, 'Сувениры'),
                  SizedBox(width: 10),
                  _buildCategoryChip(context, 'Купоны'),
                  SizedBox(width: 10),
                  _buildCategoryChip(context, 'Одежда'),
                  SizedBox(width: 10),
                  _buildCategoryChip(context, 'Еда'),
                  SizedBox(width: 10),
                  _buildCategoryChip(context, 'Прочее'),
                ],
              ),
            ),
            SizedBox(height: 20),
            // Остальные карточки (вертикальный список)
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: 6,
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.only(bottom: 10),
                  child: Column(
                    children: [
                      Card(
                        elevation: 4,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        clipBehavior: Clip.antiAlias,
                        child: InkWell(
                          onTap: () {},
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(
                            'assets/item.jpg',
                            fit: BoxFit.cover,
                            width: 200,
                            height: 230,
                          ),
                        ),
                      ),
                      Container(
                        width: 200,
                        padding: EdgeInsets.all(8.0),
                        decoration: BoxDecoration(
                          color: Colors.blue,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              '256',
                              style: TextStyle(
                                fontFamily: 'PaluiSPDemo',
                                fontSize: 18,
                                color: Color(0xFF60A5FA),
                              ),
                            ),
                            SizedBox(width: 4),
                            Image.asset('assets/calach.png', width: 16, height: 16),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryChip(BuildContext context, String label) {
    return Chip(
      label: Text(
        label,
        style: TextStyle(fontFamily: 'PaluiSPDemo', fontSize: 16, color: Color(0xFF1E3A8A)),
      ),
      backgroundColor: Colors.white.withOpacity(0.9),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    );
  }
}
  @override
  Widget build(BuildContext context) {
    // Список цен для первых трех карточек (верхних)
    final List<int> topCardPrices = [100, 200, 300];

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: CircleAvatar(
            backgroundColor: Colors.white,
            radius: 16,
            child: Icon(Icons.arrow_back, color: Color(0xFF1E3A8A), size: 20),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Магазин', style: TextStyle(fontFamily: 'PaluiSPDemo', fontSize: 24, color: Color(0xFFD1D5DB))),
      ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/frame9.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: ListView(
          padding: EdgeInsets.all(16.0),
          children: [
            // Первый ряд больших карточек (горизонтальный скроллинг)
            SizedBox(
              height: 320, // Сохранено для устранения переполнения
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 3,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.only(right: 10),
                    child: Column(
                      children: [
                        Card(
                          elevation: 6,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          clipBehavior: Clip.antiAlias,
                          child: InkWell(
                            onTap: () {},
                            borderRadius: BorderRadius.circular(16),
                            child: Image.asset(
                              'assets/item.jpg',
                              fit: BoxFit.cover,
                              width: 200,
                              height: 230,
                            ),
                          ),
                        ),
                        Container(
                          width: 200,
                          padding: EdgeInsets.all(8.0),
                          color: Colors.blue, // Прозрачный фон
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                '100',
                                style: TextStyle(
                                  fontFamily: 'PaluiSPDemo',
                                  fontSize: 20,
                                  color: Color(0xFF60A5FA),
                                ),
                              ),
                              SizedBox(width: 4),
                              Image.asset('assets/calach.png', width: 20, height: 20),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 20),
            // Ряд категорий
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildCategoryChip(context, 'Сувениры'),
                  SizedBox(width: 10),
                  _buildCategoryChip(context, 'Купоны'),
                  SizedBox(width: 10),
                  _buildCategoryChip(context, 'Одежда'),
                  SizedBox(width: 10),
                  _buildCategoryChip(context, 'Еда'),
                  SizedBox(width: 10),
                  _buildCategoryChip(context, 'Прочее'),
                ],
              ),
            ),
            SizedBox(height: 20),
            // Остальные карточки (вертикальный список)
            ListView.builder(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: 6,
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.only(bottom: 10),
                  child: Column(
                    children: [
                      Card(
                        elevation: 4,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        clipBehavior: Clip.antiAlias,
                        child: InkWell(
                          onTap: () {},
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(
                            'assets/item.jpg',
                            fit: BoxFit.cover,
                            width: 200,
                            height: 230,
                          ),
                        ),
                      ),
                      Container(
                        width: 200,
                        padding: EdgeInsets.all(8.0),
                        color: Colors.transparent, // Прозрачный фон
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              '64',
                              style: TextStyle(
                                fontFamily: 'PaluiSPDemo',
                                fontSize: 18,
                                color: Color(0xFF60A5FA),
                              ),
                            ),
                            SizedBox(width: 4),
                            Image.asset('assets/calach.png', width: 16, height: 16),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryChip(BuildContext context, String label) {
    return Chip(
      label: Text(
        label,
        style: TextStyle(fontFamily: 'PaluiSPDemo', fontSize: 16, color: Color(0xFF1E3A8A)),
      ),
      backgroundColor: Colors.white.withOpacity(0.9),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    );
  }


// Экран профиля (Frame 2)
class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Профиль'),
      ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/frame9.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: ListView(
          padding: EdgeInsets.all(16.0),
          children: [
            Center(
              child: CircleAvatar(
                radius: 20,
                backgroundColor: Color(0xFF2A4370).withOpacity(0.8),
                child: CircleAvatar(
                  radius: 18,
                  backgroundImage: AssetImage('assets/avatar_placeholder.png'),
                ),
              ),
            ),
            SizedBox(height: 20),
            _buildListTile(context, Icons.payment, 'Карта туриста'),
            _buildListTile(context, Icons.book, 'Библиотека'),
            _buildListTile(context, Icons.settings, 'Настройки'),
            _buildListTile(context, Icons.question_answer, 'Поддержка'),
          ],
        ),
      ),
    );
  }

  Widget _buildListTile(BuildContext context, IconData icon, String title) {
    return Card(
      elevation: 4,
      margin: EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: Color(0xFF2A4370).withOpacity(0.8),
      child: ListTile(
        leading: Icon(icon, color: Color(0xFF60A5FA)),
        title: Text(title, style: Theme.of(context).textTheme.bodyMedium),
        onTap: () {},
      ),
    );
  }
}