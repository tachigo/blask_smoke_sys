import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../widgets/nav_header.dart';

class AlarmsScreen extends StatefulWidget {
  const AlarmsScreen({super.key});

  @override
  State<AlarmsScreen> createState() => _AlarmsScreenState();
}

class _AlarmsScreenState extends State<AlarmsScreen> {
  String selectedStatus = '全部';
  final List<String> statusOptions = ['全部', '待审核', '已审核', '严重异常', '自动流转'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const NavHeader(activeIndex: 1),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // KPI Row
            Row(
              children: const [
                Expanded(
                    child: _KpiCard(
                        title: '今日告警',
                        value: '128',
                        color: AppColors.primary,
                        icon: Icons.notifications_active)),
                SizedBox(width: 20),
                Expanded(
                    child: _KpiCard(
                        title: '待审核',
                        value: '15',
                        color: AppColors.danger,
                        icon: Icons.pending_actions)),
                SizedBox(width: 20),
                Expanded(
                    child: _KpiCard(
                        title: '自动流转',
                        value: '85',
                        color: AppColors.success,
                        icon: Icons.auto_mode)),
                SizedBox(width: 20),
                Expanded(
                    child: _KpiCard(
                        title: '误报记录',
                        value: '3',
                        color: AppColors.info,
                        icon: Icons.error_outline)),
              ],
            ),
            const SizedBox(height: 24),

            // Filter Bar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppColors.border, width: 0.5),
              ),
              child: Row(
                children: [
                  const Text('状态筛选:',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(width: 12),
                  Row(
                    children: statusOptions
                        .map((status) => Padding(
                              padding: const EdgeInsets.only(right: 8.0),
                              child: ChoiceChip(
                                label: Text(status),
                                selected: selectedStatus == status,
                                onSelected: (bool selected) {
                                  setState(() {
                                    selectedStatus = status;
                                  });
                                },
                                selectedColor:
                                    AppColors.primary.withOpacity(0.1),
                                labelStyle: TextStyle(
                                  color: selectedStatus == status
                                      ? AppColors.primary
                                      : AppColors.textMain,
                                  fontWeight: selectedStatus == status
                                      ? FontWeight.bold
                                      : FontWeight.normal,
                                ),
                              ),
                            ))
                        .toList(),
                  ),
                  const Spacer(),
                  ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.download, size: 18),
                    label: const Text('批量导出'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(4)),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Data Table / List
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppColors.border, width: 0.5),
              ),
              child: Column(
                children: [
                  _buildTableHeader(),
                  const Divider(height: 1),
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: 8,
                    separatorBuilder: (context, index) =>
                        const Divider(height: 1),
                    itemBuilder: (context, index) => _buildTableRow(index),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTableHeader() {
    return Container(
      color: Colors.grey[50],
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: const [
          Expanded(
              flex: 2,
              child:
                  Text('告警时间', style: TextStyle(fontWeight: FontWeight.bold))),
          Expanded(
              flex: 2,
              child:
                  Text('监控点位', style: TextStyle(fontWeight: FontWeight.bold))),
          Expanded(
              flex: 2,
              child:
                  Text('车牌号码', style: TextStyle(fontWeight: FontWeight.bold))),
          Expanded(
              flex: 1,
              child:
                  Text('林格曼等级', style: TextStyle(fontWeight: FontWeight.bold))),
          Expanded(
              flex: 1,
              child: Text('状态', style: TextStyle(fontWeight: FontWeight.bold))),
          Expanded(
              flex: 1,
              child: Text('操作', style: TextStyle(fontWeight: FontWeight.bold))),
        ],
      ),
    );
  }

  Widget _buildTableRow(int index) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      child: Row(
        children: [
          const Expanded(flex: 2, child: Text('2024-05-20 14:25:32')),
          const Expanded(flex: 2, child: Text('建设路-广安街路口')),
          Expanded(
              flex: 2,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.plateBlue,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text('粤B·6666G',
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 13),
                    textAlign: TextAlign.center),
              )),
          const Expanded(
              flex: 1,
              child: Text('3.5 级',
                  style: TextStyle(
                      color: AppColors.danger, fontWeight: FontWeight.bold))),
          Expanded(
              flex: 1,
              child: Row(
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                        color: AppColors.warning, shape: BoxShape.circle),
                  ),
                  const SizedBox(width: 6),
                  const Text('待审核'),
                ],
              )),
          Expanded(
              flex: 1,
              child: Row(
                children: [
                  TextButton(
                      onPressed: () {},
                      child: const Text('详情',
                          style: TextStyle(color: AppColors.primary))),
                  TextButton(
                      onPressed: () {},
                      child: const Text('审核',
                          style: TextStyle(color: AppColors.success))),
                ],
              )),
        ],
      ),
    );
  }
}

class _KpiCard extends StatelessWidget {
  final String title;
  final String value;
  final Color color;
  final IconData icon;

  const _KpiCard(
      {required this.title,
      required this.value,
      required this.color,
      required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: const [
          BoxShadow(
              color: Color(0x08000000), blurRadius: 10, offset: Offset(0, 4))
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: const TextStyle(
                      color: AppColors.textSecondary, fontSize: 14)),
              const SizedBox(height: 12),
              Text(value,
                  style: TextStyle(
                      color: AppColors.textMain,
                      fontSize: 32,
                      fontWeight: FontWeight.bold)),
            ],
          ),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8)),
            child: Icon(icon, color: color, size: 28),
          ),
        ],
      ),
    );
  }
}
