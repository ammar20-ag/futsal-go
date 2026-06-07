import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme.dart';
import '../data/dummy_data.dart';
import '../models/venue_model.dart';
import 'venue_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String _searchQuery = '';
  String _selectedFilter = 'Semua';
  String _selectedSort = 'Terdekat';
  final List<String> _filters = ['Semua', 'Tersedia', 'Top Pick', '< Rp 100rb'];
  final List<String> _sorts = ['Terdekat', 'Rating', 'Harga ↑', 'Harga ↓'];

  List<VenueModel> get _filteredVenues {
    List<VenueModel> result = List.from(DummyData.venues);

    if (_searchQuery.isNotEmpty) {
      result = result.where((v) =>
          v.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          v.location.toLowerCase().contains(_searchQuery.toLowerCase())).toList();
    }

    if (_selectedFilter == 'Tersedia') {
      result = result.where((v) => v.availableSlots > 0).toList();
    } else if (_selectedFilter == 'Top Pick') {
      result = result.where((v) => v.isTopPick).toList();
    } else if (_selectedFilter == '< Rp 100rb') {
      result = result.where((v) => v.price < 100000).toList();
    }

    if (_selectedSort == 'Rating') {
      result.sort((a, b) => b.rating.compareTo(a.rating));
    } else if (_selectedSort == 'Harga ↑') {
      result.sort((a, b) => a.price.compareTo(b.price));
    } else if (_selectedSort == 'Harga ↓') {
      result.sort((a, b) => b.price.compareTo(a.price));
    }

    return result;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.dark,
      body: SafeArea(
        child: Column(children: [
          _buildHeader(),
          _buildSearchBar(),
          _buildFilterRow(),
          _buildSortRow(),
          Expanded(child: _buildResults()),
        ]),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Row(children: [
        Text('Cari Lapangan',
            style: GoogleFonts.plusJakartaSans(
                fontSize: 22, fontWeight: FontWeight.w800,
                color: AppColors.textPrimary)),
        const Spacer(),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.primaryLight.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: AppColors.primary.withOpacity(0.3)),
          ),
          child: Row(children: [
            const Icon(Icons.location_on, color: AppColors.primary, size: 14),
            const SizedBox(width: 4),
            Text('Indramayu',
                style: GoogleFonts.plusJakartaSans(
                    fontSize: 12, color: AppColors.primary,
                    fontWeight: FontWeight.w600)),
          ]),
        ),
      ]),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.darkCard,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.surface),
        ),
        child: TextField(
          onChanged: (v) => setState(() => _searchQuery = v),
          style: GoogleFonts.plusJakartaSans(
              color: AppColors.textPrimary, fontSize: 14),
          decoration: InputDecoration(
            hintText: 'Cari nama venue atau lokasi...',
            hintStyle: GoogleFonts.plusJakartaSans(
                color: AppColors.textSecondary, fontSize: 14),
            prefixIcon: const Icon(Icons.search, color: AppColors.textSecondary, size: 20),
            suffixIcon: _searchQuery.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.close, color: AppColors.textSecondary, size: 18),
                    onPressed: () => setState(() => _searchQuery = ''))
                : null,
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
        ),
      ),
    );
  }

  Widget _buildFilterRow() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 12, 0, 0),
      child: SizedBox(
        height: 36,
        child: ListView.separated(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          scrollDirection: Axis.horizontal,
          itemCount: _filters.length,
          separatorBuilder: (_, __) => const SizedBox(width: 8),
          itemBuilder: (context, index) {
            final f = _filters[index];
            final selected = f == _selectedFilter;
            return GestureDetector(
              onTap: () => setState(() => _selectedFilter = f),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(
                  color: selected ? AppColors.primary : AppColors.darkCard,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: selected ? AppColors.primary : AppColors.surface),
                ),
                child: Center(
                  child: Text(f,
                      style: GoogleFonts.plusJakartaSans(
                          fontSize: 13, fontWeight: FontWeight.w600,
                          color: selected ? Colors.black : AppColors.textSecondary)),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildSortRow() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
      child: Row(children: [
        Text('${_filteredVenues.length} venue ditemukan',
            style: GoogleFonts.plusJakartaSans(
                fontSize: 12, color: AppColors.textSecondary)),
        const Spacer(),
        Text('Urutkan: ',
            style: GoogleFonts.plusJakartaSans(
                fontSize: 12, color: AppColors.textSecondary)),
        GestureDetector(
          onTap: () => _showSortSheet(),
          child: Row(children: [
            Text(_selectedSort,
                style: GoogleFonts.plusJakartaSans(
                    fontSize: 12, color: AppColors.primary,
                    fontWeight: FontWeight.w600)),
            const Icon(Icons.keyboard_arrow_down, color: AppColors.primary, size: 16),
          ]),
        ),
      ]),
    );
  }

  void _showSortSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.darkCard,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Urutkan Berdasarkan',
                style: GoogleFonts.plusJakartaSans(
                    fontSize: 16, fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary)),
            const SizedBox(height: 16),
            ..._sorts.map((s) => ListTile(
              onTap: () {
                setState(() => _selectedSort = s);
                Navigator.pop(context);
              },
              title: Text(s,
                  style: GoogleFonts.plusJakartaSans(
                      color: s == _selectedSort
                          ? AppColors.primary : AppColors.textPrimary)),
              trailing: s == _selectedSort
                  ? const Icon(Icons.check_circle, color: AppColors.primary)
                  : null,
            )),
          ],
        ),
      ),
    );
  }

  Widget _buildResults() {
    if (_filteredVenues.isEmpty) {
      return Center(
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          const Icon(Icons.search_off, color: AppColors.textSecondary, size: 60),
          const SizedBox(height: 12),
          Text('Venue tidak ditemukan',
              style: GoogleFonts.plusJakartaSans(
                  fontSize: 16, color: AppColors.textSecondary)),
        ]),
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      itemCount: _filteredVenues.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) =>
          _buildVenueCard(context, _filteredVenues[index]),
    );
  }

  Widget _buildVenueCard(BuildContext context, VenueModel venue) {
    return GestureDetector(
      onTap: () => Navigator.push(context,
          MaterialPageRoute(builder: (_) => VenueDetailScreen(venue: venue))),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.darkCard,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.surface),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          // Image area
          Container(
            height: 130,
            decoration: BoxDecoration(
              color: Color(venue.imageColor),
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(venue.imageColor), Color(venue.imageColor).withOpacity(0.6)],
              ),
            ),
            child: Stack(children: [
              const Center(child: Icon(Icons.sports_soccer,
                  color: Colors.white24, size: 60)),
              Positioned(
                top: 12, left: 12,
                child: venue.isTopPick ? Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.accent,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text('⭐ TOP PICK',
                      style: GoogleFonts.plusJakartaSans(
                          fontSize: 10, fontWeight: FontWeight.w800,
                          color: Colors.black)),
                ) : const SizedBox(),
              ),
              Positioned(
                top: 12, right: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: venue.availableSlots > 0
                        ? AppColors.primary.withOpacity(0.9)
                        : AppColors.danger.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    venue.availableSlots > 0
                        ? '${venue.availableSlots} slot kosong'
                        : 'Penuh',
                    style: GoogleFonts.plusJakartaSans(
                        fontSize: 11, fontWeight: FontWeight.w700,
                        color: Colors.white)),
                ),
              ),
            ]),
          ),
          // Info area
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Expanded(
                  child: Text(venue.name,
                      style: GoogleFonts.plusJakartaSans(
                          fontSize: 16, fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary),
                      maxLines: 1, overflow: TextOverflow.ellipsis),
                ),
                Text(formatRupiah(venue.price) + '/jam',
                    style: GoogleFonts.plusJakartaSans(
                        fontSize: 15, fontWeight: FontWeight.w800,
                        color: AppColors.primary)),
              ]),
              const SizedBox(height: 4),
              Row(children: [
                const Icon(Icons.location_on, color: AppColors.textSecondary, size: 14),
                const SizedBox(width: 4),
                Text('${venue.location} • ${venue.distance}',
                    style: GoogleFonts.plusJakartaSans(
                        fontSize: 12, color: AppColors.textSecondary)),
              ]),
              const SizedBox(height: 8),
              Row(children: [
                const Icon(Icons.star_rounded, color: AppColors.accent, size: 16),
                const SizedBox(width: 4),
                Text('${venue.rating} (${venue.totalReviews} ulasan)',
                    style: GoogleFonts.plusJakartaSans(
                        fontSize: 12, color: AppColors.textSecondary)),
                const Spacer(),
                const Icon(Icons.sports_soccer, color: AppColors.textSecondary, size: 14),
                const SizedBox(width: 4),
                Text('${venue.totalCourts} lapangan',
                    style: GoogleFonts.plusJakartaSans(
                        fontSize: 12, color: AppColors.textSecondary)),
              ]),
              const SizedBox(height: 10),
              Wrap(spacing: 6, runSpacing: 6, children: venue.facilities.map((f) =>
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(f,
                      style: GoogleFonts.plusJakartaSans(
                          fontSize: 11, color: AppColors.textSecondary)),
                )
              ).toList()),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => VenueDetailScreen(venue: venue))),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                  ),
                  child: Text('Booking Sekarang',
                      style: GoogleFonts.plusJakartaSans(
                          fontSize: 14, fontWeight: FontWeight.w700)),
                ),
              ),
            ]),
          ),
        ]),
      ),
    );
  }
}
