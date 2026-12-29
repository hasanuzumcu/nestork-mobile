import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'locations.dart';
import 'splash_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const EmlakAIApp());
}

const Color kPrimaryGreen = Color(0xFF20935C);
const Color kSecondaryMagenta = Color(0xFF922057);

class EmlakAIApp extends StatefulWidget {
  const EmlakAIApp({super.key});

  @override
  State<EmlakAIApp> createState() => _EmlakAIAppState();
}

class _EmlakAIAppState extends State<EmlakAIApp> {
  ThemeMode themeMode = ThemeMode.light;

  void toggleDarkMode(bool isDark) {
    setState(() {
      themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    final lightScheme = ColorScheme.fromSeed(
      seedColor: kPrimaryGreen,
      primary: kPrimaryGreen,
      secondary: kSecondaryMagenta,
      surface: Colors.white,
    );

    final darkScheme = ColorScheme.fromSeed(
      seedColor: kPrimaryGreen,
      brightness: Brightness.dark,
      primary: kPrimaryGreen,
      secondary: kSecondaryMagenta,
    );

    InputDecorationTheme buildInputTheme(Color fillColor, Color borderColor) {
      return InputDecorationTheme(
        filled: true,
        fillColor: fillColor,
        floatingLabelBehavior: FloatingLabelBehavior.always,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: borderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: kPrimaryGreen, width: 2),
        ),
        contentPadding: const EdgeInsets.fromLTRB(16, 22, 16, 10),
      );
    }

    return MaterialApp(
      title: 'Nestork',
      debugShowCheckedModeBanner: false,
      themeMode: themeMode,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: lightScheme,
        scaffoldBackgroundColor: const Color(0xFFF6F8F7),
        appBarTheme: const AppBarTheme(
          elevation: 0,
          centerTitle: true,
          backgroundColor: kSecondaryMagenta,
          foregroundColor: Colors.white,
        ),
        inputDecorationTheme: buildInputTheme(Colors.white, Colors.grey.shade300),
        cardTheme: CardThemeData(
          elevation: 0,
          color: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: kPrimaryGreen,
            foregroundColor: Colors.white,
          ),
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Colors.white,
          selectedItemColor: kPrimaryGreen,
          unselectedItemColor: Colors.black45,
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: darkScheme,
        scaffoldBackgroundColor: const Color(0xFF121212),
        appBarTheme: const AppBarTheme(
          elevation: 0,
          centerTitle: true,
          backgroundColor: kSecondaryMagenta,
          foregroundColor: Colors.white,
        ),
        inputDecorationTheme: buildInputTheme(const Color(0xFF1E1E1E), Colors.grey.shade700),
        cardTheme: CardThemeData(
          elevation: 0,
          color: const Color(0xFF1E1E1E),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: kPrimaryGreen,
            foregroundColor: Colors.white,
          ),
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: Color(0xFF1E1E1E),
          selectedItemColor: kPrimaryGreen,
          unselectedItemColor: Colors.white54,
        ),
      ),
      home: MainNavigationScreen(
  onDarkModeChanged: toggleDarkMode,
),
    );
  }
}

class MainNavigationScreen extends StatefulWidget {
  final ValueChanged<bool> onDarkModeChanged;

  const MainNavigationScreen({
    super.key,
    required this.onDarkModeChanged,
  });

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final screens = [
      const PropertyFormScreen(),
      SettingsScreen(
        onDarkModeChanged: widget.onDarkModeChanged,
      ),
    ];

    return Scaffold(
      body: screens[currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) => setState(() => currentIndex = index),
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home_rounded),
            label: "Hesaplama",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings_outlined),
            activeIcon: Icon(Icons.settings_rounded),
            label: "Ayarlar",
          ),
        ],
      ),
    );
  }
}

class SettingsScreen extends StatelessWidget {
  final ValueChanged<bool> onDarkModeChanged;

  const SettingsScreen({
    super.key,
    required this.onDarkModeChanged,
  });

  @override
  Widget build(BuildContext context) {
    // Tema durumunu doğrudan anlık tema context'inden çekiyoruz
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Ayarlar", style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: SwitchListTile(
              secondary: Icon(
                isDarkMode ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
                color: kPrimaryGreen,
              ),
              title: const Text("Gece Modu"),
              subtitle: const Text("Koyu tema arayüzünü etkinleştir"),
              value: isDarkMode,
              onChanged: onDarkModeChanged,
              activeColor: kPrimaryGreen,
            ),
          ),
        ],
      ),
    );
  }
}

class PropertyFormScreen extends StatefulWidget {
  const PropertyFormScreen({super.key});

  @override
  State<PropertyFormScreen> createState() => _PropertyFormScreenState();
}

class _PropertyFormScreenState extends State<PropertyFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final String apiBaseUrl = "http://127.0.0.1:8000";

  String selectedProvince = "İstanbul";
  String? selectedDistrict = "Kadıköy";

  final TextEditingController m2Controller = TextEditingController(text: "120");
  final TextEditingController roomsController = TextEditingController(text: "3");
  final TextEditingController bathroomsController = TextEditingController(text: "2");
  final TextEditingController ageController = TextEditingController(text: "8");
  final TextEditingController floorController = TextEditingController(text: "4");
  final TextEditingController totalFloorsController = TextEditingController(text: "8");

  bool hasBalcony = true;
  bool hasParking = true;
  bool hasElevator = true;
  bool inSite = true;

  bool isLoading = false;
  String? errorMessage;
  Map<String, dynamic>? result;

  Future<void> calculatePrice() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      isLoading = true;
      errorMessage = null;
      result = null;
    });

    final body = {
      "province": selectedProvince,
      if (selectedDistrict != null) "district": selectedDistrict,
      "net_m2": int.parse(m2Controller.text),
      "rooms": int.parse(roomsController.text),
      "bathrooms": int.parse(bathroomsController.text),
      "building_age": int.parse(ageController.text),
      "floor": int.parse(floorController.text),
      "total_floors": int.parse(totalFloorsController.text),
      "has_balcony": hasBalcony ? 1 : 0,
      "has_parking": hasParking ? 1 : 0,
      "has_elevator": hasElevator ? 1 : 0,
      "in_site": inSite ? 1 : 0,
    };

    try {
      final response = await http.post(
        Uri.parse("$apiBaseUrl/predict"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(body),
      );

      if (response.statusCode == 200) {
        setState(() {
          result = jsonDecode(response.body);
          isLoading = false;
        });
      } else {
        setState(() {
          errorMessage = "Sunucu hatası: ${response.statusCode}";
          isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        errorMessage = "Bağlantı hatası: $e";
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Nestork", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _sectionCard(
                context: context,
                title: "Konum",
                icon: Icons.location_on_rounded,
                children: [
                  DropdownButtonFormField<String>(
                    value: selectedProvince,
                    decoration: const InputDecoration(
                      labelText: "İl",
                      prefixIcon: Icon(Icons.map_outlined),
                    ),
                    items: allProvinces
                        .map((p) => DropdownMenuItem(value: p, child: Text(p)))
                        .toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedProvince = value!;
                        if (metropolitanProvinces.contains(selectedProvince)) {
                          selectedDistrict = districtsByProvince[selectedProvince]!.first;
                        } else {
                          selectedDistrict = null;
                        }
                      });
                    },
                  ),
                  if (metropolitanProvinces.contains(selectedProvince)) ...[
                    const SizedBox(height: 18),
                    DropdownButtonFormField<String>(
                      value: selectedDistrict,
                      decoration: const InputDecoration(
                        labelText: "İlçe",
                        prefixIcon: Icon(Icons.pin_drop_outlined),
                      ),
                      items: districtsByProvince[selectedProvince]!
                          .map((d) => DropdownMenuItem(value: d, child: Text(d)))
                          .toList(),
                      onChanged: (value) => setState(() => selectedDistrict = value!),
                    ),
                  ],
                ],
              ),

              const SizedBox(height: 16),

              _sectionCard(
                context: context,
                title: "Taşınmaz Özellikleri",
                icon: Icons.home_work_outlined,
                children: [
                  _iconField(m2Controller, "Net m²", Icons.square_foot),
                  const SizedBox(height: 18),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: _iconField(roomsController, "Oda Sayısı", Icons.bed_outlined)),
                      const SizedBox(width: 12),
                      Expanded(child: _iconField(bathroomsController, "Banyo", Icons.bathtub_outlined)),
                    ],
                  ),
                  const SizedBox(height: 18),
                  _iconField(ageController, "Bina Yaşı", Icons.calendar_today_outlined),
                  const SizedBox(height: 18),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: _iconField(floorController, "Bulunduğu Kat", Icons.stairs_outlined)),
                      const SizedBox(width: 12),
                      Expanded(child: _iconField(totalFloorsController, "Toplam Kat", Icons.apartment_outlined)),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 16),

              _sectionCard(
                context: context,
                title: "Ek Özellikler",
                icon: Icons.star_outline_rounded,
                children: [
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      _amenityChip(context, "Balkon", Icons.balcony_outlined, hasBalcony,
                          (v) => setState(() => hasBalcony = v)),
                      _amenityChip(context, "Otopark", Icons.local_parking_outlined, hasParking,
                          (v) => setState(() => hasParking = v)),
                      _amenityChip(context, "Asansör", Icons.elevator_outlined, hasElevator,
                          (v) => setState(() => hasElevator = v)),
                      _amenityChip(context, "Site İçinde", Icons.holiday_village_outlined, inSite,
                          (v) => setState(() => inSite = v)),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 24),

              SizedBox(
                height: 54,
                child: ElevatedButton.icon(
                  onPressed: isLoading ? null : calculatePrice,
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    elevation: 0,
                  ),
                  icon: isLoading
                      ? const SizedBox(
                          height: 18,
                          width: 18,
                          child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                        )
                      : const Icon(Icons.calculate_outlined),
                  label: Text(
                    isLoading ? "Hesaplanıyor..." : "Değeri Hesapla",
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              if (errorMessage != null)
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: kSecondaryMagenta.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: kSecondaryMagenta.withValues(alpha: 0.3)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.error_outline, color: kSecondaryMagenta),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(errorMessage!, style: const TextStyle(color: kSecondaryMagenta)),
                      ),
                    ],
                  ),
                ),

              AnimatedSwitcher(
                duration: const Duration(milliseconds: 350),
                child: result != null
                    ? _buildResultCard(result!, key: const ValueKey("result"))
                    : const SizedBox.shrink(key: ValueKey("empty")),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionCard({
    required BuildContext context,
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(icon, size: 20, color: kPrimaryGreen),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 18),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _iconField(TextEditingController controller, String label, IconData icon) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        errorMaxLines: 1,
      ),
      validator: (value) {
        if (value == null || value.isEmpty) return "Zorunlu";
        if (int.tryParse(value) == null) return "Geçerli sayı girin";
        return null;
      },
    );
  }

  Widget _amenityChip(BuildContext context, String label, IconData icon, bool selected,
      ValueChanged<bool> onChanged) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return FilterChip(
      selected: selected,
      onSelected: onChanged,
      avatar: Icon(
        icon,
        size: 18,
        color: selected ? Colors.white : (isDark ? Colors.white70 : Colors.black54),
      ),
      label: Text(label),
      labelStyle: TextStyle(
        color: selected ? Colors.white : (isDark ? Colors.white70 : Colors.black87),
      ),
      selectedColor: kPrimaryGreen,
      backgroundColor: isDark ? const Color(0xFF1E1E1E) : Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(
          color: selected ? Colors.transparent : (isDark ? Colors.grey.shade700 : Colors.grey.shade300),
        ),
      ),
      showCheckmark: false,
    );
  }

  Widget _buildResultCard(Map<String, dynamic> data, {Key? key}) {
    final double price = (data["predicted_price"] as num).toDouble();
    final List explanation = data["explanation"] ?? [];

    final double maxAbsImpact = explanation.isEmpty
        ? 1
        : explanation
            .map((e) => (e["impact"] as num).abs().toDouble())
            .reduce((a, b) => a > b ? a : b);

    return Container(
      key: key,
      margin: const EdgeInsets.only(top: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [kPrimaryGreen, kSecondaryMagenta],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "TAHMİNİ PİYASA DEĞERİ",
                  style: TextStyle(color: Colors.white70, fontSize: 12, letterSpacing: 1),
                ),
                const SizedBox(height: 6),
                Text(
                  "${_formatNumber(price)} TL",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    "Değeri Etkileyen Faktörler",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 14),
                  ...explanation.map((item) {
                    final feature = item["feature"];
                    final impact = (item["impact"] as num).toDouble();
                    final isPositive = impact > 0;
                    final ratio = (impact.abs() / maxAbsImpact).clamp(0.05, 1.0);

                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    isPositive
                                        ? Icons.arrow_upward_rounded
                                        : Icons.arrow_downward_rounded,
                                    size: 16,
                                    color: isPositive ? kPrimaryGreen : kSecondaryMagenta,
                                  ),
                                  const SizedBox(width: 6),
                                  Text(_translateFeature(feature)),
                                ],
                              ),
                              Text(
                                "${isPositive ? '+' : ''}${_formatNumber(impact)} TL",
                                style: TextStyle(
                                  color: isPositive ? kPrimaryGreen : kSecondaryMagenta,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(6),
                            child: LinearProgressIndicator(
                              value: ratio,
                              minHeight: 6,
                              backgroundColor: Colors.grey.shade200,
                              color: isPositive ? kPrimaryGreen : kSecondaryMagenta,
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatNumber(double value) {
    final str = value.toStringAsFixed(0);
    final buffer = StringBuffer();
    for (int i = 0; i < str.length; i++) {
      if (i > 0 && (str.length - i) % 3 == 0) buffer.write('.');
      buffer.write(str[i]);
    }
    return buffer.toString();
  }

  String _translateFeature(String feature) {
    const labels = {
      "location_base_price_per_m2": "Konum",
      "net_m2": "Net m²",
      "rooms": "Oda Sayısı",
      "bathrooms": "Banyo Sayısı",
      "building_age": "Bina Yaşı",
      "floor": "Kat",
      "total_floors": "Toplam Kat",
      "has_balcony": "Balkon",
      "has_parking": "Otopark",
      "has_elevator": "Asansör",
      "in_site": "Site İçinde",
      "floor_ratio": "Kat Oranı",
      "is_ground_floor": "Zemin Kat",
      "is_top_floor": "En Üst Kat",
    };
    return labels[feature] ?? feature;
  }
}