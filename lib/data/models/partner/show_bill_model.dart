import 'package:sukientotapp/data/models/partner/partner_bill_model.dart';
import 'package:sukientotapp/data/models/accessory_model.dart';

class ShowBill {
  final int id;
  final String code;
  final String category;
  final String clientName;
  final String date;
  final String startTime;
  final String endTime;
  final String address;
  final int finalTotal;
  final String updatedAt;

  final String event;
  final String status;
  final String? note;
  final int? threadId;
  final List<String> bookingPhotos;
  final List<AccessoryModel> accessories;
  final bool requiresInvoice;

  final bool? isReviewed;
  final bool isOverdue;

  /// Whether the partner has acknowledged that the client booked them. A bill
  /// that is confirmed but not yet accepted waits in the "booked" tab.
  final bool isAccept;

  const ShowBill({
    required this.id,
    required this.code,
    required this.category,
    required this.clientName,
    required this.date,
    required this.startTime,
    required this.endTime,
    required this.address,
    required this.finalTotal,
    required this.updatedAt,

    required this.event,
    required this.status,
    this.note,
    this.threadId,
    this.bookingPhotos = const <String>[],
    this.accessories = const <AccessoryModel>[],
    this.requiresInvoice = false,

    this.isReviewed,
    this.isOverdue = false,
    this.isAccept = true,
  });

  ShowBill copyWith({
    String? status,
    bool? isReviewed,
    bool? isOverdue,
    bool? isAccept,
  }) {
    return ShowBill(
      id: id,
      code: code,
      category: category,
      clientName: clientName,
      date: date,
      startTime: startTime,
      endTime: endTime,
      address: address,
      finalTotal: finalTotal,
      updatedAt: updatedAt,
      event: event,
      status: status ?? this.status,
      note: note,
      threadId: threadId,
      bookingPhotos: bookingPhotos,
      accessories: accessories,
      requiresInvoice: requiresInvoice,
      isReviewed: isReviewed ?? this.isReviewed,
      isOverdue: isOverdue ?? this.isOverdue,
      isAccept: isAccept ?? this.isAccept,
    );
  }

  factory ShowBill.fromMap(Map<String, dynamic> map) {
    return ShowBill(
      id: map['id'] as int,
      code: map['code'] as String,
      category: map['category'] as String,
      clientName: map['client_name'] as String,
      date: map['date'] as String,
      startTime: map['start_time'] as String,
      endTime: map['end_time'] as String,
      address: map['address'] as String,
      finalTotal: map['final_total'] as int,
      updatedAt: map['updated_at'] as String,

      status: map['status'] as String,
      note: map['note'] as String?,
      threadId: map['thread_id'] as int?,
      event: map['event'] as String,
      bookingPhotos: _parseBookingPhotos(map['booking_photos']),
      accessories: AccessoryModel.listFromJson(map['accessories']),
      requiresInvoice: map['requires_invoice'] == true ||
          map['requires_invoice'] == 1,
      isReviewed: map['review_exists'] == true,
      isOverdue: map['is_overdue'] == true,
      // A server that predates the field treats every bill as accepted, so
      // nothing lands in the "booked" tab by mistake.
      isAccept:
          !map.containsKey('is_accept') ||
          map['is_accept'] == true ||
          map['is_accept'] == 1,
    );
  }

  static List<String> _parseBookingPhotos(dynamic value) {
    if (value is! List) return const <String>[];

    return value
        .map((photo) => photo?.toString().trim() ?? '')
        .where((photo) => photo.isNotEmpty)
        .take(5)
        .toList(growable: false);
  }
}

class ShowBillsResponse {
  final List<ShowBill> bills;
  final PaginationMeta meta;

  const ShowBillsResponse({required this.bills, required this.meta});

  factory ShowBillsResponse.fromMap(Map<String, dynamic> map) {
    return ShowBillsResponse(
      bills: (map['data'] as List<dynamic>)
          .map((e) => ShowBill.fromMap(e as Map<String, dynamic>))
          .toList(),
      meta: PaginationMeta.fromMap(map['meta'] as Map<String, dynamic>),
    );
  }
}
