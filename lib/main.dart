import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'login_page.dart';

void main() {
  runApp(const SmartKosApp());
}

class SmartKosApp extends StatelessWidget {
  const SmartKosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Kos',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.grey[50],
        primaryColor: Colors.orange[100],
        fontFamily: 'Roboto',
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.orange[100],
          foregroundColor: Colors.black87,
          elevation: 0,
          titleTextStyle: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
            letterSpacing: 1.2,
          ),
        ),
        colorScheme: ColorScheme.fromSwatch(
          primarySwatch: Colors.orange,
        ).copyWith(secondary: Colors.orange[700]),
      ),
      home: const LoginPage(),
    );
  }
}

class HomePage extends StatefulWidget {
  final String username;

  const HomePage({super.key, this.username = 'Penghuni Kos'});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String selectedRange = 'Hari ini';

  List<FlSpot> getTemperatureData() {
    switch (selectedRange) {
      case '7 Hari':
        return List.generate(7, (i) => FlSpot(i.toDouble(), 27 + (i % 3)));
      case '30 Hari':
        return List.generate(30, (i) => FlSpot(i.toDouble(), 27 + (i % 3)));
      default:
        return [FlSpot(0, 28), FlSpot(1, 29), FlSpot(2, 30), FlSpot(3, 28)];
    }
  }

  List<FlSpot> getHumidityData() {
    switch (selectedRange) {
      case '7 Hari':
        return List.generate(7, (i) => FlSpot(i.toDouble(), 60 + (i % 4)));
      case '30 Hari':
        return List.generate(30, (i) => FlSpot(i.toDouble(), 60 + (i % 4)));
      default:
        return [FlSpot(0, 62), FlSpot(1, 63), FlSpot(2, 61), FlSpot(3, 64)];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Smart Kos'), centerTitle: true),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.orangeAccent),
              child: Text(
                'Menu',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: const Text('Logout'),
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginPage()),
                );
              },
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildWelcomeCard(),
            const SizedBox(height: 24),
            _buildInfoCards(),
            const SizedBox(height: 32),
            _buildChartCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildWelcomeCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFFFF3E0), Color(0xFFFFE0B2)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.orange.withOpacity(0.2),
            blurRadius: 8,
            offset: const Offset(2, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 26,
            backgroundColor: Colors.white,
            child: Icon(Icons.person, size: 30, color: Colors.deepOrange),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              'Selamat Datang, ${widget.username}!',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.deepOrange,
                letterSpacing: 1.1,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCards() {
    return Row(
      children: const [
        Expanded(
          child: InfoCard(
            icon: Icons.thermostat_outlined,
            label: 'Suhu',
            value: '28.0 °C',
            iconColor: Colors.red,
            gradientColors: [Color(0xFFFFE5E5), Color(0xFFFFB3B3)],
            isDigitalFont: true,
          ),
        ),
        SizedBox(width: 16),
        Expanded(
          child: InfoCard(
            icon: Icons.water_drop_outlined,
            label: 'Kelembapan',
            value: '65.0 %',
            iconColor: Colors.blue,
            gradientColors: [Color(0xFFE5F0FF), Color(0xFFB3D1FF)],
            isDigitalFont: true,
          ),
        ),
      ],
    );
  }

  Widget _buildChartCard() {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      margin: const EdgeInsets.only(top: 8),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Row(
                    children: const [
                      Icon(Icons.show_chart, color: Colors.orange),
                      SizedBox(width: 8),
                      Flexible(
                        child: Text(
                          'Grafik Suhu & Kelembapan',
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                DropdownButton<String>(
                  value: selectedRange,
                  items:
                      ['Hari ini', '7 Hari', '30 Hari']
                          .map(
                            (item) => DropdownMenuItem(
                              value: item,
                              child: Text(item),
                            ),
                          )
                          .toList(),
                  onChanged: (val) {
                    if (val != null) {
                      setState(() => selectedRange = val);
                    }
                  },
                ),
              ],
            ),
            const SizedBox(height: 12),
            AspectRatio(
              aspectRatio: 1.8,
              child: LineChart(
                LineChartData(
                  minY: 20,
                  maxY: 70,
                  titlesData: FlTitlesData(
                    show: true,
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        interval: 10,
                        getTitlesWidget: (value, _) => Text('${value.toInt()}'),
                        reservedSize: 30,
                      ),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        interval: selectedRange == '30 Hari' ? 5 : 1,
                        getTitlesWidget:
                            (value, _) => Text(
                              'H${value.toInt() + 1}',
                              style: const TextStyle(fontSize: 10),
                            ),
                        reservedSize: 28,
                      ),
                    ),
                    rightTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    topTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                  ),
                  gridData: FlGridData(
                    show: true,
                    drawVerticalLine: true,
                    horizontalInterval: 10,
                    getDrawingHorizontalLine:
                        (_) =>
                            FlLine(color: Colors.grey.shade300, strokeWidth: 1),
                    getDrawingVerticalLine:
                        (_) =>
                            FlLine(color: Colors.grey.shade200, strokeWidth: 1),
                  ),
                  borderData: FlBorderData(show: false),
                  lineBarsData: [
                    LineChartBarData(
                      spots: getTemperatureData(),
                      isCurved: true,
                      color: Colors.redAccent,
                      barWidth: 3,
                      isStrokeCapRound: true,
                      dotData: FlDotData(show: false),
                      belowBarData: BarAreaData(
                        show: true,
                        color: Colors.redAccent.withOpacity(0.2),
                      ),
                    ),
                    LineChartBarData(
                      spots: getHumidityData(),
                      isCurved: true,
                      color: Colors.blue,
                      barWidth: 3,
                      isStrokeCapRound: true,
                      dotData: FlDotData(show: false),
                      belowBarData: BarAreaData(
                        show: true,
                        color: Colors.blue.withOpacity(0.2),
                      ),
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
}

class InfoCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color iconColor;
  final List<Color> gradientColors;
  final bool isDigitalFont;

  const InfoCard({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    required this.iconColor,
    required this.gradientColors,
    this.isDigitalFont = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: gradientColors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: iconColor.withOpacity(0.2),
            blurRadius: 8,
            offset: const Offset(2, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 26,
            backgroundColor: Colors.white.withOpacity(0.3),
            child: Icon(icon, size: 30, color: iconColor),
          ),
          const SizedBox(height: 10),
          Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
              fontSize: 28,
              color: Colors.black,
              fontFamily: isDigitalFont ? 'Digital7' : null,
              letterSpacing: 2.5,
            ),
          ),
        ],
      ),
    );
  }
}
