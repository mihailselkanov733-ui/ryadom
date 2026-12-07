import 'package:flutter/foundation.dart';

enum IntakeStatus { taken, waiting, missed }

class Intake {
  Intake({
    required this.time,
    required this.drug,
    required this.dose,
    required this.note,
    this.status = IntakeStatus.waiting,
    this.takenAt,
  });

  final String time;
  final String drug;
  final String dose;
  final String note;
  IntakeStatus status;
  String? takenAt;
}

/// Простое состояние для каркаса: позже заменяется репозиторием и API.
class AppState extends ChangeNotifier {
  AppState() {
    intakes = [
      Intake(
        time: '9:00',
        drug: 'Метформин',
        dose: '500 мг',
        note: 'после еды',
        status: IntakeStatus.taken,
        takenAt: '9:03',
      ),
      Intake(
        time: '14:00',
        drug: 'Лозартан',
        dose: '50 мг',
        note: 'до еды',
        status: IntakeStatus.taken,
        takenAt: '14:01',
      ),
      Intake(
        time: '21:00',
        drug: 'Лозартан',
        dose: '50 мг',
        note: 'до еды · окно 30 минут',
      ),
      Intake(
        time: '22:00',
        drug: 'Аторвастатин',
        dose: '20 мг',
        note: 'на ночь',
      ),
    ];
  }

  late List<Intake> intakes;

  int get takenCount =>
      intakes.where((i) => i.status == IntakeStatus.taken).length;
  int get totalCount => intakes.length;
  Intake? get nextPending {
    for (final intake in intakes) {
      if (intake.status == IntakeStatus.waiting) return intake;
    }
    return null;
  }

  Intake? get missedIntake {
    for (final intake in intakes) {
      if (intake.status == IntakeStatus.missed) return intake;
    }
    return null;
  }

  void markTaken(Intake intake, {String at = '21:02'}) {
    intake.status = IntakeStatus.taken;
    intake.takenAt = at;
    notifyListeners();
  }

  void postpone(Intake intake) {
    // В MVP откладываем на 10 минут; в каркасе просто сообщаем об этом.
    notifyListeners();
  }

  void escalateMissed(Intake intake) {
    intake.status = IntakeStatus.missed;
    notifyListeners();
  }

  void resetDemo() {
    for (final intake in intakes) {
      if (intake.time == '9:00' || intake.time == '14:00') {
        intake.status = IntakeStatus.taken;
        intake.takenAt = intake.time == '9:00' ? '9:03' : '14:01';
      } else {
        intake.status = IntakeStatus.waiting;
        intake.takenAt = null;
      }
    }
    notifyListeners();
  }
}
