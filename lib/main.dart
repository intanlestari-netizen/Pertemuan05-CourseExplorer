import 'package:flutter/material.dart';

const String studentId = '2415051057';
const String studentName = 'Ni Kadek Intan Lestari Dewi';

const List<String> courseSkills = [
  'Flutter Layout',
  'MediaQuery',
  'LayoutBuilder',
  'Responsive UI',
  'Dart',
  'Git Workflow',
  'UI/UX Design',
];

void main() {
  runApp(const CourseExplorerApp());
}

class CourseExplorerApp extends StatelessWidget {
  const CourseExplorerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Course Explorer',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const CourseExplorerPage(),
    );
  }
}

class CourseExplorerPage extends StatefulWidget {
  const CourseExplorerPage({super.key});

  @override
  State<CourseExplorerPage> createState() => _CourseExplorerPageState();
}

class _CourseExplorerPageState extends State<CourseExplorerPage> {
  bool showPlainRowComparison = false;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final orientation = MediaQuery.of(context).orientation;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Course Explorer'),
        actions: [
          IconButton(
            tooltip: 'Bandingkan Row biasa vs Wrap',
            icon: Icon(
              showPlainRowComparison
                  ? Icons.view_quilt
                  : Icons.compare_arrows,
            ),
            onPressed: () {
              setState(() => showPlainRowComparison = !showPlainRowComparison);
            },
          ),
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Text(
                '${size.width.toStringAsFixed(0)}x${size.height.toStringAsFixed(0)} · ${orientation.name}',
                style: Theme.of(context).textTheme.labelMedium,
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final content = _CourseExplorerBody(
              maxWidth: constraints.maxWidth,
              showPlainRowComparison: showPlainRowComparison,
            );

            if (constraints.maxWidth < 600) {
              return SingleChildScrollView(
                child: CompactLayout(child: content),
              );
            } else if (constraints.maxWidth < 840) {
              return SingleChildScrollView(
                child: MediumLayout(child: content),
              );
            } else {
              return ExpandedLayout(child: content);
            }
          },
        ),
      ),
    );
  }
}

class _CourseExplorerBody extends StatelessWidget {
  const _CourseExplorerBody({
    required this.maxWidth,
    required this.showPlainRowComparison,
  });

  final double maxWidth;
  final bool showPlainRowComparison;

  @override
  Widget build(BuildContext context) {
    final tier = maxWidth < 600
        ? 'Compact (< 600)'
        : maxWidth < 840
            ? 'Medium (600–839)'
            : 'Expanded (>= 840)';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              flex: 2,
              child: _buildPanel(
                title: 'Panel Utama (flex: 2)',
                subtitle: '$studentId - $studentName',
                color: Colors.indigo.shade50,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              flex: 1,
              child: _buildPanel(
                title: 'Ringkasan (flex: 1)',
                subtitle: tier,
                color: Colors.amber.shade100,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          'Skills (Wrap)',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: courseSkills.map((skill) => Chip(label: Text(skill))).toList(),
        ),
        if (showPlainRowComparison) ...[
          const SizedBox(height: 16),
          Text(
            'Perbandingan Row Biasa (tanpa Wrap)',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: courseSkills
                  .map(
                    (skill) => Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: Chip(label: Text(skill)),
                    ),
                  )
                  .toList(),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildPanel({
    required String title,
    required String subtitle,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Text(subtitle),
        ],
      ),
    );
  }
}

class CompactLayout extends StatelessWidget {
  const CompactLayout({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Chip(label: Text('Compact Layout')),
        const SizedBox(height: 12),
        child,
      ],
    );
  }
}

class MediumLayout extends StatelessWidget {
  const MediumLayout({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.teal.shade50,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Chip(label: Text('Medium Layout')),
            const SizedBox(height: 12),
            child,
          ],
        ),
      ),
    );
  }
}

class ExpandedLayout extends StatelessWidget {
  const ExpandedLayout({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 240,
          child: NavigationRail(
            selectedIndex: 0,
            extended: true,
            destinations: const [
              NavigationRailDestination(
                icon: Icon(Icons.dashboard),
                label: Text('Explorer'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.psychology),
                label: Text('Skills'),
              ),
            ],
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Chip(label: Text('Expanded Layout')),
                const SizedBox(height: 12),
                child,
              ],
            ),
          ),
        ),
      ],
    );
  }
}