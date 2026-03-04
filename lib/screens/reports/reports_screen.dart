import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../../core/app_colors.dart';
import '../../widgets/nav_header.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const NavHeader(activeIndex: 3),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('数据统计报表',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),

            // Stats Grid
            GridView.count(
              crossAxisCount: 3,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 20,
              mainAxisSpacing: 20,
              childAspectRatio: 2.5,
              children: [
                _buildStatTile('本月抓拍总数', '5,284', '+12.5%', AppColors.primary),
                _buildStatTile('林格曼异常占比', '18.4%', '-2.1%', AppColors.danger),
                _buildStatTile('在线点位效率', '94.2%', '+0.5%', AppColors.success),
              ],
            ),
            const SizedBox(height: 24),

            // Charts Row
            Row(
              children: [
                Expanded(
                    flex: 2,
                    child: _buildChartCard('告警趋势图', _buildTrendChart())),
                const SizedBox(width: 20),
                Expanded(
                    flex: 1,
                    child: _buildChartCard('异常等级分布', _buildPieChart())),
              ],
            ),
            const SizedBox(height: 24),

            // Bottom Table Placeholder
            _buildChartCard('点位违规排行 (TOP 10)', _buildRankingTable()),
          ],
        ),
      ),
    );
  }

  Widget _buildStatTile(String label, String value, String trend, Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.border, width: 0.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(label,
              style: const TextStyle(
                  color: AppColors.textSecondary, fontSize: 13)),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(value,
                  style: const TextStyle(
                      fontSize: 28, fontWeight: FontWeight.bold)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                    color: color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(4)),
                child: Text(trend,
                    style: TextStyle(
                        color: color,
                        fontWeight: FontWeight.bold,
                        fontSize: 12)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildChartCard(String title, Widget chart) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.border, width: 0.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.bold)),
              const Icon(Icons.more_horiz, color: AppColors.textSecondary),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(height: 300, child: chart),
        ],
      ),
    );
  }

  Widget _buildTrendChart() {
    return LineChart(
      LineChartData(
        gridData: FlGridData(show: true, drawVerticalLine: false),
        titlesData: FlTitlesData(
            show: true, rightTitles: AxisTitles(), topTitles: AxisTitles()),
        borderData: FlBorderData(show: false),
        lineBarsData: [
          LineChartBarData(
            spots: [
              const FlSpot(0, 30),
              const FlSpot(1, 45),
              const FlSpot(2, 40),
              const FlSpot(3, 60),
              const FlSpot(4, 55),
              const FlSpot(5, 75),
              const FlSpot(6, 65),
            ],
            isCurved: true,
            color: AppColors.primary,
            barWidth: 3,
            belowBarData: BarAreaData(
                show: true, color: AppColors.primary.withOpacity(0.1)),
          ),
        ],
      ),
    );
  }

  Widget _buildPieChart() {
    return PieChart(
      PieChartData(
        sections: [
          PieChartSectionData(
              value: 40, color: AppColors.primary, title: '1级', radius: 50),
          PieChartSectionData(
              value: 30, color: AppColors.warning, title: '2级', radius: 50),
          PieChartSectionData(
              value: 20, color: AppColors.danger, title: '3级', radius: 50),
          PieChartSectionData(
              value: 10, color: AppColors.info, title: '未知', radius: 50),
        ],
        centerSpaceRadius: 40,
      ),
    );
  }

  Widget _buildRankingTable() {
    return ListView.builder(
      itemCount: 5,
      itemBuilder: (context, index) => ListTile(
        leading: CircleAvatar(
          radius: 12,
          backgroundColor: index < 3 ? AppColors.danger : Colors.grey[300],
          child: Text('${index + 1}',
              style: const TextStyle(color: Colors.white, fontSize: 12)),
        ),
        title: Text('建设路-广安街路口 #${index + 101}'),
        trailing: const Text('245 次告警',
            style: TextStyle(fontWeight: FontWeight.bold)),
      ),
    );
  }
}
