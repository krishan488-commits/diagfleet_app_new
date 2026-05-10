import 'package:cloud_firestore/cloud_firestore.dart';

////////////////////////////////////////////////////////////
/// 🔥 BOOKING STATUS

enum BookingStatus {
  pending,
  confirmed,
  phleboAssigned,
  sampleCollected,
  inTransit,
  processing,
  completed,
  cancelled,
}

////////////////////////////////////////////////////////////
/// 🔥 PAYMENT STATUS

enum PaymentStatus {
  unpaid,
  partial,
  paid,
  refunded,
}

////////////////////////////////////////////////////////////
/// 🔥 BOOKING MODEL

class BookingModel {

  //////////////////////////////////////////////////////////
  /// BASIC INFO

  final String id;
  final String bookingId;

  //////////////////////////////////////////////////////////
  /// PATIENT

  final String patientName;
  final String mobile;
  final String gender;
  final int age;

  //////////////////////////////////////////////////////////
  /// ADDRESS

  final String address;
  final String village;
  final String district;
  final String state;
  final String pincode;

  //////////////////////////////////////////////////////////
  /// TESTS

  final List<String> tests;

  //////////////////////////////////////////////////////////
  /// LAB

  final String labId;
  final String labName;

  //////////////////////////////////////////////////////////
  /// TEAM

  final String phleboId;
  final String phleboName;

  final String runnerId;
  final String runnerName;

  //////////////////////////////////////////////////////////
  /// BOOKING

  final BookingStatus status;
  final PaymentStatus paymentStatus;

  //////////////////////////////////////////////////////////
  /// PAYMENT

  final double amount;
  final double paidAmount;
  final double dueAmount;

  //////////////////////////////////////////////////////////
  /// FLAGS

  final bool isUrgent;
  final bool isHomeCollection;

  //////////////////////////////////////////////////////////
  /// TIMESTAMPS

  final DateTime? bookingDate;
  final DateTime? sampleCollectedAt;
  final DateTime? completedAt;

  final DateTime? createdAt;
  final DateTime? updatedAt;

  //////////////////////////////////////////////////////////
  /// META

  final String createdBy;
  final String notes;

  //////////////////////////////////////////////////////////
  /// CONSTRUCTOR

  const BookingModel({

    required this.id,
    required this.bookingId,

    required this.patientName,
    required this.mobile,
    required this.gender,
    required this.age,

    required this.address,
    required this.village,
    required this.district,
    required this.state,
    required this.pincode,

    required this.tests,

    required this.labId,
    required this.labName,

    required this.phleboId,
    required this.phleboName,

    required this.runnerId,
    required this.runnerName,

    required this.status,
    required this.paymentStatus,

    required this.amount,
    required this.paidAmount,
    required this.dueAmount,

    required this.isUrgent,
    required this.isHomeCollection,

    required this.bookingDate,
    required this.sampleCollectedAt,
    required this.completedAt,

    required this.createdAt,
    required this.updatedAt,

    required this.createdBy,
    required this.notes,
  });

  //////////////////////////////////////////////////////////
  /// EMPTY

  factory BookingModel.empty() {

    return BookingModel(

      id: '',
      bookingId: '',

      patientName: '',
      mobile: '',
      gender: '',
      age: 0,

      address: '',
      village: '',
      district: '',
      state: '',
      pincode: '',

      tests: const [],

      labId: '',
      labName: '',

      phleboId: '',
      phleboName: '',

      runnerId: '',
      runnerName: '',

      status: BookingStatus.pending,
      paymentStatus: PaymentStatus.unpaid,

      amount: 0,
      paidAmount: 0,
      dueAmount: 0,

      isUrgent: false,
      isHomeCollection: true,

      bookingDate: null,
      sampleCollectedAt: null,
      completedAt: null,

      createdAt: null,
      updatedAt: null,

      createdBy: '',
      notes: '',
    );
  }

  //////////////////////////////////////////////////////////
  /// FROM MAP

  factory BookingModel.fromMap(
    Map<String, dynamic> map,
    String docId,
  ) {

    return BookingModel(

      //////////////////////////////////////////////////////
      /// IDS

      id: docId,
      bookingId: map['bookingId'] ?? '',

      //////////////////////////////////////////////////////
      /// PATIENT

      patientName: map['patientName'] ?? '',
      mobile: map['mobile'] ?? '',
      gender: map['gender'] ?? '',
      age: (map['age'] ?? 0).toInt(),

      //////////////////////////////////////////////////////
      /// ADDRESS

      address: map['address'] ?? '',
      village: map['village'] ?? '',
      district: map['district'] ?? '',
      state: map['state'] ?? '',
      pincode: map['pincode'] ?? '',

      //////////////////////////////////////////////////////
      /// TESTS

      tests: List<String>.from(
        map['tests'] ?? [],
      ),

      //////////////////////////////////////////////////////
      /// LAB

      labId: map['labId'] ?? '',
      labName: map['labName'] ?? '',

      //////////////////////////////////////////////////////
      /// TEAM

      phleboId: map['phleboId'] ?? '',
      phleboName: map['phleboName'] ?? '',

      runnerId: map['runnerId'] ?? '',
      runnerName: map['runnerName'] ?? '',

      //////////////////////////////////////////////////////
      /// STATUS

      status: _parseBookingStatus(
        map['status'],
      ),

      paymentStatus:
          _parsePaymentStatus(
        map['paymentStatus'],
      ),

      //////////////////////////////////////////////////////
      /// PAYMENT

      amount: (map['amount'] ?? 0)
          .toDouble(),

      paidAmount:
          (map['paidAmount'] ?? 0)
              .toDouble(),

      dueAmount:
          (map['dueAmount'] ?? 0)
              .toDouble(),

      //////////////////////////////////////////////////////
      /// FLAGS

      isUrgent:
          map['isUrgent'] ?? false,

      isHomeCollection:
          map['isHomeCollection'] ??
              true,

      //////////////////////////////////////////////////////
      /// DATES

      bookingDate:
          _parseDate(
        map['bookingDate'],
      ),

      sampleCollectedAt:
          _parseDate(
        map['sampleCollectedAt'],
      ),

      completedAt:
          _parseDate(
        map['completedAt'],
      ),

      createdAt:
          _parseDate(
        map['createdAt'],
      ),

      updatedAt:
          _parseDate(
        map['updatedAt'],
      ),

      //////////////////////////////////////////////////////
      /// META

      createdBy:
          map['createdBy'] ?? '',

      notes:
          map['notes'] ?? '',
    );
  }

  //////////////////////////////////////////////////////////
  /// TO MAP

  Map<String, dynamic> toMap() {

    return {

      //////////////////////////////////////////////////////
      /// IDS

      'bookingId': bookingId,

      //////////////////////////////////////////////////////
      /// PATIENT

      'patientName': patientName,
      'mobile': mobile,
      'gender': gender,
      'age': age,

      //////////////////////////////////////////////////////
      /// ADDRESS

      'address': address,
      'village': village,
      'district': district,
      'state': state,
      'pincode': pincode,

      //////////////////////////////////////////////////////
      /// TESTS

      'tests': tests,

      //////////////////////////////////////////////////////
      /// LAB

      'labId': labId,
      'labName': labName,

      //////////////////////////////////////////////////////
      /// TEAM

      'phleboId': phleboId,
      'phleboName': phleboName,

      'runnerId': runnerId,
      'runnerName': runnerName,

      //////////////////////////////////////////////////////
      /// STATUS

      'status': status.name,

      'paymentStatus':
          paymentStatus.name,

      //////////////////////////////////////////////////////
      /// PAYMENT

      'amount': amount,
      'paidAmount': paidAmount,
      'dueAmount': dueAmount,

      //////////////////////////////////////////////////////
      /// FLAGS

      'isUrgent': isUrgent,
      'isHomeCollection':
          isHomeCollection,

      //////////////////////////////////////////////////////
      /// DATES

      'bookingDate': bookingDate,

      'sampleCollectedAt':
          sampleCollectedAt,

      'completedAt':
          completedAt,

      'createdAt':
          createdAt ??
              FieldValue.serverTimestamp(),

      'updatedAt':
          FieldValue.serverTimestamp(),

      //////////////////////////////////////////////////////
      /// META

      'createdBy': createdBy,
      'notes': notes,
    };
  }

  //////////////////////////////////////////////////////////
  /// COPY WITH

  BookingModel copyWith({

    String? id,
    String? bookingId,

    String? patientName,
    String? mobile,
    String? gender,
    int? age,

    String? address,
    String? village,
    String? district,
    String? state,
    String? pincode,

    List<String>? tests,

    String? labId,
    String? labName,

    String? phleboId,
    String? phleboName,

    String? runnerId,
    String? runnerName,

    BookingStatus? status,
    PaymentStatus? paymentStatus,

    double? amount,
    double? paidAmount,
    double? dueAmount,

    bool? isUrgent,
    bool? isHomeCollection,

    DateTime? bookingDate,
    DateTime? sampleCollectedAt,
    DateTime? completedAt,

    DateTime? createdAt,
    DateTime? updatedAt,

    String? createdBy,
    String? notes,
  }) {

    return BookingModel(

      id: id ?? this.id,
      bookingId:
          bookingId ?? this.bookingId,

      patientName:
          patientName ??
              this.patientName,

      mobile:
          mobile ?? this.mobile,

      gender:
          gender ?? this.gender,

      age: age ?? this.age,

      address:
          address ?? this.address,

      village:
          village ?? this.village,

      district:
          district ?? this.district,

      state:
          state ?? this.state,

      pincode:
          pincode ?? this.pincode,

      tests:
          tests ?? this.tests,

      labId:
          labId ?? this.labId,

      labName:
          labName ?? this.labName,

      phleboId:
          phleboId ??
              this.phleboId,

      phleboName:
          phleboName ??
              this.phleboName,

      runnerId:
          runnerId ??
              this.runnerId,

      runnerName:
          runnerName ??
              this.runnerName,

      status:
          status ?? this.status,

      paymentStatus:
          paymentStatus ??
              this.paymentStatus,

      amount:
          amount ?? this.amount,

      paidAmount:
          paidAmount ??
              this.paidAmount,

      dueAmount:
          dueAmount ??
              this.dueAmount,

      isUrgent:
          isUrgent ??
              this.isUrgent,

      isHomeCollection:
          isHomeCollection ??
              this.isHomeCollection,

      bookingDate:
          bookingDate ??
              this.bookingDate,

      sampleCollectedAt:
          sampleCollectedAt ??
              this.sampleCollectedAt,

      completedAt:
          completedAt ??
              this.completedAt,

      createdAt:
          createdAt ??
              this.createdAt,

      updatedAt:
          updatedAt ??
              this.updatedAt,

      createdBy:
          createdBy ??
              this.createdBy,

      notes:
          notes ?? this.notes,
    );
  }

  //////////////////////////////////////////////////////////
  /// DATE PARSER

  static DateTime? _parseDate(
    dynamic value,
  ) {

    if (value == null) return null;

    if (value is Timestamp) {
      return value.toDate();
    }

    return null;
  }

  //////////////////////////////////////////////////////////
  /// STATUS PARSER

  static BookingStatus
      _parseBookingStatus(
    dynamic value,
  ) {

    switch (value) {

      case 'confirmed':
        return BookingStatus.confirmed;

      case 'phleboAssigned':
        return BookingStatus.phleboAssigned;

      case 'sampleCollected':
        return BookingStatus.sampleCollected;

      case 'inTransit':
        return BookingStatus.inTransit;

      case 'processing':
        return BookingStatus.processing;

      case 'completed':
        return BookingStatus.completed;

      case 'cancelled':
        return BookingStatus.cancelled;

      default:
        return BookingStatus.pending;
    }
  }

  //////////////////////////////////////////////////////////
  /// PAYMENT STATUS PARSER

  static PaymentStatus
      _parsePaymentStatus(
    dynamic value,
  ) {

    switch (value) {

      case 'partial':
        return PaymentStatus.partial;

      case 'paid':
        return PaymentStatus.paid;

      case 'refunded':
        return PaymentStatus.refunded;

      default:
        return PaymentStatus.unpaid;
    }
  }
}