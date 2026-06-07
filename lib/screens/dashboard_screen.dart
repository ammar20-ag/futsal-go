import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:fl_chart/fl_chart.dart';
import '../theme.dart';
import '../data/dummy_data.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final data = DummyData.ownerDashboard;
    return Scaffold(
      backgroundColor: AppColors.dark,
      body: CustomScrollView(
        slivers: [
          _buildAppBar(),
          SliverToBoxAdapter(child: _buildOwnerHeader()),
          SliverToBoxAdapter(child: _buildStatCards(data)),
          SliverToBoxAdapter(child: _buildRevenueChart(data)),
          SliverToBoxAdapter(child: _buildOccupancyCard(data)),
          SliverToBoxAdapter(child: _buildRecentActivity(data)),
          const SliverToBoxAdapter(child: SizedBox(height: 100)),
        ],
      ),
    );
  }

  SliverAppBar _buildAppBar() {
    return SliverAppBar(
      backgroundColor: AppColors.dark,
      pinned: true,
      title: Text('Dashboard Venue',
          style: GoogleFonts.plusJakartaSans(
              fontSize: 18, fontWeight: FontWeight.w700,
              color: AppColors.textPrimary)),
      actions: [
        Container(
          margin: const EdgeInsets.only(right: 16),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.15),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: AppColors.primary.withOpacity(0.3)),
          ),
          child: Row(children: [
            const Icon(Icons.circle, color: AppColors.primary, size: 8),
            const SizedBox(width: 6),
            Text('Online',
                style: GoogleFonts.plusJakartaSans(
                    fontSize: 12, color: AppColors.primary,
                    fontWeight: FontWeight.w600)),
          ]),
        ),
      ],
    );
  }

  Widget _buildOwnerHeader() {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 8, 20, 0),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF1B4332), Color(0xFF081C0F)],
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.primary.withOpacity(0.2)),
      ),
      child: Row(children: [
        Container(
          width: 52, height: 52,
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Center(
            child: Text('A', style: TextStyle(
                color: Colors.black, fontWeight: FontWeight.w800, fontSize: 24)),
          ),
        ),
        const SizedBox(width: 14),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Arief Purnama',
              style: GoogleFonts.plusJakartaSans(
                  fontSize: 16, fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary)),
          Text('Lapangan Futsal NCI',
              style: GoogleFonts.plusJakartaSans(
                  fontSize: 13, color: AppColors.textSecondary)),
          const SizedBox(height: 4),
          Row(children: [
            const Icon(Icons.sports_soccer, color: AppColors.primary, size: 14),
            const SizedBox(width: 4),
            Text('4 Lapangan Aktif',
                style: GoogleFonts.plusJakartaSans(
                    fontSize: 12, color: AppColors.primary,
                    fontWeight: FontWeight.w600)),
          ]),
        ]),
        const Spacer(),
        Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
          Text('Mei 2026',
              style: GoogleFonts.plusJakartaSans(
                  fontSize: 11, color: AppColors.textSecondary)),
          const Icon(Icons.calendar_month_outlined,
              color: AppColors.textSecondary, size: 20),
        ]),
      ]),
    );
  }

  Widget _buildStatCards(Map<String, dynamic> data) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Column(children: [
        Row(children: [
          Expanded(child: _statCard(
            'Total Pendapatan',
            formatRupiah(data['totalRevenue']),
            Icons.account_balance_wallet_outlined,
            AppColors.primary,
            '+18% bulan ini',
          )),
          const SizedBox(width: 12),
          Expanded(child: _statCard(
            'Total Booking',
            '${data['totalBookings']}',
            Icons.receipt_long_outlined,
            AppColors.accent,
            '+12 minggu ini',
          )),
        ]),
        const SizedBox(height: 12),
        Row(children: [
          Expanded(child: _statCard(
            'Tingkat Hunian',
            '${data['occupancyRate']}%',
            Icons.donut_large_outlined,
            const Color(0xFF00B0FF),
            'Target: 80%',
          )),
          const SizedBox(width: 12),
          Expanded(child: _statCard(
            'Venue Aktif',
            '${data['activeVenues']}',
            Icons.stadium_outlined,
            const Color(0xFFFF7043),
            'Semua online',
          )),
        ]),
      ]),
    );
  }

  Widget _statCard(String label, String value, IconData icon, Color color, String sub) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.surface),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Container(
            width: 36, height: 36,
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 18),
          ),
          const Icon(Icons.trending_up, color: AppColors.primary, size: 16),
        ]),
        const SizedBox(height: 10),
        Text(value,
            style: GoogleFonts.plusJakartaSans(
                fontSize: 22, fontWeight: FontWeight.w800, color: color)),
        Text(label,
            style: GoogleFonts.plusJakartaSans(
                fontSize: 12, color: AppColors.textSecondary)),
        const SizedBox(height: 4),
        Text(sub,
            style: GoogleFonts.plusJakartaSans(
                fontSize: 11, color: AppColors.primary,
                fontWeight: FontWeight.w600)),
      ]),
    );
  }

  Widget _buildRevenueChart(Map<String, dynamic> data) {
    final List<int> revenues = List<int>.from(data['weeklyRevenue']);
    final List<String> days = List<String>.from(data['weeklyDays']);
    final maxRevenue = revenues.reduce((a, b) => a > b ? a : b).toDouble();

    return Container(
      margin: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.surface),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text('Pendapatan Mingguan',
              style: GoogleFonts.plusJakartaSans(
                  fontSize: 15, fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary)),
          Text('Minggu Ini',
              style: GoogleFonts.plusJakartaSans(
                  fontSize: 12, color: AppColors.primary,
                  fontWeight: FontWeight.w600)),
        ]),
        const SizedBox(height: 20),
        SizedBox(
          height: 180,
          child: BarChart(
            BarChartData(
              alignment: BarChartAlignment.spaceAround,
              maxY: maxRevenue * 1.3,
              barTouchData: BarTouchData(enabled: false),
              titlesData: FlTitlesData(
                leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    getTitlesWidget: (value, meta) {
                      return Padding(
                        padding: const EdgeInsets.only(top: 6),
                        child: Text(days[value.toInt()],
                            style: GoogleFonts.plusJakartaSans(
                                fontSize: 11, color: AppColors.textSecondary)),
                      );
                    },
                  ),
                ),
              ),
              gridData: FlGridData(
                show: true,
                drawVerticalLine: false,
                getDrawingHorizontalLine: (_) => FlLine(
                    color: AppColors.surface, strokeWidth: 1),
              ),
              borderData: FlBorderData(show: false),
              barGroups: List.generate(revenues.length, (i) {
                final isHighest = revenues[i] == revenues.reduce((a, b) => a > b ? a : b);
                return BarChartGroupData(
                  x: i,
                  barRods: [
                    BarChartRodData(
                      toY: revenues[i].toDouble(),
                      color: isHighest ? AppColors.primary : AppColors.primary.withOpacity(0.4),
                      width: 22,
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
                    ),
                  ],
                );
              }),
            ),
          ),
        ),
      ]),
    );
  }

  Widget _buildOccupancyCard(Map<String, dynamic> data) {
    final occupancy = data['occupancyRate'] as int;
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.surface),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text('Tingkat Hunian',
              style: GoogleFonts.plusJakartaSans(
                  fontSize: 15, fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary)),
          Text('$occupancy% / 100%',
              style: GoogleFonts.plusJakartaSans(
                  fontSize: 13, color: AppColors.primary,
                  fontWeight: FontWeight.w700)),
        ]),
        const SizedBox(height: 12),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: occupancy / 100,
            backgroundColor: AppColors.surface,
            valueColor: const AlwaysStoppedAnimation<Color>(AppColors.primary),
            minHeight: 12,
          ),
        ),
        const SizedBox(height: 8),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text('Target: 80%',
              style: GoogleFonts.plusJakartaSans(
                  fontSize: 11, color: AppColors.textSecondary)),
          Text(occupancy >= 80 ? '✅ Target Tercapai' : '⚠️ Belum Mencapai Target',
              style: GoogleFonts.plusJakartaSans(
                  fontSize: 11,
                  color: occupancy >= 80 ? AppColors.primary : AppColors.warning,
                  fontWeight: FontWeight.w600)),
        ]),
      ]),
    );
  }

  Widget _buildRecentActivity(Map<String, dynamic> data) {
    final activities = data['recentActivity'] as List;
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.surface),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Aktivitas Terbaru',
            style: GoogleFonts.plusJakartaSans(
                fontSize: 15, fontWeight: FontWeight.w700,
                color: AppColors.textPrimary)),
        const SizedBox(height: 14),
        ...activities.map((a) => _activityItem(a)),
      ]),
    );
  }

  Widget _activityItem(Map<String, dynamic> activity) {
    final isConfirmed = activity['status'] == 'confirmed';
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(children: [
        Container(
          width: 40, height: 40,
          decoration: BoxDecoration(
            color: isConfirmed
                ? AppColors.primary.withOpacity(0.15)
                : AppColors.warning.withOpacity(0.15),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            isConfirmed ? Icons.check_circle_outline : Icons.pending_outlined,
            color: isConfirmed ? AppColors.primary : AppColors.warning,
            size: 20,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('${activity['court']} • ${activity['time']}',
                style: GoogleFonts.plusJakartaSans(
                    fontSize: 13, fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary)),
            Text(activity['booker'],
                style: GoogleFonts.plusJakartaSans(
                    fontSize: 11, color: AppColors.textSecondary)),
          ]),
        ),
        Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
          Text(formatRupiah(activity['amount']),
              style: GoogleFonts.plusJakartaSans(
                  fontSize: 13, fontWeight: FontWeight.w700,
                  color: AppColors.primary)),
          Text(isConfirmed ? 'Confirmed' : 'Pending',
              style: GoogleFonts.plusJakartaSans(
                  fontSize: 10,
                  color: isConfirmed ? AppColors.primary : AppColors.warning)),
        ]),
      ]),
    );
  }
}
