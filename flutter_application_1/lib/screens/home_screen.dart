import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // Light palette
  static const bg = Color(0xFFF5F7FF);
  static const primary = Color(0xFF22304D);
  static const sub = Color(0xFF6B7A99);
  static const card = Colors.white;
  static const border = Color(0xFFE7ECF7);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bg,

      // ✅ AppBar (extra credit: centerTitle + actions + elevation + backgroundColor)
      appBar: AppBar(
        backgroundColor: bg,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Student Life",
          style: TextStyle(
            color: primary,
            fontWeight: FontWeight.w900,
            letterSpacing: 0.3,
          ),
        ),
        actions: [
          _IconPill(icon: Icons.search, onTap: () {}),
          const SizedBox(width: 10),
          _IconPill(icon: Icons.notifications_none_rounded, onTap: () {}),
          const SizedBox(width: 12),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Header gradient card
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFFEEF6FF),
                    Color(0xFFF4F0FF),
                    Color(0xFFFFF3E9),
                  ],
                ),
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: border),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.06),
                    blurRadius: 18,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: border),
                    ),
                    child: const Icon(Icons.school_rounded, color: primary),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          "Good day ✨",
                          style: TextStyle(
                            color: primary,
                            fontSize: 18,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          "Your dashboard is ready.",
                          style: TextStyle(color: sub, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: border),
                    ),
                    child: const Text(
                      "Today",
                      style: TextStyle(
                        color: primary,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 14),

            // Big “Focus” card with progress
            _Card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  _CardTitle(
                    icon: Icons.psychology_rounded,
                    title: "Focus Session",
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Deep work",
                    style: TextStyle(
                      color: primary,
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    "Target: 2 hours • Completed: 65%",
                    style: TextStyle(color: sub, fontSize: 12),
                  ),
                  SizedBox(height: 14),
                  _ProgressBar(value: 0.65),
                  SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _MiniStat(label: "Time", value: "1h 18m"),
                      _MiniStat(label: "Breaks", value: "2"),
                      _MiniStat(label: "Streak", value: "5 days"),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 14),

            // Two cards row
            Row(
              children: const [
                Expanded(
                  child: _SmallCard(
                    icon: Icons.menu_book_rounded,
                    iconBg: Color(0xFFEAF2FF),
                    iconColor: Color(0xFF2563EB),
                    title: "Courses Today",
                    value: "3 classes",
                    subtitle: "1 online • 2 on campus",
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: _SmallCard(
                    icon: Icons.checklist_rounded,
                    iconBg: Color(0xFFFFF1E6),
                    iconColor: Color(0xFFEA580C),
                    title: "Tasks",
                    value: "4 pending",
                    subtitle: "2 high priority",
                  ),
                ),
              ],
            ),

            const SizedBox(height: 14),

            // Schedule chips card
            _Card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const _CardTitle(
                    icon: Icons.schedule_rounded,
                    title: "Next Up",
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Your schedule block",
                    style: TextStyle(
                      color: primary,
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: const [
                      _Chip(
                        text: "10:30 AM",
                        bg: Color(0xFFEAF2FF),
                        fg: Color(0xFF2563EB),
                      ),
                      SizedBox(width: 8),
                      _Chip(
                        text: "IT492",
                        bg: Color(0xFFF4F0FF),
                        fg: Color(0xFF7C3AED),
                      ),
                      SizedBox(width: 8),
                      _Chip(
                        text: "Lab",
                        bg: Color(0xFFFFF1E6),
                        fg: Color(0xFFEA580C),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    height: 52,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF7F9FF),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: border),
                    ),
                    child: const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 14),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "Room: A-12 • Building 3",
                            style: TextStyle(
                              color: primary,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Icon(
                            Icons.arrow_forward_ios_rounded,
                            size: 16,
                            color: sub,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 90),
          ],
        ),
      ),

      // Bottom nav (light + clean)
      bottomNavigationBar: Container(
        height: 74,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: border)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: const [
            _NavItem(
              icon: Icons.dashboard_rounded,
              label: "Dashboard",
              active: true,
            ),
            _NavItem(icon: Icons.calendar_today_rounded, label: "Schedule"),
            _NavItem(icon: Icons.bar_chart_rounded, label: "Progress"),
            _NavItem(icon: Icons.person_rounded, label: "Profile"),
          ],
        ),
      ),
    );
  }
}

// ===================== Components =====================

class _Card extends StatelessWidget {
  final Widget child;
  const _Card({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: HomeScreen.card,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: HomeScreen.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _CardTitle extends StatelessWidget {
  final IconData icon;
  final String title;

  const _CardTitle({required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: const Color(0xFFF7F9FF),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: HomeScreen.border),
          ),
          child: Icon(icon, color: HomeScreen.primary),
        ),
        const SizedBox(width: 10),
        Text(
          title,
          style: const TextStyle(
            color: HomeScreen.primary,
            fontWeight: FontWeight.w900,
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}

class _ProgressBar extends StatelessWidget {
  final double value; // 0..1
  const _ProgressBar({required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 12,
      decoration: BoxDecoration(
        color: const Color(0xFFF1F4FF),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: HomeScreen.border),
      ),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Container(
          width: 280 * value, // looks good visually
          height: 12,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            gradient: const LinearGradient(
              colors: [Color(0xFF2563EB), Color(0xFF7C3AED), Color(0xFFEA580C)],
            ),
          ),
        ),
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  final String label;
  final String value;
  const _MiniStat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 90,
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F9FF),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: HomeScreen.border),
      ),
      child: Column(
        children: [
          Text(
            label,
            style: const TextStyle(color: HomeScreen.sub, fontSize: 11),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(
              color: HomeScreen.primary,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }
}

class _SmallCard extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String title;
  final String value;
  final String subtitle;

  const _SmallCard({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.title,
    required this.value,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: HomeScreen.card,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: HomeScreen.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(icon, color: iconColor),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(color: HomeScreen.sub, fontSize: 12),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(
              color: HomeScreen.primary,
              fontWeight: FontWeight.w900,
              fontSize: 18,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            subtitle,
            style: const TextStyle(color: HomeScreen.sub, fontSize: 11),
          ),
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  final String text;
  final Color bg;
  final Color fg;
  const _Chip({required this.text, required this.bg, required this.fg});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        style: TextStyle(color: fg, fontWeight: FontWeight.w900, fontSize: 12),
      ),
    );
  }
}

class _IconPill extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _IconPill({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: HomeScreen.border),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 14,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Icon(icon, color: HomeScreen.primary),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;
  const _NavItem({
    required this.icon,
    required this.label,
    this.active = false,
  });

  @override
  Widget build(BuildContext context) {
    final c = active
        ? HomeScreen.primary
        : HomeScreen.primary.withOpacity(0.45);
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: c),
        const SizedBox(height: 6),
        Text(
          label,
          style: TextStyle(color: c, fontWeight: FontWeight.w800, fontSize: 11),
        ),
      ],
    );
  }
}
