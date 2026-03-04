import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../widgets/nav_header.dart';

class CameraConfigScreen extends StatefulWidget {
  const CameraConfigScreen({super.key});

  @override
  State<CameraConfigScreen> createState() => _CameraConfigScreenState();
}

class _CameraConfigScreenState extends State<CameraConfigScreen> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const NavHeader(activeIndex: 4),
      body: Row(
        children: [
          // Sidebar
          _buildSidebar(),

          // Main Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeaderActions(),
                  const SizedBox(height: 24),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Preview Pane
                      Expanded(flex: 3, child: _buildPreviewPane()),
                      const SizedBox(width: 24),
                      // Config Forms
                      Expanded(flex: 2, child: _buildConfigForms()),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSidebar() {
    return Container(
      width: 260,
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(right: BorderSide(color: AppColors.border, width: 0.5)),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: InputDecoration(
                hintText: '搜索设备',
                prefixIcon: const Icon(Icons.search, size: 18),
                isDense: true,
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(4)),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: 8,
              itemBuilder: (context, index) => ListTile(
                selected: selectedIndex == index,
                selectedTileColor: AppColors.primary.withOpacity(0.05),
                leading: Icon(Icons.videocam,
                    color: selectedIndex == index
                        ? AppColors.primary
                        : AppColors.textPlaceholder),
                title: Text('点位 #${index + 101}',
                    style: TextStyle(
                        fontSize: 14,
                        color: selectedIndex == index
                            ? AppColors.primary
                            : AppColors.textMain)),
                onTap: () => setState(() => selectedIndex = index),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.add),
              label: const Text('新增设备'),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 40),
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderActions() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('点位 #${selectedIndex + 101} 配置',
                style:
                    const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            const Text('IP: 192.168.1.101 | 状态: 在线',
                style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
          ],
        ),
        Row(
          children: [
            OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.restart_alt),
                label: const Text('重启服务')),
            const SizedBox(width: 12),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.save),
              label: const Text('保存配置'),
              style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildPreviewPane() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 400,
          decoration: BoxDecoration(
              color: Colors.black, borderRadius: BorderRadius.circular(8)),
          child: Stack(
            children: [
              const Center(
                  child: Text('视频预览加载中...',
                      style: TextStyle(color: Colors.white70))),
              // ROI Overlay Placeholder
              Positioned(
                top: 100,
                left: 150,
                child: Container(
                  width: 200,
                  height: 150,
                  decoration: BoxDecoration(
                    border: Border.all(
                        color: AppColors.primary,
                        width: 2,
                        style: BorderStyle.none),
                  ),
                  child: CustomPaint(painter: _ROIPainter()),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        const Text('ROI 检测区域设置', style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const Text('请在预览画面中拖拽规划检测范围。检测区域外的黑烟排放将不会触发告警。',
            style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
      ],
    );
  }

  Widget _buildConfigForms() {
    return Column(
      children: [
        _buildConfigCard('基本参数', [
          _buildInputField('设备名称', '建设路口南侧摄像头'),
          _buildInputField('安装地址', '建设路与广安街交叉口'),
          _buildInputField('安装高度', '4.5 米'),
        ]),
        const SizedBox(height: 20),
        _buildConfigCard('流媒体配置', [
          _buildInputField('传输协议', 'RTSP'),
          _buildInputField(
              '视频流地址', 'rtsp://admin:12345@192.168.1.101:554/live'),
          _buildInputField('心跳检测间隔', '30 秒'),
        ]),
        const SizedBox(height: 20),
        _buildConfigCard('算法灵敏度', [
          Slider(value: 0.7, onChanged: (v) {}, activeColor: AppColors.primary),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [Text('低'), Text('中'), Text('高')],
            ),
          ),
        ]),
      ],
    );
  }

  Widget _buildConfigCard(String title, List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.border, width: 0.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(title,
                style: const TextStyle(fontWeight: FontWeight.bold)),
          ),
          const Divider(height: 1),
          Padding(
              padding: const EdgeInsets.all(16),
              child: Column(children: children)),
        ],
      ),
    );
  }

  Widget _buildInputField(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          SizedBox(
              width: 80,
              child: Text(label,
                  style: const TextStyle(
                      fontSize: 13, color: AppColors.textSecondary))),
          Expanded(
            child: TextField(
              controller: TextEditingController(text: value),
              decoration: const InputDecoration(
                  isDense: true,
                  contentPadding:
                      EdgeInsets.symmetric(vertical: 8, horizontal: 8),
                  border: OutlineInputBorder()),
              style: const TextStyle(fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }
}

class _ROIPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.primary
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    // Draw dashed box manually or simplified
    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), paint);

    // Draw corners
    final cornerPaint = Paint()
      ..color = AppColors.primary
      ..style = PaintingStyle.fill;
    canvas.drawCircle(const Offset(0, 0), 4, cornerPaint);
    canvas.drawCircle(Offset(size.width, 0), 4, cornerPaint);
    canvas.drawCircle(Offset(0, size.height), 4, cornerPaint);
    canvas.drawCircle(Offset(size.width, size.height), 4, cornerPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
