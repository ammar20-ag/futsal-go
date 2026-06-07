import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme.dart';
import 'package:provider/provider.dart';
import '../providers/booking_provider.dart';
import '../models/venue_model.dart';

class VenueDetailScreen extends StatefulWidget {
  final VenueModel venue;
  const VenueDetailScreen({super.key, required this.venue});

  @override
  State<VenueDetailScreen> createState() => _VenueDetailScreenState();
}

class _VenueDetailScreenState extends State<VenueDetailScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _selectedCourtIndex = 0;
  Set<String> _selectedSlots = {};

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  CourtModel get _selectedCourt =>
      widget.venue.courts[_selectedCourtIndex];

  int get _totalPrice => _selectedSlots.length * widget.venue.price;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.dark,
      body: Stack(children: [
        CustomScrollView(
          slivers: [
            _buildSliverAppBar(),
            SliverToBoxAdapter(child: _buildVenueInfo()),
            SliverToBoxAdapter(child: _buildTabBar()),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 500,
                child: TabBarView(
                  controller: _tabController,
                  children: [_buildBookingTab(), _buildInfoTab()],
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 120)),
          ],
        ),
        if (_selectedSlots.isNotEmpty) _buildBookingBar(),
      ]),
    );
  }

  SliverAppBar _buildSliverAppBar() {
    return SliverAppBar(
      expandedHeight: 220,
      pinned: true,
      backgroundColor: AppColors.dark,
      leading: GestureDetector(
        onTap: () => Navigator.pop(context),
        child: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.black54,
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Icon(Icons.arrow_back, color: Colors.white),
        ),
      ),
      actions: [
        Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.black54,
            borderRadius: BorderRadius.circular(10),
          ),
          child: IconButton(
            icon: const Icon(Icons.favorite_border, color: Colors.white, size: 20),
            onPressed: () {},
          ),
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(widget.venue.imageColor),
                Color(widget.venue.imageColor).withOpacity(0.7),
              ],
            ),
          ),
          child: Stack(children: [
            Positioned(right: -30, top: -30,
              child: Container(width: 150, height: 150,
                decoration: BoxDecoration(shape: BoxShape.circle,
                    color: Colors.white.withOpacity(0.04)))),
            const Center(child: Icon(Icons.sports_soccer,
                color: Colors.white12, size: 100)),
            if (widget.venue.isTopPick)
              Positioned(bottom: 16, left: 16,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                      color: AppColors.accent,
                      borderRadius: BorderRadius.circular(8)),
                  child: Text('⭐ TOP PICK',
                      style: GoogleFonts.plusJakartaSans(
                          fontSize: 11, fontWeight: FontWeight.w800,
                          color: Colors.black)),
                )),
          ]),
        ),
      ),
    );
  }

  Widget _buildVenueInfo() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Expanded(
            child: Text(widget.venue.name,
                style: GoogleFonts.plusJakartaSans(
                    fontSize: 22, fontWeight: FontWeight.w800,
                    color: AppColors.textPrimary)),
          ),
          Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
            Text(formatRupiah(widget.venue.price),
                style: GoogleFonts.plusJakartaSans(
                    fontSize: 20, fontWeight: FontWeight.w800,
                    color: AppColors.primary)),
            Text('/jam', style: GoogleFonts.plusJakartaSans(
                fontSize: 12, color: AppColors.textSecondary)),
          ]),
        ]),
        const SizedBox(height: 6),
        Row(children: [
          const Icon(Icons.location_on, color: AppColors.textSecondary, size: 16),
          const SizedBox(width: 4),
          Text(widget.venue.location,
              style: GoogleFonts.plusJakartaSans(
                  fontSize: 13, color: AppColors.textSecondary)),
          const SizedBox(width: 6),
          Text('• ${widget.venue.distance}',
              style: GoogleFonts.plusJakartaSans(
                  fontSize: 13, color: AppColors.primary,
                  fontWeight: FontWeight.w600)),
        ]),
        const SizedBox(height: 12),
        Row(children: [
          _infoChip(Icons.star_rounded, '${widget.venue.rating}', AppColors.accent),
          const SizedBox(width: 8),
          _infoChip(Icons.sports_soccer, '${widget.venue.totalCourts} Lapangan', AppColors.primary),
          const SizedBox(width: 8),
          _infoChip(Icons.calendar_today, '${widget.venue.availableSlots} Slot Kosong', AppColors.primary),
        ]),
      ]),
    );
  }

  Widget _infoChip(IconData icon, String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, color: color, size: 14),
        const SizedBox(width: 4),
        Text(label, style: GoogleFonts.plusJakartaSans(
            fontSize: 12, color: color, fontWeight: FontWeight.w600)),
      ]),
    );
  }

  Widget _buildTabBar() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: AppColors.darkCard,
        borderRadius: BorderRadius.circular(12),
      ),
      child: TabBar(
        controller: _tabController,
        indicator: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(10),
        ),
        indicatorSize: TabBarIndicatorSize.tab,
        labelColor: Colors.black,
        unselectedLabelColor: AppColors.textSecondary,
        labelStyle: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w700, fontSize: 13),
        tabs: const [Tab(text: 'Booking Slot'), Tab(text: 'Info Venue')],
      ),
    );
  }

  Widget _buildBookingTab() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        // Court selector
        Text('Pilih Lapangan',
            style: GoogleFonts.plusJakartaSans(
                fontSize: 14, fontWeight: FontWeight.w700,
                color: AppColors.textPrimary)),
        const SizedBox(height: 10),
        SizedBox(
          height: 44,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: widget.venue.courts.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, i) {
              final court = widget.venue.courts[i];
              final selected = i == _selectedCourtIndex;
              return GestureDetector(
                onTap: () => setState(() {
                  _selectedCourtIndex = i;
                  _selectedSlots.clear();
                }),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: selected ? AppColors.primary : AppColors.darkCard,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                        color: selected ? AppColors.primary : AppColors.surface),
                  ),
                  child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                    Text(court.name,
                        style: GoogleFonts.plusJakartaSans(
                            fontSize: 13, fontWeight: FontWeight.w700,
                            color: selected ? Colors.black : AppColors.textPrimary)),
                    Text(court.type,
                        style: GoogleFonts.plusJakartaSans(
                            fontSize: 10,
                            color: selected ? Colors.black87 : AppColors.textSecondary)),
                  ]),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 18),

        // Slot grid
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text('Pilih Jam',
              style: GoogleFonts.plusJakartaSans(
                  fontSize: 14, fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary)),
          Row(children: [
            _legendItem(AppColors.surface, 'Tersedia'),
            const SizedBox(width: 10),
            _legendItem(AppColors.primary, 'Dipilih'),
            const SizedBox(width: 10),
            _legendItem(AppColors.surfaceLight, 'Penuh'),
          ]),
        ]),
        const SizedBox(height: 10),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 3,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemCount: _selectedCourt.slots.length,
          itemBuilder: (context, i) {
            final slot = _selectedCourt.slots[i];
            final isSelected = _selectedSlots.contains(slot.time);
            return GestureDetector(
              onTap: slot.isBooked ? null : () => setState(() {
                if (isSelected) _selectedSlots.remove(slot.time);
                else _selectedSlots.add(slot.time);
              }),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                decoration: BoxDecoration(
                  color: slot.isBooked
                      ? AppColors.surfaceLight
                      : isSelected ? AppColors.primary : AppColors.surface,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: isSelected ? AppColors.primary : Colors.transparent),
                ),
                child: Center(
                  child: Text(slot.time,
                      style: GoogleFonts.plusJakartaSans(
                          fontSize: 12, fontWeight: FontWeight.w600,
                          color: slot.isBooked
                              ? AppColors.textSecondary.withOpacity(0.4)
                              : isSelected ? Colors.black : AppColors.textPrimary)),
                ),
              ),
            );
          },
        ),
      ]),
    );
  }

  Widget _legendItem(Color color, String label) {
    return Row(children: [
      Container(width: 10, height: 10,
          decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(3))),
      const SizedBox(width: 4),
      Text(label, style: GoogleFonts.plusJakartaSans(
          fontSize: 10, color: AppColors.textSecondary)),
    ]);
  }

  Widget _buildInfoTab() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Fasilitas',
            style: GoogleFonts.plusJakartaSans(
                fontSize: 14, fontWeight: FontWeight.w700,
                color: AppColors.textPrimary)),
        const SizedBox(height: 10),
        Wrap(spacing: 8, runSpacing: 8,
          children: widget.venue.facilities.map((f) => Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.primaryLight.withOpacity(0.08),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppColors.primary.withOpacity(0.2)),
            ),
            child: Text(f, style: GoogleFonts.plusJakartaSans(
                fontSize: 13, color: AppColors.primary)),
          )).toList()),
        const SizedBox(height: 20),
        Text('Informasi Venue',
            style: GoogleFonts.plusJakartaSans(
                fontSize: 14, fontWeight: FontWeight.w700,
                color: AppColors.textPrimary)),
        const SizedBox(height: 10),
        _infoRow(Icons.person_outline, 'Pemilik', widget.venue.owner),
        _infoRow(Icons.location_on_outlined, 'Lokasi', widget.venue.location),
        _infoRow(Icons.sports_soccer_outlined, 'Jumlah Lapangan',
            '${widget.venue.totalCourts} lapangan'),
        _infoRow(Icons.star_outline, 'Rating',
            '${widget.venue.rating} (${widget.venue.totalReviews} ulasan)'),
        _infoRow(Icons.attach_money, 'Harga', formatRupiah(widget.venue.price) + '/jam'),
      ]),
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(children: [
        Container(
          width: 36, height: 36,
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: AppColors.primary, size: 18),
        ),
        const SizedBox(width: 12),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label, style: GoogleFonts.plusJakartaSans(
              fontSize: 11, color: AppColors.textSecondary)),
          Text(value, style: GoogleFonts.plusJakartaSans(
              fontSize: 14, color: AppColors.textPrimary,
              fontWeight: FontWeight.w600)),
        ]),
      ]),
    );
  }

  Widget _buildBookingBar() {
    return Positioned(
      bottom: 0, left: 0, right: 0,
      child: Container(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
        decoration: BoxDecoration(
          color: AppColors.darkCard,
          border: Border(top: BorderSide(color: AppColors.surface)),
          boxShadow: [BoxShadow(
            color: Colors.black.withOpacity(0.4),
            blurRadius: 20, offset: const Offset(0, -5))],
        ),
        child: Row(children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('${_selectedSlots.length} slot dipilih',
                style: GoogleFonts.plusJakartaSans(
                    fontSize: 12, color: AppColors.textSecondary)),
            Text(formatRupiah(_totalPrice),
                style: GoogleFonts.plusJakartaSans(
                    fontSize: 22, fontWeight: FontWeight.w800,
                    color: AppColors.primary)),
          ]),
          const SizedBox(width: 16),
          Expanded(
            child: ElevatedButton(
              onPressed: () => _showBookingConfirmation(),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
              ),
              child: Text('Konfirmasi Booking',
                  style: GoogleFonts.plusJakartaSans(
                      fontSize: 15, fontWeight: FontWeight.w800)),
            ),
          ),
        ]),
      ),
    );
  }

  void _showBookingConfirmation() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.darkCard,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(width: 40, height: 4,
                  decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(2))),
            ),
            const SizedBox(height: 20),
            Text('Konfirmasi Booking',
                style: GoogleFonts.plusJakartaSans(
                    fontSize: 18, fontWeight: FontWeight.w800,
                    color: AppColors.textPrimary)),
            const SizedBox(height: 16),
            _confirmRow('Venue', widget.venue.name),
            _confirmRow('Lapangan', _selectedCourt.name),
            _confirmRow('Jam', _selectedSlots.join(', ')),
            _confirmRow('Total Slot', '${_selectedSlots.length} jam'),
            const Divider(color: AppColors.surface, height: 24),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text('Total Bayar',
                  style: GoogleFonts.plusJakartaSans(
                      fontSize: 15, fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary)),
              Text(formatRupiah(_totalPrice),
                  style: GoogleFonts.plusJakartaSans(
                      fontSize: 20, fontWeight: FontWeight.w800,
                      color: AppColors.primary)),
            ]),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  _showSuccessDialog();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                ),
                child: Text('Bayar Sekarang',
                    style: GoogleFonts.plusJakartaSans(
                        fontSize: 15, fontWeight: FontWeight.w800)),
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  Widget _confirmRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Text(label, style: GoogleFonts.plusJakartaSans(
            fontSize: 13, color: AppColors.textSecondary)),
        Flexible(
          child: Text(value,
              style: GoogleFonts.plusJakartaSans(
                  fontSize: 13, color: AppColors.textPrimary,
                  fontWeight: FontWeight.w600),
              textAlign: TextAlign.right),
        ),
      ]),
    );
  }

  void _showSuccessDialog() {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        backgroundColor: AppColors.darkCard,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Container(
              width: 70, height: 70,
              decoration: const BoxDecoration(
                  color: AppColors.primary, shape: BoxShape.circle),
              child: const Icon(Icons.check_rounded, color: Colors.black, size: 40),
            ),
            const SizedBox(height: 16),
            Text('Booking Berhasil! 🎉',
                style: GoogleFonts.plusJakartaSans(
                    fontSize: 18, fontWeight: FontWeight.w800,
                    color: AppColors.textPrimary)),
            const SizedBox(height: 8),
            Text('Lapangan sudah dipesan.\nSelamat bermain!',
                textAlign: TextAlign.center,
                style: GoogleFonts.plusJakartaSans(
                    fontSize: 13, color: AppColors.textSecondary)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {

await context
    .read<BookingProvider>()
    .addBooking(
      '''
Venue : ${widget.venue.name}
Lapangan : ${_selectedCourt.name}
Jam : ${_selectedSlots.join(", ")}
Total : ${formatRupiah(_totalPrice)}
Tanggal : ${DateTime.now()}
''',
    );

  if (!mounted) return;

  Navigator.pop(context);

  ScaffoldMessenger.of(context)
      .showSnackBar(
    const SnackBar(
      content: Text(
        'Booking berhasil disimpan ke Shared Preferences',
      ),
    ),
  );
}
              ,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.black,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              child: Text('Kembali ke Beranda',
                  style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w700)),
            ),
          ]),
        ),
      ),
    );
  }
}
