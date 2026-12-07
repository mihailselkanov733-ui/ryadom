import 'package:flutter/material.dart';

import '../app_state.dart';
import '../theme.dart';

/// Экран пожилого родственника: одно действие в момент приёма.
class ParentScreen extends StatelessWidget {
  const ParentScreen({
    super.key,
    required this.state,
    required this.onSwitchMode,
  });

  final AppState state;
  final VoidCallback onSwitchMode;

  @override
  Widget build(BuildContext context) {
    final next = state.nextPending;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(22, 12, 22, 32),
          children: [
            _header(context),
            const SizedBox(height: 26),
            Text('Нина Петровна', style: serifStyle.copyWith(fontSize: 27)),
            const SizedBox(height: 6),
            Text(
              next == null ? 'Все приёмы на сегодня' : 'Пора принять лекарство',
              style: const TextStyle(fontSize: 15, color: RyadomColors.muted),
            ),
            const SizedBox(height: 22),
            _progress(),
            const SizedBox(height: 18),
            if (next == null)
              _doneCard(context)
            else
              _reminderCard(context, next),
          ],
        ),
      ),
    );
  }

  Widget _header(BuildContext context) {
    return Row(
      children: [
        const Text(
          'РЯДОМ',
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 2.2,
            color: RyadomColors.teal,
          ),
        ),
        const Spacer(),
        TextButton.icon(
          onPressed: onSwitchMode,
          icon: const Icon(Icons.swap_horiz, size: 17),
          label: const Text('Я родственник'),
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

  Widget _progress() {
    final ratio = state.totalCount == 0
        ? 0.0
        : state.takenCount / state.totalCount;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: LinearProgressIndicator(
            value: ratio,
            minHeight: 6,
            backgroundColor: const Color(0xFFE3E9E7),
            valueColor: const AlwaysStoppedAnimation(RyadomColors.teal),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          '${state.takenCount} из ${state.totalCount} приёмов сегодня',
          style: const TextStyle(fontSize: 12, color: RyadomColors.muted),
        ),
      ],
    );
  }

  Widget _reminderCard(BuildContext context, Intake intake) {
    return Column(
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 22, 20, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'ЛОЗАРТАН',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.9,
                          color: RyadomColors.teal,
                        ),
                      ),
                    ),
                    Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: RyadomColors.mint,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(
                        Icons.medication_outlined,
                        size: 21,
                        color: RyadomColors.teal,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  intake.dose,
                  style: serifStyle.copyWith(fontSize: 34),
                ),
                const SizedBox(height: 8),
                Text(
                  '${intake.time} · ${intake.note} · 1 таблетка',
                  style: const TextStyle(
                    fontSize: 14,
                    color: RyadomColors.muted,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 22),
        FilledButton(
          onPressed: () => state.markTaken(intake),
          child: const Text('Выпила'),
        ),
        const SizedBox(height: 10),
        OutlinedButton(
          onPressed: () {
            state.postpone(intake);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Напомним через 10 минут'),
                behavior: SnackBarBehavior.floating,
              ),
            );
          },
          child: const Text('Отложить на 10 минут'),
        ),
        const SizedBox(height: 18),
        const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.circle, size: 7, color: RyadomColors.green),
            SizedBox(width: 7),
            Text(
              'Ирина увидит подтверждение',
              style: TextStyle(fontSize: 12, color: RyadomColors.muted),
            ),
          ],
        ),
      ],
    );
  }

  Widget _doneCard(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 88,
          height: 88,
          decoration: const BoxDecoration(
            color: RyadomColors.teal,
            shape: BoxShape.circle,
            boxShadow: [BoxShadow(color: RyadomColors.mint, spreadRadius: 12)],
          ),
          child: const Icon(Icons.check, color: Colors.white, size: 46),
        ),
        const SizedBox(height: 28),
        Text('Спасибо!', style: serifStyle.copyWith(fontSize: 34)),
        const SizedBox(height: 8),
        const Text(
          'Ирина увидела, что вы приняли лекарство.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 15, color: RyadomColors.muted),
        ),
        const SizedBox(height: 24),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Все приёмы выполнены',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Следующее напоминание — завтра в 9:00',
                        style: TextStyle(
                          fontSize: 13,
                          color: RyadomColors.muted,
                        ),
                      ),
                    ],
                  ),
                ),
                TextButton(
                  onPressed: state.resetDemo,
                  child: const Text('Сбросить'),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 26),
        OutlinedButton(onPressed: state.resetDemo, child: const Text('Готово')),
      ],
    );
  }
}
