import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'booking_history_screen.dart';
import '../theme.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../models/venue_model.dart';
import '../services/venue_service.dart';
import 'venue_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState
    extends State<HomeScreen> {

  final VenueService _venueService =
      VenueService();

  late Future<List<VenueModel>>
      _venuesFuture;

  @override
  void initState() {
    super.initState();

    _venuesFuture =
        _venueService.getVenues();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.dark,

      body:
          FutureBuilder<List<VenueModel>>(
        future: _venuesFuture,

        builder: (
          context,
          snapshot,
        ) {
          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child:
                  CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(
                "Error : ${snapshot.error}",
              ),
            );
          }

          final venues =
              snapshot.data ?? [];

          return CustomScrollView(
            slivers: [
              _buildAppBar(context),

              SliverToBoxAdapter(
                child: _buildHeroCard(),
              ),

              SliverToBoxAdapter(
                child: _buildQuickStats(),
              ),

              SliverToBoxAdapter(
                child: _buildSectionHeader(
                  '🔥 Top Pick Venue',
                  context,
                ),
              ),

              SliverToBoxAdapter(
                child: _buildTopPickList(
                  context,
                  venues,
                ),
              ),

              SliverToBoxAdapter(
                child: _buildSectionHeader(
                  '📍 Semua Venue Terdekat',
                  context,
                ),
              ),

              SliverList(
                delegate:
                    SliverChildBuilderDelegate(
                  (context, index) =>
                      _buildVenueListItem(
                    context,
                    venues[index],
                  ),
                  childCount:
                      venues.length,
                ),
              ),

              const SliverToBoxAdapter(
                child: SizedBox(
                  height: 100,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
  SliverAppBar _buildAppBar(BuildContext context) {
    return SliverAppBar(
      backgroundColor: AppColors.dark,
      pinned: true,
      expandedHeight: 0,
      flexibleSpace: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Selamat Datang 👋',
                    style: GoogleFonts.plusJakartaSans(
                        fontSize: 12, color: AppColors.textSecondary)),
                Consumer<AuthProvider>(
  builder: (context, auth, child) {
    return Text(
      auth.user?.displayName ?? 'Guest',
      style: GoogleFonts.plusJakartaSans(
        fontSize: 18,
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
      ),
    );
  },
),
              ],
            ),
            const Spacer(),
            GestureDetector(
  onTap: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            const BookingHistoryScreen(),
      ),
    );
  },
  child: Container(
    width: 42,
    height: 42,
    decoration: BoxDecoration(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(
        color: AppColors.primary.withOpacity(0.3),
      ),
    ),
    child: const Icon(
      Icons.history,
      color: AppColors.primary,
      size: 20,
    ),
  ),
),
            const SizedBox(width: 8),
            GestureDetector(
  onTap: () async {

    final auth =
        context.read<AuthProvider>();

    if (auth.user == null) {
      await auth.signIn();
    } else {
      await auth.signOut();
    }
  },

  child: Container(
    width: 42,
    height: 42,

    decoration: BoxDecoration(
      gradient: const LinearGradient(
        colors: [
          AppColors.primary,
          AppColors.primaryDark,
        ],
      ),
      borderRadius:
          BorderRadius.circular(12),
    ),

    child: Consumer<AuthProvider>(
  builder: (
    context,
    auth,
    child,
  ) {

    if (auth.user != null) {

      return CircleAvatar(
        backgroundImage:
            NetworkImage(
          auth.user!.photoURL ?? '',
        ),
      );
    }

    return const Text(
      'G',
      style: TextStyle(
        color: Colors.white,
        fontWeight:
            FontWeight.w800,
        fontSize: 18,
      ),
    );
  },
),
            ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildHeroCard() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF00C853), Color(0xFF007A32)],
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text('⚡ Slot Tersedia Sekarang',
                    style: GoogleFonts.plusJakartaSans(
                        fontSize: 11, color: Colors.white, fontWeight: FontWeight.w600)),
              ),
            ]),
            const SizedBox(height: 12),
            Text('Mau Main\nFutsal Hari Ini?',
                style: GoogleFonts.plusJakartaSans(
                    fontSize: 24, fontWeight: FontWeight.w800,
                    color: Colors.white, height: 1.2)),
            const SizedBox(height: 8),
            Text('21 slot kosong di 4 venue terdekat',
                style: GoogleFonts.plusJakartaSans(
                    fontSize: 13, color: Colors.white.withOpacity(0.85))),
            const SizedBox(height: 16),
            GestureDetector(
              onTap: () {},
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Cari Lapangan',
                        style: GoogleFonts.plusJakartaSans(
                            fontSize: 14, fontWeight: FontWeight.w700,
                            color: AppColors.primaryDark)),
                    const SizedBox(width: 6),
                    const Icon(Icons.arrow_forward_rounded,
                        color: AppColors.primaryDark, size: 18),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickStats() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Row(children: [
        _statItem('🏟️', '4', 'Venue'),
        const SizedBox(width: 12),
        _statItem('⏰', '21', 'Slot Kosong'),
        const SizedBox(width: 12),
        _statItem('⭐', '4.6', 'Avg Rating'),
      ]),
    );
  }

  Widget _statItem(String emoji, String value, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
        decoration: BoxDecoration(
          color: AppColors.darkCard,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.surface),
        ),
        child: Column(children: [
          Text(emoji, style: const TextStyle(fontSize: 20)),
          const SizedBox(height: 4),
          Text(value,
              style: GoogleFonts.plusJakartaSans(
                  fontSize: 16, fontWeight: FontWeight.w800,
                  color: AppColors.primary)),
          Text(label,
              style: GoogleFonts.plusJakartaSans(
                  fontSize: 10, color: AppColors.textSecondary)),
        ]),
      ),
    );
  }

  Widget _buildSectionHeader(String title, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title,
              style: GoogleFonts.plusJakartaSans(
                  fontSize: 16, fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary)),
          Text('Lihat Semua',
              style: GoogleFonts.plusJakartaSans(
                  fontSize: 13, color: AppColors.primary,
                  fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

Widget _buildTopPickList(
  BuildContext context,
  List<VenueModel> venues,
) {
  final topPicks =
      venues.where((v) => v.isTopPick).toList();

  return SizedBox(
    height: 210,
    child: ListView.separated(
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
      ),
      scrollDirection: Axis.horizontal,
      itemCount: topPicks.length,
      separatorBuilder:
          (_, __) => const SizedBox(
        width: 12,
      ),
      itemBuilder:
          (context, index) =>
              _buildTopPickCard(
        context,
        topPicks[index],
      ),
    ),
  );
}

  Widget _buildTopPickCard(BuildContext context, VenueModel venue) {
    return GestureDetector(
      onTap: () => Navigator.push(context,
          MaterialPageRoute(builder: (_) => VenueDetailScreen(venue: venue))),
      child: Container(
        width: 200,
        decoration: BoxDecoration(
          color: Color(venue.imageColor),
          borderRadius: BorderRadius.circular(18),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(venue.imageColor), Color(venue.imageColor).withOpacity(0.7)],
          ),
        ),
        child: Stack(children: [
          // Pattern decoration
          Positioned(
            right: -20, top: -20,
            child: Container(
              width: 100, height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withOpacity(0.05),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: AppColors.accent,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text('TOP PICK',
                      style: GoogleFonts.plusJakartaSans(
                          fontSize: 9, fontWeight: FontWeight.w800,
                          color: Colors.black)),
                ),
                const Spacer(),
                Text(venue.name,
                    style: GoogleFonts.plusJakartaSans(
                        fontSize: 15, fontWeight: FontWeight.w700,
                        color: Colors.white),
                    maxLines: 2),
                const SizedBox(height: 4),
                Row(children: [
                  const Icon(Icons.location_on, color: Colors.white70, size: 12),
                  const SizedBox(width: 2),
                  Text(venue.distance,
                      style: GoogleFonts.plusJakartaSans(
                          fontSize: 11, color: Colors.white70)),
                ]),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(formatRupiah(venue.price) + '/jam',
                        style: GoogleFonts.plusJakartaSans(
                            fontSize: 13, fontWeight: FontWeight.w700,
                            color: Colors.white)),
                    Row(children: [
                      const Icon(Icons.star_rounded, color: AppColors.accent, size: 14),
                      Text(venue.rating.toString(),
                          style: GoogleFonts.plusJakartaSans(
                              fontSize: 12, color: Colors.white,
                              fontWeight: FontWeight.w600)),
                    ]),
                  ],
                ),
              ],
            ),
          ),
        ]),
      ),
    );
  }

  Widget _buildVenueListItem(BuildContext context, VenueModel venue) {
    return GestureDetector(
      onTap: () => Navigator.push(context,
          MaterialPageRoute(builder: (_) => VenueDetailScreen(venue: venue))),
      child: Container(
        margin: const EdgeInsets.fromLTRB(20, 0, 20, 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.darkCard,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.surface),
        ),
        child: Row(children: [
          Container(
            width: 64, height: 64,
            decoration: BoxDecoration(
              color: Color(venue.imageColor),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.sports_soccer, color: Colors.white54, size: 28),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Expanded(
                  child: Text(venue.name,
                      style: GoogleFonts.plusJakartaSans(
                          fontSize: 14, fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary),
                      maxLines: 1, overflow: TextOverflow.ellipsis),
                ),
                if (venue.isTopPick)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: AppColors.accent.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text('TOP',
                        style: GoogleFonts.plusJakartaSans(
                            fontSize: 9, fontWeight: FontWeight.w800,
                            color: AppColors.accent)),
                  ),
              ]),
              const SizedBox(height: 4),
              Text(venue.location,
                  style: GoogleFonts.plusJakartaSans(
                      fontSize: 12, color: AppColors.textSecondary)),
              const SizedBox(height: 6),
              Row(children: [
                const Icon(Icons.star_rounded, color: AppColors.accent, size: 14),
                const SizedBox(width: 2),
                Text('${venue.rating} (${venue.totalReviews})',
                    style: GoogleFonts.plusJakartaSans(
                        fontSize: 12, color: AppColors.textSecondary)),
                const SizedBox(width: 10),
                Container(
                  width: 4, height: 4,
                  decoration: const BoxDecoration(
                    color: AppColors.textSecondary, shape: BoxShape.circle),
                ),
                const SizedBox(width: 10),
                Text('${venue.availableSlots} slot tersedia',
                    style: GoogleFonts.plusJakartaSans(
                        fontSize: 12, color: AppColors.primary,
                        fontWeight: FontWeight.w600)),
              ]),
            ]),
          ),
          const SizedBox(width: 8),
          Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Text(formatRupiah(venue.price),
                style: GoogleFonts.plusJakartaSans(
                    fontSize: 14, fontWeight: FontWeight.w800,
                    color: AppColors.primary)),
            Text('/jam',
                style: GoogleFonts.plusJakartaSans(
                    fontSize: 11, color: AppColors.textSecondary)),
          ]),
        ]),
      ),
    );
  }
}
