class SLAConfig {
  /// hours
  static const int assignSla = 1;        // booking → assign
  static const int collectSla = 4;       // assign → sample collect
  static const int pickupSla = 3;        // collected → pickup
  static const int deliverSla = 6;       // pickup → lab delivery

  /// penalties
  static const int phleboPenalty = 50;   // ₹
  static const int runnerPenalty = 30;   // ₹
}