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

class Course {
  const Course({
    required this.code,
    required this.title,
    required this.credits,
    required this.level,
  });

  final String code;
  final String title;
  final int credits;
  final String level;
}

const List<Course> sampleCourses = [
  Course(
    code: 'PTI-501',
    title: 'Pemrograman Mobile & Responsive UI',
    credits: 3,
    level: 'Inti',
  ),
  Course(
    code: 'PTI-502',
    title: 'Multimedia Interaktif & Animasi',
    credits: 3,
    level: 'Peminatan',
  ),
  Course(
    code: 'PTI-503',
    title: 'Sistem Komputer & Arsitektur',
    credits: 2,
    level: 'Dasar',
  ),
  Course(
    code: 'PTI-504',
    title: 'Basis Data & PostgreSQL RPC',
    credits: 3,
    level: 'Inti',
  ),
  Course(
    code: 'PTI-505',
    title: 'Design Thinking & Validasi Produk',
    credits: 2,
    level: 'Studio',
  ),
  Course(
    code: 'PTI-506',
    title: 'Jaringan Komputer & Survey Wi-Fi',
    credits: 3,
    level: 'Praktikum',
  ),
];

int columnsFor(double width) {
  if (width < 600) return 1;
  if (width < 840) return 2;
  return 3;
}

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
  int selectedRailIndex = 0;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final orientation = MediaQuery.of(context).orientation;

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 68,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Course Explorer'),
            Text(
              '$studentId - $studentName',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
            ),
          ],
        ),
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
            final maxWidth = constraints.maxWidth;
            final columns = columnsFor(maxWidth);
            final content = _CourseExplorerBody(
              maxWidth: maxWidth,
              columns: columns,
              showPlainRowComparison: showPlainRowComparison,
            );

            if (maxWidth < 600) {
              return CompactLayout(child: content);
            } else if (maxWidth < 840) {
              return MediumLayout(child: content);
            } else {
              return ExpandedLayout(
                selectedIndex: selectedRailIndex,
                onDestinationSelected: (i) {
                  setState(() => selectedRailIndex = i);
                },
                child: content,
              );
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
    required this.columns,
    required this.showPlainRowComparison,
  });

  final double maxWidth;
  final int columns;
  final bool showPlainRowComparison;

  @override
  Widget build(BuildContext context) {
    final tier = maxWidth < 600
        ? 'Compact (< 600) · 1 kolom'
        : maxWidth < 840
            ? 'Medium (600–839) · 2 kolom'
            : 'Expanded (>= 840) · 3 kolom';

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Column(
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
                      title: 'Breakpoint (flex: 1)',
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
                children: courseSkills
                    .map((skill) => Chip(label: Text(skill)))
                    .toList(),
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
              const SizedBox(height: 20),
              Text(
                'Katalog Course ($columns kolom)',
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
        SliverGrid(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            mainAxisExtent: 148,
          ),
          delegate: SliverChildBuilderDelegate(
            (context, index) => CourseCard(course: sampleCourses[index]),
            childCount: sampleCourses.length,
          ),
        ),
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

class CourseCard extends StatelessWidget {
  const CourseCard({super.key, required this.course});

  final Course course;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Chip(
                  label: Text(course.code),
                  visualDensity: VisualDensity.compact,
                ),
                Text(
                  '${course.credits} SKS',
                  style: Theme.of(context).textTheme.labelLarge,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Expanded(
              child: Text(
                course.title,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Text(
              course.level,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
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
        const Chip(label: Text('Compact Layout · 1 Kolom')),
        const SizedBox(height: 12),
        Expanded(child: child),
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
            const Chip(label: Text('Medium Layout · 2 Kolom')),
            const SizedBox(height: 12),
            Expanded(child: child),
          ],
        ),
      ),
    );
  }
}

class ExpandedLayout extends StatelessWidget {
  const ExpandedLayout({
    super.key,
    required this.child,
    required this.selectedIndex,
    required this.onDestinationSelected,
  });

  final Widget child;
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 240,
          child: NavigationRail(
            selectedIndex: selectedIndex,
            onDestinationSelected: onDestinationSelected,
            extended: true,
            destinations: const [
              NavigationRailDestination(
                icon: Icon(Icons.grid_view),
                label: Text('Catalog'),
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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Chip(label: Text('Expanded Layout · 3 Kolom')),
              const SizedBox(height: 12),
              Expanded(child: child),
            ],
          ),
        ),
      ],
    );
  }
}