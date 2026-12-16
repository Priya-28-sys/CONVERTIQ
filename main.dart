import 'package:flutter/material.dart';

void main() {
  // LENGTH TESTS
  assert(
    (convertUsingFactors(1, 'Kilometres (km)', 'Metres (m)', lengthUnits) -
                1000)
            .abs() <
        0.0001,
  );

  assert(
    (convertUsingFactors(1, 'Miles (mi)', 'Metres (m)', lengthUnits) - 1609.344)
            .abs() <
        0.0001,
  );

  // WEIGHT TESTS
  assert(
    (convertUsingFactors(1, 'Kilograms (kg)', 'Grams (g)', weightUnits) - 1000)
            .abs() <
        0.0001,
  );

  assert(
    (convertUsingFactors(1, 'Pounds (lb)', 'Kilograms (kg)', weightUnits) -
                0.45359237)
            .abs() <
        0.0001,
  );

  // TEMPERATURE TESTS
  assert(
    (convertTemperature(100, 'Celsius (°C)', 'Fahrenheit (°F)') - 212).abs() <
        0.0001,
  );

  assert(
    convertTemperature(32, 'Fahrenheit (°F)', 'Celsius (°C)').abs() < 0.0001,
  );

  print('All conversion tests passed!');

  runApp(const ConvertIQApp());
}

// ---------------- CONVERSION DATA ----------------

const Map<String, double> lengthUnits = {
  'Metres (m)': 1.0,
  'Kilometres (km)': 1000.0,
  'Centimetres (cm)': 0.01,
  'Millimetres (mm)': 0.001,
  'Miles (mi)': 1609.344,
  'Feet (ft)': 0.3048,
  'Inches (in)': 0.0254,
  'Yards (yd)': 0.9144,
};

const Map<String, double> weightUnits = {
  'Kilograms (kg)': 1.0,
  'Grams (g)': 0.001,
  'Milligrams (mg)': 0.000001,
  'Pounds (lb)': 0.45359237,
  'Ounces (oz)': 0.028349523125,
  'Tonnes (t)': 1000.0,
};

const Map<String, double> speedUnits = {
  'Metres/second (m/s)': 1.0,
  'Kilometres/hour (km/h)': 1 / 3.6,
  'Miles/hour (mph)': 0.44704,
  'Knots (kn)': 0.514444,
};

const Map<String, double> volumeUnits = {
  'Litres (L)': 1.0,
  'Millilitres (mL)': 0.001,
  'Cubic metres (m³)': 1000.0,
  'US gallons (gal)': 3.785411784,
  'US cups (cup)': 0.2365882365,
};

const Map<String, double> areaUnits = {
  'Square metres (m²)': 1.0,
  'Square kilometres (km²)': 1000000.0,
  'Square centimetres (cm²)': 0.0001,
  'Hectares (ha)': 10000.0,
  'Acres (ac)': 4046.8564224,
};

const Map<String, double> timeUnits = {
  'Seconds (s)': 1.0,
  'Minutes (min)': 60.0,
  'Hours (h)': 3600.0,
  'Days (d)': 86400.0,
  'Weeks (wk)': 604800.0,
};

double convertUsingFactors(
  double value,
  String from,
  String to,
  Map<String, double> units,
) {
  final baseValue = value * units[from]!;
  return baseValue / units[to]!;
}

double convertTemperature(double value, String from, String to) {
  double kelvin;

  if (from == 'Celsius (°C)') {
    kelvin = value + 273.15;
  } else if (from == 'Fahrenheit (°F)') {
    kelvin = (value - 32) * 5 / 9 + 273.15;
  } else {
    kelvin = value;
  }

  if (to == 'Celsius (°C)') return kelvin - 273.15;

  if (to == 'Fahrenheit (°F)') {
    return (kelvin - 273.15) * 9 / 5 + 32;
  }

  return kelvin;
}

// ---------------- APP ----------------

class ConvertIQApp extends StatelessWidget {
  const ConvertIQApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CONVERTIQ',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0B1120),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF38BDF8),
          surface: Color(0xFF172337),
        ),
      ),
      home: const HomePage(),
    );
  }
}

// ---------------- HOME PAGE ----------------

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      {
        'title': 'Length',
        'subtitle': 'Distance & measurement',
        'icon': Icons.straighten_rounded,
        'emoji': '📏',
        'examples': 'km  •  m  •  miles',
        'color': const Color(0xFF38BDF8),
        'category': 'Length',
      },
      {
        'title': 'Weight',
        'subtitle': 'Mass & weight',
        'icon': Icons.monitor_weight_outlined,
        'emoji': '⚖️',
        'examples': 'kg  •  g  •  lb',
        'color': const Color(0xFFA78BFA),
        'category': 'Weight',
      },
      {
        'title': 'Temperature',
        'subtitle': 'Heat & temperature',
        'icon': Icons.thermostat_rounded,
        'emoji': '🌡️',
        'examples': '°C  •  °F  •  K',
        'color': const Color(0xFF34D399),
        'category': 'Temperature',
      },
      {
        'title': 'Speed',
        'subtitle': 'Velocity & speed',
        'icon': Icons.speed_rounded,
        'emoji': '🚀',
        'examples': 'km/h  •  mph  •  m/s',
        'color': const Color(0xFFFB7185),
        'category': 'Speed',
      },
      {
        'title': 'Volume',
        'subtitle': 'Capacity & liquids',
        'icon': Icons.water_drop_rounded,
        'emoji': '🧪',
        'examples': 'L  •  mL  •  gallons',
        'color': const Color(0xFFFBBF24),
        'category': 'Volume',
      },
      {
        'title': 'Area',
        'subtitle': 'Surface & land',
        'icon': Icons.square_foot_rounded,
        'emoji': '📐',
        'examples': 'm²  •  km²  •  acres',
        'color': const Color(0xFF2DD4BF),
        'category': 'Area',
      },
      {
        'title': 'Time',
        'subtitle': 'Duration & time',
        'icon': Icons.access_time_rounded,
        'emoji': '⏳',
        'examples': 'sec  •  min  •  hours',
        'color': const Color(0xFFC4B5FD),
        'category': 'Time',
      },
    ];

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(22, 22, 22, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // BRAND
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(11),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF38BDF8), Color(0xFF6366F1)],
                      ),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(
                      Icons.swap_horiz_rounded,
                      color: Colors.white,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'CONVERTIQ',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 2,
                        ),
                      ),
                      Text(
                        'SMART UNIT CONVERTER',
                        style: TextStyle(
                          color: Color(0xFF64748B),
                          fontSize: 9,
                          letterSpacing: 1.5,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  const Text('✨', style: TextStyle(fontSize: 25)),
                ],
              ),

              const SizedBox(height: 34),

              // INTRODUCTION
              const Text(
                'Make every',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Text(
                'conversion count. 🚀',
                style: TextStyle(
                  color: Color(0xFF38BDF8),
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Convert measurements instantly with '
                'precision and simplicity.',
                style: TextStyle(
                  color: Color(0xFF94A3B8),
                  fontSize: 14,
                  height: 1.6,
                ),
              ),

              const SizedBox(height: 26),

              // HIGHLIGHT BANNER
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF164E72),
                      Color(0xFF172D50),
                      Color(0xFF27245A),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Row(
                  children: [
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '✨ ALL IN ONE PLACE',
                            style: TextStyle(
                              color: Color(0xFF7DD3FC),
                              fontSize: 10,
                              letterSpacing: 1.5,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            '7 conversion\ncategories',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 23,
                              fontWeight: FontWeight.bold,
                              height: 1.3,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Fast. Simple. Accurate. 💙',
                            style: TextStyle(
                              color: Color(0xFFCBD5E1),
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Text('🧮', style: TextStyle(fontSize: 55)),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // CATEGORY HEADING
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Explore categories ',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '7 AVAILABLE',
                    style: TextStyle(
                      color: Color(0xFF64748B),
                      fontSize: 10,
                      letterSpacing: 1,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 17),

              // CATEGORY GRID
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: categories.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 14,
                  childAspectRatio: 1.8,
                ),
                itemBuilder: (context, index) {
                  final item = categories[index];
                  final color = item['color'] as Color;

                  return InkWell(
                    borderRadius: BorderRadius.circular(20),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ConverterPage(
                            category: item['category'] as String,
                          ),
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: const Color(0xFF172337),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: color.withAlpha(65)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(9),
                                decoration: BoxDecoration(
                                  color: color.withAlpha(28),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  item['emoji'] as String,
                                  style: const TextStyle(fontSize: 23),
                                ),
                              ),
                              Icon(
                                Icons.arrow_outward_rounded,
                                color: color,
                                size: 18,
                              ),
                            ],
                          ),

                          const SizedBox(height: 14),

                          Text(
                            item['title'] as String,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),

                          const SizedBox(height: 4),

                          Text(
                            item['subtitle'] as String,
                            style: const TextStyle(
                              color: Color(0xFF94A3B8),
                              fontSize: 10,
                            ),
                          ),

                          const SizedBox(height: 7),

                          Text(
                            item['examples'] as String,
                            style: TextStyle(
                              color: color,
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),

              const SizedBox(height: 28),

              // FOOTER
              const Center(
                child: Text(
                  '⚡ POWERED BY PRECISION ⚡',
                  style: TextStyle(
                    color: Color(0xFF64748B),
                    fontSize: 10,
                    letterSpacing: 2,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------- CONVERTER PAGE ----------------

class ConverterPage extends StatefulWidget {
  final String category;

  const ConverterPage({super.key, required this.category});

  @override
  State<ConverterPage> createState() => _ConverterPageState();
}

class _ConverterPageState extends State<ConverterPage> {
  final TextEditingController inputController = TextEditingController();

  List<String> units = [];
  String? fromUnit;
  String? toUnit;
  String? errorMessage;

  @override
  void initState() {
    super.initState();

    if (widget.category == 'Length') {
      units = lengthUnits.keys.toList();
    } else if (widget.category == 'Weight') {
      units = weightUnits.keys.toList();
    } else if (widget.category == 'Temperature') {
      units = ['Celsius (°C)', 'Fahrenheit (°F)', 'Kelvin (K)'];
    } else if (widget.category == 'Speed') {
      units = speedUnits.keys.toList();
    } else if (widget.category == 'Volume') {
      units = volumeUnits.keys.toList();
    } else if (widget.category == 'Area') {
      units = areaUnits.keys.toList();
    } else {
      units = timeUnits.keys.toList();
    }

    fromUnit = units[0];
    toUnit = units[1];
  }

  @override
  void dispose() {
    inputController.dispose();
    super.dispose();
  }

  double? get convertedValue {
    final value = double.tryParse(inputController.text);

    if (value == null) return null;

    if (widget.category == 'Temperature') {
      return convertTemperature(value, fromUnit!, toUnit!);
    }

    Map<String, double> selectedMap;

    switch (widget.category) {
      case 'Length':
        selectedMap = lengthUnits;
        break;
      case 'Weight':
        selectedMap = weightUnits;
        break;
      case 'Speed':
        selectedMap = speedUnits;
        break;
      case 'Volume':
        selectedMap = volumeUnits;
        break;
      case 'Area':
        selectedMap = areaUnits;
        break;
      default:
        selectedMap = timeUnits;
    }

    return convertUsingFactors(value, fromUnit!, toUnit!, selectedMap);
  }

  String get formattedResult {
    final result = convertedValue;

    if (result == null || !result.isFinite) return '0';

    if (result.abs() < 0.0001 && result != 0) {
      return result.toStringAsPrecision(6);
    }

    return double.parse(result.toStringAsFixed(4)).toString();
  }

  void swapUnits() {
    setState(() {
      final temp = fromUnit;
      fromUnit = toUnit;
      toUnit = temp;
    });
  }

  void clearInput() {
    setState(() {
      inputController.clear();
      errorMessage = null;
    });
  }

  Widget buildDropdown(String label, String? value, bool isFrom) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFF94A3B8),
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 9),
          DropdownButtonFormField<String>(
            value: value,
            isExpanded: true,
            dropdownColor: const Color(0xFF172337),
            style: const TextStyle(color: Colors.white, fontSize: 12),
            decoration: InputDecoration(
              filled: true,
              fillColor: const Color(0xFF172337),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 14,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(13),
                borderSide: BorderSide.none,
              ),
            ),
            items: units.map((unit) {
              return DropdownMenuItem(
                value: unit,
                child: Text(unit, overflow: TextOverflow.ellipsis),
              );
            }).toList(),
            onChanged: (newValue) {
              setState(() {
                if (isFrom) {
                  fromUnit = newValue;
                } else {
                  toUnit = newValue;
                }
              });
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final result = convertedValue;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B1120),
        elevation: 0,
        title: Text(
          '${widget.category} Converter',
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Text(
                  widget.category == 'Length'
                      ? '📏'
                      : widget.category == 'Weight'
                      ? '⚖️'
                      : widget.category == 'Temperature'
                      ? '🌡️'
                      : widget.category == 'Speed'
                      ? '🚀'
                      : widget.category == 'Volume'
                      ? '🧪'
                      : widget.category == 'Area'
                      ? '📐'
                      : '⏳',
                  style: const TextStyle(fontSize: 55),
                ),
              ),

              const SizedBox(height: 15),

              Center(
                child: Text(
                  'Convert ${widget.category}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 8),

              const Center(
                child: Text(
                  'Enter a value and choose your units ✨',
                  style: TextStyle(color: Color(0xFF94A3B8), fontSize: 13),
                ),
              ),

              const SizedBox(height: 30),

              // INPUT
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: const Color(0xFF172337),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'ENTER VALUE',
                      style: TextStyle(
                        color: Color(0xFF94A3B8),
                        fontSize: 11,
                        letterSpacing: 1.5,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: inputController,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                        signed: true,
                      ),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Enter a number...',
                        hintStyle: const TextStyle(
                          color: Color(0xFF64748B),
                          fontSize: 16,
                        ),
                        border: InputBorder.none,
                        suffixIcon: const Icon(
                          Icons.edit_rounded,
                          color: Color(0xFF38BDF8),
                        ),
                      ),
                      onChanged: (_) {
                        setState(() {
                          errorMessage = null;
                        });
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // UNIT SELECTION
              const Text(
                'CONVERT UNITS',
                style: TextStyle(
                  color: Color(0xFF94A3B8),
                  fontSize: 11,
                  letterSpacing: 1.5,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              Row(
                children: [
                  buildDropdown('FROM', fromUnit, true),
                  const SizedBox(width: 10),
                  Container(
                    margin: const EdgeInsets.only(top: 22),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1E3A5F),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: IconButton(
                      onPressed: swapUnits,
                      icon: const Icon(
                        Icons.swap_horiz_rounded,
                        color: Color(0xFF38BDF8),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  buildDropdown('TO', toUnit, false),
                ],
              ),

              const SizedBox(height: 28),

              // RESULT
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF164E72), Color(0xFF27245A)],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(
                          Icons.check_circle_rounded,
                          color: Color(0xFF7DD3FC),
                          size: 19,
                        ),
                        SizedBox(width: 8),
                        Text(
                          'CONVERSION RESULT',
                          style: TextStyle(
                            color: Color(0xFFBAE6FD),
                            fontSize: 11,
                            letterSpacing: 1.3,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    Text(
                      result == null
                          ? 'Your result will appear here'
                          : formattedResult,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: result == null ? 17 : 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      result == null
                          ? 'Enter a valid number to convert ✨'
                          : toUnit!,
                      style: const TextStyle(
                        color: Color(0xFFCBD5E1),
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // INVALID INPUT MESSAGE
              if (inputController.text.isNotEmpty && result == null)
                const Padding(
                  padding: EdgeInsets.only(bottom: 15),
                  child: Text(
                    '⚠️ Please enter a valid number.',
                    style: TextStyle(color: Color(0xFFFB7185), fontSize: 13),
                  ),
                ),

              // CLEAR BUTTON
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: clearInput,
                  icon: const Icon(Icons.refresh_rounded),
                  label: const Text('Clear & Start Again'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF38BDF8),
                    side: const BorderSide(color: Color(0xFF38BDF8)),
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(13),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              const Center(
                child: Text(
                  '💙 CONVERTIQ  •  POWERED BY PRECISION',
                  style: TextStyle(
                    color: Color(0xFF64748B),
                    fontSize: 9,
                    letterSpacing: 1,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
