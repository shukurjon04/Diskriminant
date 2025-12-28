import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const QuadraticSolverApp());
}

class QuadraticSolverApp extends StatelessWidget {
  const QuadraticSolverApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kvadrat Tenglama Yechuvchi',
      theme: ThemeData(
        primarySwatch: Colors.purple,
        useMaterial3: true,
      ),
      home: const SolverPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class SolverPage extends StatefulWidget {
  const SolverPage({Key? key}) : super(key: key);

  @override
  State<SolverPage> createState() => _SolverPageState();
}

class _SolverPageState extends State<SolverPage> with SingleTickerProviderStateMixin {
  final TextEditingController aController = TextEditingController();
  final TextEditingController bController = TextEditingController();
  final TextEditingController cController = TextEditingController();

  double? discriminant;
  double? x1;
  double? x2;
  String resultMessage = '';
  bool showResult = false;

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );
  }

  @override
  void dispose() {
    aController.dispose();
    bController.dispose();
    cController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void solveEquation() {
    double? a = double.tryParse(aController.text);
    double? b = double.tryParse(bController.text);
    double? c = double.tryParse(cController.text);

    if (a == null || b == null || c == null) {
      setState(() {
        resultMessage = 'Iltimos, barcha koeffitsientlarni kiriting!';
        showResult = false;
      });
      return;
    }

    if (a == 0) {
      setState(() {
        resultMessage = 'a ≠ 0 bo\'lishi kerak (kvadrat tenglama uchun)';
        showResult = false;
      });
      return;
    }

    setState(() {
      discriminant = b * b - 4 * a * c;
      showResult = true;

      if (discriminant! > 0) {
        x1 = (-b + sqrt(discriminant!)) / (2 * a);
        x2 = (-b - sqrt(discriminant!)) / (2 * a);
        resultMessage = 'Tenglama ikkita haqiqiy ildizga ega';
      } else if (discriminant! == 0) {
        x1 = -b / (2 * a);
        x2 = null;
        resultMessage = 'Tenglama bitta (qo\'shaloq) ildizga ega';
      } else {
        double realPart = -b / (2 * a);
        double imaginaryPart = sqrt(-discriminant!) / (2 * a);
        x1 = realPart;
        x2 = imaginaryPart;
        resultMessage = 'Tenglama kompleks ildizlarga ega';
      }
    });

    _animationController.reset();
    _animationController.forward();
  }

  void clearAll() {
    setState(() {
      aController.clear();
      bController.clear();
      cController.clear();
      discriminant = null;
      x1 = null;
      x2 = null;
      resultMessage = '';
      showResult = false;
    });
  }

  Widget buildInputField(String label, String hint, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.purple,
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
          decoration: InputDecoration(
            hintText: hint,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Colors.purple, width: 2),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.purple.shade200, width: 2),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Colors.purple, width: 2),
            ),
            filled: true,
            fillColor: Colors.purple.shade50,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          ),
        ),
      ],
    );
  }

  Widget buildStepCard(String stepNumber, String title, String content, {Widget? child}) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: Colors.purple,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Center(
                    child: Text(
                      stepNumber,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.purple,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              content,
              style: TextStyle(
                fontSize: 15,
                color: Colors.grey.shade700,
                height: 1.5,
              ),
            ),
            if (child != null) ...[
              const SizedBox(height: 12),
              child,
            ],
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    double? a = double.tryParse(aController.text);
    double? b = double.tryParse(bController.text);
    double? c = double.tryParse(cController.text);

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Colors.purple.shade50, Colors.pink.shade50],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                // Sarlavha
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.purple, Colors.purple.shade700],
                    ),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.purple.withOpacity(0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: const Column(
                    children: [
                      Icon(Icons.calculate, color: Colors.white, size: 48),
                      SizedBox(height: 12),
                      Text(
                        'Kvadrat Tenglama Yechuvchi',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: 8),
                      Text(
                        'ax² + bx + c = 0',
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.white,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Kiritish kartasi
                Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          '📝 Koeffitsientlarni kiriting',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 20),
                        buildInputField('Koeffitsient a:', 'Masalan: 1', aController),
                        const SizedBox(height: 16),
                        buildInputField('Koeffitsient b:', 'Masalan: -5', bController),
                        const SizedBox(height: 16),
                        buildInputField('Koeffitsient c:', 'Masalan: 6', cController),
                        const SizedBox(height: 20),

                        if (a != null && b != null && c != null && a != 0)
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.purple.shade50,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: Colors.purple.shade200),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text(
                                  'Tenglama: ',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                Text(
                                  '${a}x² ${b >= 0 ? '+' : ''}${b}x ${c >= 0 ? '+' : ''}$c = 0',
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.purple,
                                  ),
                                ),
                              ],
                            ),
                          ),

                        const SizedBox(height: 20),

                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton.icon(
                                onPressed: solveEquation,
                                icon: const Icon(Icons.play_arrow, size: 24),
                                label: const Text(
                                  'Yechish',
                                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.purple,
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(vertical: 16),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  elevation: 4,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            ElevatedButton.icon(
                              onPressed: clearAll,
                              icon: const Icon(Icons.refresh, size: 24),
                              label: const Text(
                                'Tozalash',
                                style: TextStyle(fontSize: 16),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.grey.shade300,
                                foregroundColor: Colors.grey.shade800,
                                padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // Natijalar
                if (showResult)
                  FadeTransition(
                    opacity: _fadeAnimation,
                    child: Column(
                      children: [
                        // Qadamlar
                        const Text(
                          '📚 Yechim Qadamlari',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),

                        buildStepCard(
                          '1',
                          'Diskriminantni hisoblash',
                          'D = b² - 4ac',
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.blue.shade50,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'D = (${b})² - 4(${a})(${c})',
                                  style: const TextStyle(fontSize: 16),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'D = ${b! * b} - ${4 * a! * c!}',
                                  style: const TextStyle(fontSize: 16),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'D = ${discriminant!.toStringAsFixed(2)}',
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.blue,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 12),

                        buildStepCard(
                          '2',
                          'Diskriminantni tahlil qilish',
                          discriminant! > 0
                              ? 'D > 0 bo\'lgani uchun tenglama ikkita turli haqiqiy ildizga ega'
                              : discriminant == 0
                              ? 'D = 0 bo\'lgani uchun tenglama bitta (qo\'shaloq) ildizga ega'
                              : 'D < 0 bo\'lgani uchun tenglama kompleks ildizlarga ega',
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: discriminant! > 0
                                  ? Colors.green.shade50
                                  : discriminant == 0
                                  ? Colors.orange.shade50
                                  : Colors.red.shade50,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  discriminant! > 0
                                      ? Icons.check_circle
                                      : discriminant == 0
                                      ? Icons.error
                                      : Icons.cancel,
                                  color: discriminant! > 0
                                      ? Colors.green
                                      : discriminant == 0
                                      ? Colors.orange
                                      : Colors.red,
                                  size: 32,
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Text(
                                    resultMessage,
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: discriminant! > 0
                                          ? Colors.green.shade900
                                          : discriminant == 0
                                          ? Colors.orange.shade900
                                          : Colors.red.shade900,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 12),

                        buildStepCard(
                          '3',
                          'Ildizlarni topish',
                          discriminant! >= 0
                              ? 'x = (-b ± √D) / (2a) formulasidan foydalanamiz'
                              : 'x = (-b ± i√|D|) / (2a) formulasidan foydalanamiz',
                          child: Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [Colors.purple.shade50, Colors.pink.shade50],
                              ),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: Colors.purple.shade200, width: 2),
                            ),
                            child: Column(
                              children: [
                                if (discriminant! > 0) ...[
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      const Text(
                                        'x₁ =',
                                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                                      ),
                                      Text(
                                        x1!.toStringAsFixed(4),
                                        style: const TextStyle(
                                          fontSize: 22,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.purple,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const Divider(height: 24, thickness: 1),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      const Text(
                                        'x₂ =',
                                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                                      ),
                                      Text(
                                        x2!.toStringAsFixed(4),
                                        style: const TextStyle(
                                          fontSize: 22,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.purple,
                                        ),
                                      ),
                                    ],
                                  ),
                                ] else if (discriminant == 0) ...[
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      const Text(
                                        'x =',
                                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                                      ),
                                      Text(
                                        x1!.toStringAsFixed(4),
                                        style: const TextStyle(
                                          fontSize: 22,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.purple,
                                        ),
                                      ),
                                    ],
                                  ),
                                ] else ...[
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      const Text(
                                        'x₁ =',
                                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                                      ),
                                      Text(
                                        '${x1!.toStringAsFixed(4)} + ${x2!.toStringAsFixed(4)}i',
                                        style: const TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.purple,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const Divider(height: 24, thickness: 1),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      const Text(
                                        'x₂ =',
                                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                                      ),
                                      Text(
                                        '${x1!.toStringAsFixed(4)} - ${x2!.toStringAsFixed(4)}i',
                                        style: const TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.purple,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 24),

                        // Qo'shimcha ma'lumot
                        Card(
                          elevation: 3,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          color: Colors.blue.shade50,
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Icon(Icons.info_outline, color: Colors.blue.shade700, size: 28),
                                    const SizedBox(width: 8),
                                    const Text(
                                      'Eslatma',
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                const Text(
                                  '• D > 0: Ikkita turli haqiqiy ildiz\n'
                                      '• D = 0: Bitta (qo\'shaloq) ildiz\n'
                                      '• D < 0: Ikkita kompleks ildiz',
                                  style: TextStyle(fontSize: 15, height: 1.6),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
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