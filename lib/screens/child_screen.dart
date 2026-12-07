import 'package:flutter/material.dart';

import '../app_state.dart';
import '../theme.dart';

/// Экран дочери: спокойная сводка и один сигнал, если приём пропущен.
class ChildScreen extends StatelessWidget {
  const ChildScreen({
    super.key,
    required this.state,
    required this.onSwitchMode,
  });

  final AppState state;
  final VoidCallback onSwitchMode;

  @override
  Widget build(BuildContext context) {
    final missed = state.missedIntake;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(22, 12, 22, 32),
          children: [
            _header(),
            const SizedBox(height: 20),
            _motherCard(),
            const SizedBox(height: 10),
            _weekCard(),
            if (missed != null) ...[
              const SizedBox(height: 12),
              _alertCard(context, missed),
            ],
            const SizedBox(height: 18),
            const Row(
              children: [
                Text(
                  'СЕГОДНЯ',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.5,
                    color: RyadomColors.muted,
                  ),
                ),
                Spacer(),
                Text(
                  'Все приёмы',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: RyadomColors.teal,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            ...state.intakes.map(_timelineItem),
            const SizedBox(height: 18),
            FilledButton.icon(
              onPressed: () => _soon(context, 'Добавление препарата'),
              icon: const Icon(Icons.add, size: 20),
              label: const Text('Добавить препарат'),
            ),
            const SizedBox(height: 8),
            OutlinedButton(
              onPressed: () => _soon(context, 'История и отчёт'),
              child: const Text('История и отчёт'),
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: RyadomColors.mint,
                borderRadius: BorderRadius.circular(13),
              ),
              child: const Text(
                'Если мама не подтвердит приём, сигнал придёт вам через 30 минут.',
                style: TextStyle(
                  fontSize: 11,
                  height: 1.45,
                  color: RyadomColors.teal,
                ),
              ),
            ),
            const SizedBox(height: 6),
            Center(
              child: TextButton(
                onPressed: () {
                  if (missed != null) {
                    state.resetDemo();
                  } else {
                    final next = state.nextPending;
                    if (next != null) state.escalateMissed(next);
                  }
                },
                child: Text(
                  missed != null
                      ? 'Сбросить демо-сигнал'
                      : 'Демо: показать сигнал о пропуске',
                  style: const TextStyle(
                    fontSize: 11,
                    color: RyadomColors.muted,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _header() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Сегодня', style: serifStyle.copyWith(fontSize: 31)),
              const SizedBox(height: 4),
              const Text(
                '23 ноября, воскресенье',
                style: TextStyle(fontSize: 13, color: RyadomColors.muted),
              ),
            ],
          ),
        ),
        TextButton.icon(
          onPressed: onSwitchMode,
          icon: const Icon(Icons.swap_horiz, size: 17),
          label: const Text('Я мама'),
          style: TextButton.styleFrom(
            foregroundColor: RyadomColors.muted,
            textStyle: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  Widget _motherCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: RyadomColors.teal,
                borderRadius: BorderRadius.circular(13),
              ),
              child: const Text(
                'НП',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(width: 12),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Нина Петровна, 74',
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                  ),
                  SizedBox(height: 3),
                  Text(
                    'Тула · 1 012 км',
                    style: TextStyle(fontSize: 11, color: RyadomColors.muted),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
              decoration: BoxDecoration(
                color: const Color(0xFFEAF4EE),
                borderRadius: BorderRadius.circular(99),
              ),
              child: const Row(
                children: [
                  Icon(Icons.circle, size: 5, color: RyadomColors.green),
                  SizedBox(width: 5),
                  Text(
                    'На связи',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: RyadomColors.green,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _weekCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 15, 16, 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('28 из 28', style: serifStyle.copyWith(fontSize: 27)),
            const SizedBox(height: 2),
            const Text(
              'приёмов подтверждено за неделю',
              style: TextStyle(fontSize: 11, color: RyadomColors.muted),
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: const LinearProgressIndicator(
                value: 1,
                minHeight: 6,
                backgroundColor: Color(0xFFE7EDEB),
                valueColor: AlwaysStoppedAnimation(RyadomColors.teal),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _alertCard(BuildContext context, Intake intake) {
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: RyadomColors.coral,
        borderRadius: BorderRadius.circular(22),
        boxShadow: const [
          BoxShadow(color: Color(0xFF9E4B2E), offset: Offset(0, 5)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'ТРЕБУЕТ ВНИМАНИЯ · 21:32',
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.4,
              color: Color(0xFFF6D8CC),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Нет подтверждения',
            style: serifStyle.copyWith(fontSize: 27, color: Colors.white),
          ),
          const SizedBox(height: 5),
          Text(
            '${intake.drug} ${intake.dose} · ${intake.time}',
            style: const TextStyle(fontSize: 13, color: Color(0xFFF6E7E0)),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: () => _soon(context, 'Звонок маме'),
                  icon: const Icon(Icons.phone_outlined, size: 19),
                  label: const Text('Позвонить'),
                  style: FilledButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: RyadomColors.coral,
                    minimumSize: const Size.fromHeight(48),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _soon(context, 'Сообщение маме'),
                  icon: const Icon(Icons.message_outlined, size: 18),
                  label: const Text('Написать'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side: const BorderSide(color: Color(0xFFF6D8CC)),
                    minimumSize: const Size.fromHeight(48),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _timelineItem(Intake intake) {
    final (color, label) = switch (intake.status) {
      IntakeStatus.taken => (
        RyadomColors.green,
        'Принято ${intake.takenAt ?? ''}',
      ),
      IntakeStatus.missed => (RyadomColors.coral, 'Нет подтверждения'),
      IntakeStatus.waiting => (RyadomColors.coral, 'Ждём'),
    };

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 9),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: RyadomColors.line)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 42,
            child: Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Text(
                intake.time,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: RyadomColors.muted,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 5),
            child: Icon(Icons.circle, size: 9, color: color),
          ),
          const SizedBox(width: 9),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${intake.drug} ${intake.dose}',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  intake.note,
                  style: const TextStyle(
                    fontSize: 10.5,
                    color: RyadomColors.muted,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 3),
            child: Text(
              label,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _soon(BuildContext context, String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$feature — в следующем спринте'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
