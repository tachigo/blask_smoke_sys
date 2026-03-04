import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../widgets/nav_header.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  DateTime? startDate;
  DateTime? endDate;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const NavHeader(activeIndex: 2),
      body: Row(
        children: [
          // Left Sidebar - Camera Filter
          _buildSidebar(),

          // Main Content - History List
          Expanded(
            child: Column(
              children: [
                _buildFilterHeader(),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(20),
                    itemCount: 6,
                    itemBuilder: (context, index) => _buildHistoryCard(index),
                  ),
                ),
                _buildPaginationPlaceholder(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSidebar() {
    return Container(
      width: 280,
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(right: BorderSide(color: AppColors.border, width: 0.5)),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: '搜索监控点位',
                prefixIcon: const Icon(Icons.search, size: 18),
                isDense: true,
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(4)),
              ),
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: ListView.builder(
              itemCount: 10,
              itemBuilder: (context, index) => ListTile(
                dense: true,
                leading: const Icon(Icons.videocam_outlined, size: 18),
                title: Text('点位 #${index + 1} - 建设路口',
                    style: const TextStyle(fontSize: 13)),
                trailing: Checkbox(value: index < 3, onChanged: (v) {}),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: AppColors.border, width: 0.5)),
      ),
      child: Row(
        children: [
          const Text('抓拍时间:', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(width: 12),
          TextButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.calendar_today, size: 16),
            label: const Text('2024-05-01 至 2024-05-20'),
            style: TextButton.styleFrom(
              backgroundColor: Colors.grey[100],
              foregroundColor: AppColors.textMain,
              padding: const EdgeInsets.symmetric(horizontal: 12),
            ),
          ),
          const SizedBox(width: 20),
          const Text('林格曼等级:', style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(width: 8),
          DropdownButton<String>(
            value: '全部',
            underline: Container(),
            onChanged: (v) {},
            items: ['全部', '1级', '2级', '3级及以上']
                .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                .toList(),
          ),
          const Spacer(),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white),
            child: const Text('查询'),
          ),
        ],
      ),
    );
  }

  Widget _buildHistoryCard(int index) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image Placeholder
            Container(
              width: 180,
              height: 120,
              decoration: BoxDecoration(
                color: Colors.black12,
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Icon(Icons.image, color: Colors.white, size: 40),
            ),
            const SizedBox(width: 20),
            // Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildPlateWidget('粤B·6666G'),
                      const Text('2024-05-20 14:25:32',
                          style: TextStyle(
                              color: AppColors.textSecondary, fontSize: 13)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _buildInfoRow(Icons.location_on_outlined, '地点:', '建设路-广安街路口'),
                  const SizedBox(height: 8),
                  _buildInfoRow(
                      Icons.bubble_chart_outlined, '浓度:', '林格曼 3 级 (重度污染)'),
                  const SizedBox(height: 8),
                  _buildInfoRow(Icons.speed_outlined, '车速:', '45 km/h'),
                ],
              ),
            ),
            const SizedBox(width: 20),
            // Actions
            Column(
              children: [
                OutlinedButton(onPressed: () {}, child: const Text('查看详情')),
                const SizedBox(height: 8),
                OutlinedButton(onPressed: () {}, child: const Text('视频回放')),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlateWidget(String plate) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
          color: AppColors.plateBlue, borderRadius: BorderRadius.circular(4)),
      child: Text(plate,
          style: const TextStyle(
              color: Colors.white, fontWeight: FontWeight.bold)),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, size: 16, color: AppColors.textSecondary),
        const SizedBox(width: 8),
        Text(label, style: const TextStyle(color: AppColors.textSecondary)),
        const SizedBox(width: 8),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w500)),
      ],
    );
  }

  Widget _buildPaginationPlaceholder() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.chevron_left)),
          const Text('第 1 页 / 共 15 页'),
          IconButton(onPressed: () {}, icon: const Icon(Icons.chevron_right)),
        ],
      ),
    );
  }
}
