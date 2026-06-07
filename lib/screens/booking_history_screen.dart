import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/booking_provider.dart';

class BookingHistoryScreen extends StatefulWidget {
  const BookingHistoryScreen({
    super.key,
  });

  @override
  State<BookingHistoryScreen> createState() =>
      _BookingHistoryScreenState();
}

class _BookingHistoryScreenState
    extends State<BookingHistoryScreen> {

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context
          .read<BookingProvider>()
          .loadBookings();
    });
  }

  Future<void> _refresh() async {
    await context
        .read<BookingProvider>()
        .loadBookings();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            const Text(
          "Riwayat Booking",
        ),
      ),

      body: Consumer<BookingProvider>(
        builder: (
          context,
          provider,
          child,
        ) {

          final bookings =
              provider.bookings;

          if (bookings.isEmpty) {
            return const Center(
              child: Text(
                "Belum ada booking",
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: _refresh,

            child: ListView.builder(
              itemCount:
                  bookings.length,

              itemBuilder:
                  (context, index) {

                final booking =
                    bookings[index];

                return Card(
                  margin:
                      const EdgeInsets.all(
                    8,
                  ),

                  child: ListTile(

                    title: Text(
                      booking['name'] ??
                          'Tanpa Nama',
                    ),

                    subtitle: Text(
                      "Key: ${booking['key']}",
                    ),

                    trailing: Row(
                      mainAxisSize:
                          MainAxisSize.min,

                      children: [

                        /// UPDATE
                        IconButton(
                          icon: const Icon(
                            Icons.edit,
                          ),

                          onPressed:
                              () async {

                            await provider
                                .updateBooking(
                              booking['key'],
                              "${booking['name']} (Update)",
                            );
                          },
                        ),

                        /// DELETE
                        IconButton(
                          icon: const Icon(
                            Icons.delete,
                          ),

                          onPressed:
                              () async {

                            await provider
                                .deleteBooking(
                              booking['key'],
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}