import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../widgets/nav_header.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const NavHeader(activeIndex: 0),
      body: Row(
        children: [
          // Sidebar - Camera Tree
          Container(
            width: 260,
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(
                  right: BorderSide(color: AppColors.border, width: 0.5)),
            ),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: '搜索点位',
                      prefixIcon: const Icon(Icons.search, size: 18),
                      isDense: true,
                      contentPadding: const EdgeInsets.symmetric(vertical: 0),
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(4)),
                    ),
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: 5,
                    itemBuilder: (context, index) =>
                        _buildCameraItem(index == 0),
                  ),
                ),
              ],
            ),
          ),

          // Main Body - Video Grid & Alarms
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  // Video Area
                  Expanded(
                    flex: 7,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Center(
                        child: Text('视频流播放器加载中...',
                            style: TextStyle(color: Colors.white70)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  // Real-time Alarms Table
                  Expanded(
                    flex: 3,
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: AppColors.border, width: 0.5),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('实时抓拍告警',
                              style: TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 16)),
                          const Divider(),
                          Expanded(
                            child: ListView.separated(
                              itemCount: 10,
                              separatorBuilder: (context, index) =>
                                  const Divider(height: 1),
                              itemBuilder: (context, index) => const ListTile(
                                leading: Icon(Icons.warning,
                                    color: AppColors.danger, size: 20),
                                title: Text('粤B·6666G - 排放异常 (林格曼3级)'),
                                trailing: Text('14:25:32',
                                    style: TextStyle(
                                        color: AppColors.textSecondary)),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Right Sidebar - Statistics Info
          Container(
            width: 300,
            decoration: const BoxDecoration(
              color: Colors.white,
              border:
                  Border(left: BorderSide(color: AppColors.border, width: 0.5)),
            ),
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                _buildStatCard('今日告警', '128', Icons.notifications_active,
                    AppColors.danger),
                const SizedBox(height: 16),
                _buildStatCard(
                    '在线设备', '45 / 50', Icons.videocam, AppColors.success),
                const SizedBox(height: 24),
                const Text('告警趋势',
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(
                    height: 100, child: Center(child: Text('图表加载中...'))),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCameraItem(bool active) {
    return ListTile(
      selected: active,
      selectedTileColor: const Color(0xFFE6F7FF),
      leading: Icon(Icons.videocam,
          color: active ? AppColors.primary : AppColors.textPlaceholder),
      title: Text('建设路-广安街路口',
          style: TextStyle(
              fontSize: 14,
              color: active ? AppColors.primary : AppColors.textMain)),
      subtitle:
          const Text('192.168.1.101 | 在线', style: TextStyle(fontSize: 12)),
    );
  }

  Widget _buildStatCard(
      String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.05),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style:
                      TextStyle(color: AppColors.textSecondary, fontSize: 14)),
              const SizedBox(height: 4),
              Text(value,
                  style: const TextStyle(
                      fontSize: 24, fontWeight: FontWeight.bold)),
            ],
          ),
          Icon(icon, color: color, size: 32),
        ],
      ),
    );
  }
}
