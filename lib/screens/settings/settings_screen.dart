import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../widgets/nav_header.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const NavHeader(activeIndex: 5),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 800),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('系统设置',
                    style:
                        TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                const SizedBox(height: 24),
                _buildSettingsSection('基础设置', [
                  _buildSwitchTile('系统多端同步', '开启后，手机端与桌面端告警信息将实时同步', true),
                  _buildSwitchTile('自动清理旧数据', '自动删除 30 天前的抓拍记录以节省空间', false),
                  _buildDropdownTile('数据存储周期', '90 天'),
                ]),
                const SizedBox(height: 24),
                _buildSettingsSection('告警通知', [
                  _buildSwitchTile('主页弹窗显现', '检测到黑烟车时，在系统主页弹出窗口', true),
                  _buildSwitchTile('邮件通知执行人', '发生严重异常（林格曼3级）时发送邮件', false),
                  _buildInputField('通知间隔 (秒)', '60'),
                ]),
                const SizedBox(height: 24),
                _buildSettingsSection('算法参数', [
                  _buildInputField('置信度阈值', '0.85'),
                  _buildInputField('黑度判定阈值', '3.0'),
                ]),
                const SizedBox(height: 32),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    OutlinedButton(onPressed: () {}, child: const Text('恢复默认')),
                    const SizedBox(width: 12),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: Colors.white),
                      child: const Text('保存修改'),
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

  Widget _buildSettingsSection(String title, List<Widget> children) {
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
          Text(title,
              style:
                  const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          const Divider(),
          ...children,
        ],
      ),
    );
  }

  Widget _buildSwitchTile(String title, String subtitle, bool value) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(title, style: const TextStyle(fontSize: 14)),
      subtitle: Text(subtitle,
          style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
      trailing: Switch(
          value: value, onChanged: (v) {}, activeColor: AppColors.primary),
    );
  }

  Widget _buildDropdownTile(String title, String value) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(title, style: const TextStyle(fontSize: 14)),
      trailing: DropdownButton<String>(
        value: value,
        underline: Container(),
        onChanged: (v) {},
        items: [value, '180 天', '365 天']
            .map((s) => DropdownMenuItem(value: s, child: Text(s)))
            .toList(),
      ),
    );
  }

  Widget _buildInputField(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 14)),
          SizedBox(
            width: 120,
            child: TextField(
              controller: TextEditingController(text: value),
              decoration: const InputDecoration(
                  isDense: true,
                  contentPadding:
                      EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                  border: OutlineInputBorder()),
              style: const TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}
