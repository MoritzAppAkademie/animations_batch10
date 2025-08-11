import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(home: MainApp()));
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Animationen")),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: const [
          PositionCard(),
          SizeCard(),
          GradientCard(),
          GradientController(),
        ],
      ),
    );
  }
}

//Position wechseln
class PositionCard extends StatefulWidget {
  const PositionCard({super.key});

  @override
  State<PositionCard> createState() => _PositionCardState();
}

class _PositionCardState extends State<PositionCard> {
  bool pos = false; //Zustand ob links oder rechts

  @override
  Widget build(BuildContext context) {
    const d = Duration(milliseconds: 1800);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text("1 Card - Position wechseln"),
            SizedBox(height: 8),
            Container(
              height: 80,
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(12),
              ),
              child: AnimatedContainer(
                duration: d,
                curve: Curves.easeOutQuart,
                alignment: pos ? Alignment.centerRight : Alignment.centerLeft,
                padding: const EdgeInsets.all(8),

                child: Container(width: 40, height: 40, color: Colors.blue),
              ),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () => setState(() => pos = !pos),
              child: Text("Toggle"),
            ),
          ],
        ),
      ),
    );
  }
}

//Größe verändern
class SizeCard extends StatefulWidget {
  const SizeCard({super.key});

  @override
  State<SizeCard> createState() => _SizeCardState();
}

class _SizeCardState extends State<SizeCard> {
  bool size = false;

  @override
  Widget build(BuildContext context) {
    const d = Duration(milliseconds: 400);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text("Größe ändern"),
            SizedBox(height: 8),
            AnimatedContainer(
              duration: d,
              curve: Curves.ease,
              width: size ? 200 : 100,
              height: size ? 120 : 60,
              decoration: BoxDecoration(
                color: Colors.orange,
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () => setState(() => size = !size),
              child: Text("Toggle"),
            ),
          ],
        ),
      ),
    );
  }
}

//GradientCard
class GradientCard extends StatefulWidget {
  const GradientCard({super.key});

  @override
  State<GradientCard> createState() => _GradientCardState();
}

class _GradientCardState extends State<GradientCard> {
  bool grad = false;
  @override
  Widget build(BuildContext context) {
    const d = Duration(milliseconds: 2400);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text("Gradient"),
            SizedBox(height: 8),
            AnimatedContainer(
              duration: d,
              curve: Curves.bounceIn,
              height: 100,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: grad
                      ? const [Colors.purple, Colors.pink]
                      : const [Colors.blue, Colors.cyan],
                ),
              ),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () => setState(() => grad = !grad),
              child: Text("Toggle"),
            ),
          ],
        ),
      ),
    );
  }
}

//Controller
class GradientController extends StatefulWidget {
  const GradientController({super.key});

  @override
  State<GradientController> createState() => _GradientControllerState();
}

class _GradientControllerState extends State<GradientController>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<Color?> _c1;
  late Animation<Color?> _c2;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    _c1 = ColorTween(begin: Colors.blue, end: Colors.purple).animate(_ctrl);
    _c2 = ColorTween(begin: Colors.cyan, end: Colors.pink).animate(_ctrl);
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: AnimatedBuilder(
        animation: _ctrl,
        builder: (context, _) {
          return Container(
            width: 250,
            height: 150,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [_c1.value ?? Colors.blue, _c2.value ?? Colors.cyan],
              ),
            ),
          );
        },
      ),
    );
  }
}
