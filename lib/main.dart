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

const List> sampleCourses = [
  {
    'code': 'PTI-501',
    'title': 'Pemrograman Mobile & Responsive UI',
    'credits': 3,
    'level': 'Inti',
    'status': 'Aktif',
    'summary':
        'Merancang antarmuka adaptif dengan MediaQuery, LayoutBuilder, GridView, dan navigasi stack.',
  },
  {
    'code': 'PTI-502',
    'title': 'Multimedia Interaktif & Animasi',
    'credits': 3,
    'level': 'Peminatan',
    'status': 'Berjalan',
    'summary':
        'Mengembangkan media pembelajaran interaktif serta aset visual 2D/3D untuk kebutuhan kelas.',
  },
  {
    'code': 'PTI-503',
    'title': 'Sistem Komputer & Arsitektur',
    'credits': 2,
    'level': 'Dasar',
    'status': 'Selesai Modul',
    'summary':
        'Memahami komponen perangkat keras, alur instruksi, dan keterkaitan dengan sistem operasi.',
  },
  {
    'code': 'PTI-504',
    'title': 'Basis Data & PostgreSQL RPC',
    'credits': 3,
    'level': 'Inti',
    'status': 'Aktif',
    'summary':
        'Pemodelan relasional, transaksi, dan integrasi query terstruktur pada aplikasi.',
  },
  {
    'code': 'PTI-505',
    'title': 'Design Thinking & Validasi Produk',
    'credits': 2,
    'level': 'Studio',
    'status': 'Review',
    'summary':
        'Iterasi prototipe, pengujian pengguna, dan penyelarasan solusi dengan masalah nyata.',
  },
  {
    'code': 'PTI-506',
    'title': 'Jaringan Komputer & Survey Wi-Fi',
    'credits': 3,
    'level': 'Praktikum',
    'status': 'Terjadwal',
    'summary':
        'Observasi topologi, konfigurasi perangkat, dan analisis cakupan sinyal nirkabel.',
  },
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
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool showPlainRowComparison = false;
  int selectedNavIndex = 0;
  final Set<String> favoriteCourseCodes = {};

  Future<void> _openDetail(
    BuildContext context,
    Map<String, dynamic> course,
  ) async {
    final code = course['code']?.toString() ?? '';
    final title = course['title']?.toString() ?? 'Course';
    final isAlreadyFavorite = favoriteCourseCodes.contains(code);

    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => CourseDetailPage(
          course: course,
          isFavorite: isAlreadyFavorite,
        ),
      ),
    );

    if (!context.mounted) return;

    if (result == true) {
      setState(() {
        if (code.isNotEmpty) {
          favoriteCourseCodes.add(code);
        }
      });

      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text('$code - $title ditambahkan ke Favorite.'),
          ),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final orientation = MediaQuery.of(context).orientation;
    final keyboardInset = MediaQuery.of(context).viewInsets.bottom;

    return Scaffold(
      resizeToAvoidBottomInset: true,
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
          if (selectedNavIndex == 0)
            IconButton(
              tooltip: 'Bandingkan Row biasa vs Wrap',
              icon: Icon(
                showPlainRowComparison
                    ? Icons.view_quilt
                    : Icons.compare_arrows,
              ),
              onPressed: () {
                setState(
                  () => showPlainRowComparison = !showPlainRowComparison,
                );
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

            final activeContent = selectedNavIndex == 1
                ? ProfileFormSection(keyboardInset: keyboardInset)
                : _CourseExplorerBody(
                    maxWidth: maxWidth,
                    columns: columns,
                    showPlainRowComparison: showPlainRowComparison,
                    favoriteCourseCodes: favoriteCourseCodes,
                    onOpenDetail: (course) => _openDetail(context, course),
                  );

            if (maxWidth < 600) {
              return CompactLayout(child: activeContent);
            } else if (maxWidth < 840) {
              return MediumLayout(child: activeContent);
            } else {
              return ExpandedLayout(
                selectedIndex: selectedNavIndex,
                onDestinationSelected: (i) {
                  setState(() => selectedNavIndex = i);
                },
                child: activeContent,
              );
            }
          },
        ),
      ),
      bottomNavigationBar: size.width < 840
          ? NavigationBar(
              selectedIndex: selectedNavIndex,
              onDestinationSelected: (i) {
                setState(() => selectedNavIndex = i);
              },
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.grid_view),
                  label: 'Catalog',
                ),
                NavigationDestination(
                  icon: Icon(Icons.person_outline),
                  label: 'Profil',
                ),
              ],
            )
          : null,
    );
  }
}

class CourseDetailPage extends StatelessWidget {
  final Map<String, dynamic> course;
  final bool isFavorite;

  const CourseDetailPage({
    super.key,
    required this.course,
    this.isFavorite = false,
  });

  @override
  Widget build(BuildContext context) {
    final code = course['code']?.toString() ?? '-';
    final title = course['title']?.toString() ?? 'Tanpa Judul';
    final credits = course['credits']?.toString() ?? '-';
    final status = course['status']?.toString() ?? '-';
    final level = course['level']?.toString() ?? '-';
    final summary = course['summary']?.toString() ?? '';

    return Scaffold(
      appBar: AppBar(
        title: Text('Detail · $code'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '$studentId - $studentName',
                  style: Theme.of(context).textTheme.labelLarge,
                ),
                const SizedBox(height: 12),
                Text(
                  title,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    Chip(label: Text('Kode: $code')),
                    Chip(label: Text('SKS: $credits')),
                    Chip(label: Text('Status: $status')),
                    Chip(label: Text('Kategori: $level')),
                  ],
                ),
                if (summary.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  Text(summary),
                ],
                const SizedBox(height: 20),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    FilledButton.icon(
                      onPressed: () => Navigator.pop(context, true),
                      icon: Icon(
                        isFavorite ? Icons.star : Icons.star_border,
                      ),
                      label: Text(
                        isFavorite ? 'Sudah di Favorite' : 'Pilih / Favorite',
                      ),
                    ),
                    OutlinedButton.icon(
                      onPressed: () => Navigator.pop(context, false),
                      icon: const Icon(Icons.arrow_back),
                      label: const Text('Kembali'),
                    ),
                  ],
                ),
              ],
            ),
          ),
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
    required this.favoriteCourseCodes,
    required this.onOpenDetail,
  });

  final double maxWidth;
  final int columns;
  final bool showPlainRowComparison;
  final Set<String> favoriteCourseCodes;
  final ValueChanged> onOpenDetail;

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
                      subtitle:
                          '$tier · Fav: ${favoriteCourseCodes.length}',
                      color: Colors.amber.shade100,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              FilledButton.tonalIcon(
                onPressed: () => onOpenDetail(sampleCourses.first),
                icon: const Icon(Icons.open_in_new),
                label: const Text('Buka Detail'),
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
            mainAxisExtent: 158,
          ),
          delegate: SliverChildBuilderDelegate(
            (context, index) {
              final course = sampleCourses[index];
              final code = course['code']?.toString() ?? '';
              return CourseCard(
                course: course,
                isFavorite: favoriteCourseCodes.contains(code),
                onTap: () => onOpenDetail(course),
              );
            },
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
  const CourseCard({
    super.key,
    required this.course,
    required this.isFavorite,
    required this.onTap,
  });

  final Map<String, dynamic> course;
  final bool isFavorite;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final code = course['code']?.toString() ?? '-';
    final title = course['title']?.toString() ?? 'Tanpa Judul';
    final credits = course['credits']?.toString() ?? '-';
    final status = course['status']?.toString() ?? '-';

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Chip(
                    label: Text(code),
                    visualDensity: VisualDensity.compact,
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (isFavorite) ...[
                        Icon(
                          Icons.star,
                          size: 18,
                          color: Colors.amber.shade700,
                        ),
                        const SizedBox(width: 4),
                      ],
                      Text(
                        '$credits SKS',
                        style: Theme.of(context).textTheme.labelLarge,
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Expanded(
                child: Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Text(
                status,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ProfileFormSection extends StatefulWidget {
  const ProfileFormSection({super.key, required this.keyboardInset});

  final double keyboardInset;

  @override
  State<ProfileFormSection> createState() => _ProfileFormSectionState();
}

class _ProfileFormSectionState extends State<ProfileFormSection> {
  final _nameController = TextEditingController(text: studentName);
  final _nimController = TextEditingController(text: studentId);
  final _emailController = TextEditingController(
    text: 'intan.lestari@student.undiksha.ac.id',
  );
  final _trackController = TextEditingController(text: 'Multimedia');
  final _notesController = TextEditingController();
  bool _useScrollView = true;
  String? _statusMessage;

  @override
  void dispose() {
    _nameController.dispose();
    _nimController.dispose();
    _emailController.dispose();
    _trackController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Widget _buildFormColumn() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text('Gunakan SingleChildScrollView'),
          subtitle: const Text(
            'Matikan untuk menguji overflow saat tinggi melebihi layar',
          ),
          value: _useScrollView,
          onChanged: (value) => setState(() => _useScrollView = value),
        ),
        const SizedBox(height: 8),
        Text(
          '$studentId - $studentName',
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _nameController,
          decoration: const InputDecoration(
            labelText: 'Nama Lengkap',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _nimController,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'NIM',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _emailController,
          keyboardType: TextInputType.emailAddress,
          decoration: const InputDecoration(
            labelText: 'Email Kampus',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _trackController,
          decoration: const InputDecoration(
            labelText: 'Peminatan / Fokus',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _notesController,
          maxLines: 4,
          decoration: const InputDecoration(
            labelText: 'Catatan Belajar / Catatan Keyboard',
            alignLabelWithHint: true,
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: FilledButton(
            onPressed: () {
              setState(() {
                _statusMessage =
                    'Tersimpan: ${_nimController.text} - ${_nameController.text}';
              });
            },
            child: const Text('Simpan Profil'),
          ),
        ),
        if (_statusMessage != null) ...[
          const SizedBox(height: 12),
          Text(
            _statusMessage!,
            style: TextStyle(color: Colors.indigo.shade700),
          ),
        ],
        const SizedBox(height: 120),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!_useScrollView) {
      return _buildFormColumn();
    }

    return SingleChildScrollView(
      padding: EdgeInsets.only(bottom: widget.keyboardInset + 24),
      child: _buildFormColumn(),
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
                icon: Icon(Icons.person_outline),
                label: Text('Profil'),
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