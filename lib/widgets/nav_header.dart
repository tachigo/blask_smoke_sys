import 'package:flutter/material.dart';
import '../core/app_colors.dart';

class NavHeader extends StatelessWidget implements PreferredSizeWidget {
  final int activeIndex;

  const NavHeader({super.key, required this.activeIndex});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      titleSpacing: 0,
      title: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(4),
              ),
              child: const Center(
                child: Text(
                  'AI',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            const Text('黑烟监控系统'),
            const Spacer(),
            _buildNavMenu(context),
          ],
        ),
      ),
      actions: [
        Row(
          children: [
            const CircleAvatar(
              radius: 16,
              backgroundImage: NetworkImage(
                  'https://cube.elemecdn.com/3/7c/3ea6beec64369c2642b92c6726f1epng.png'),
            ),
            const SizedBox(width: 8),
            const Text('管理员',
                style: TextStyle(color: AppColors.textSecondary, fontSize: 14)),
            const SizedBox(width: 20),
          ],
        ),
      ],
    );
  }

  Widget _buildNavMenu(BuildContext context) {
    return Row(
      children: [
        _buildNavButton(context, '监控大屏', 0),
        _buildNavButton(context, '告警中心', 1),
        _buildNavButton(context, '历史记录', 2),
        _buildNavButton(context, '报表统计', 3),
        _buildNavButton(context, '监控点位', 4),
        _buildNavButton(context, '系统设置', 5),
      ],
    );
  }

  Widget _buildNavButton(BuildContext context, String title, int index) {
    bool active = activeIndex == index;
    return InkWell(
      onTap: () {
        if (active) return;
        switch (index) {
          case 0:
            Navigator.pushReplacementNamed(context, '/');
            break;
          case 1:
            Navigator.pushReplacementNamed(context, '/alarms');
            break;
          case 2:
            Navigator.pushReplacementNamed(context, '/history');
            break;
          case 3:
            Navigator.pushReplacementNamed(context, '/reports');
            break;
          case 4:
            Navigator.pushReplacementNamed(context, '/camera');
            break;
          case 5:
            Navigator.pushReplacementNamed(context, '/settings');
            break;
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: active ? AppColors.primary : Colors.transparent,
              width: 2,
            ),
          ),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: active ? AppColors.primary : AppColors.textMain,
            fontWeight: active ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
