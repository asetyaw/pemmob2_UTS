// lib/screens/home_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/task_provider.dart';
import '../widgets/task_tile.dart';
import 'add_task_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // Helper untuk membuat sapaan berdasarkan waktu
  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) {
      return 'Selamat Pagi Aa';
    } else if (hour < 17) {
      return 'Selamat Siang Aa';
    } else {
      return 'Selamat Malam Aa';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<TaskProvider>(
      builder: (ctx, taskProvider, child) {
        final tasks = taskProvider.incompleteTasks;
        final allTasks = taskProvider.allTasks;

        return Scaffold(
          // Menggunakan CustomScrollView untuk efek scroll yang lebih halus dan kompleks
          body: CustomScrollView(
            // Slivers adalah bagian-bagian dari CustomScrollView
            slivers: [
              // SliverAppBar adalah AppBar yang bisa di-scroll dan berubah bentuk
              SliverAppBar(
                expandedHeight: 280, // Tinggi saat AppBar dibuka penuh
                floating: false,
                pinned: true, // AppBar tetap menempel di atas saat di-scroll ke bawah
                elevation: 0,
                backgroundColor: Colors.transparent, // Buat transparan agar gradien terlihat
                flexibleSpace: FlexibleSpaceBar(
                  background: Container(
                    // --- HEADER KEREN DENGAN GRADIENT ---
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.teal, Colors.cyan],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: SafeArea(
                      child: Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(
                              _getGreeting(), // Sapaan yang berubah
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'FocusFlow',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 24),
                            // --- INDIKATOR PROGRES VISUAL ---
                            Row(
                              children: [
                                // Stack untuk menumpuk indikator lingkaran dan teks
                                Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    SizedBox(
                                      width: 60,
                                      height: 60,
                                      child: CircularProgressIndicator(
                                        value: taskProvider.completionPercentage,
                                        strokeWidth: 6,
                                        backgroundColor: Colors.white.withValues(alpha: 0.3),
                                        valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                                      ),
                                    ),
                                    Text(
                                      '${(taskProvider.completionPercentage * 100).toInt()}%',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(width: 20),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Tugas Hari Ini',
                                        style: TextStyle(
                                          color: Colors.white.withValues(alpha: 0.9),
                                          fontSize: 18,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        '${allTasks.length} total, ${allTasks.length - tasks.length} selesai',
                                        style: TextStyle(
                                          color: Colors.white.withValues(alpha: 0.7),
                                          fontSize: 14,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              // SliverToBoxAdapter adalah widget untuk menempatkan widget biasa di dalam CustomScrollView
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24.0),
                  child: Text(
                    tasks.isEmpty ? 'Waktunya bersantai!' : 'Tugas yang tersisa:',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Colors.teal,
                    ),
                  ),
                ),
              ),
              // --- DAFTAR TUGAS YANG LEBIH BERSIH ---
              if (tasks.isEmpty)
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.all(40.0),
                    child: Column(
                      children: [
                        Icon(
                          Icons.check_circle_outline,
                          size: 80,
                          color: Colors.grey[400],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Semua tugas sudah selesai!',
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              else
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      return TaskTile(task: tasks[index]);
                    },
                    childCount: tasks.length,
                  ),
                ),
              // Beri jarak di bagian bawah agar tidak mentok ke FAB
              const SliverToBoxAdapter(
                child: SizedBox(height: 80),
              ),
            ],
          ),
          // --- FLOATING ACTION BUTTON (FAB) YANG DIPERCANTIK ---
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () {
              Navigator.of(context).push(
                PageRouteBuilder(
                  pageBuilder: (context, animation, secondaryAnimation) => const AddTaskScreen(),
                  transitionsBuilder: (context, animation, secondaryAnimation, child) {
                    // Animasi transisi dari bawah ke atas
                    const begin = Offset(0.0, 1.0);
                    const end = Offset.zero;
                    const curve = Curves.easeInOut;

                    var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
                    var offsetAnimation = animation.drive(tween);

                    return SlideTransition(
                      position: offsetAnimation,
                      child: child,
                    );
                  },
                ),
              );
            },
            backgroundColor: const Color.fromARGB(255, 0, 0, 0),
            icon: const Icon(Icons.add, color: Colors.white,),
            label: const Text('Tugas Baru', style: TextStyle(color: Colors.white),),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
          ),
          floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        );
      },
    );
  }
}