import 'package:flutter/material.dart';
import 'package:ekran_wth_flutter/notification_service.dart';

class PajEkran extends StatefulWidget {
  const PajEkran({super.key});

  @override
  State<PajEkran> createState() => _PajEkranState();
}

class _PajEkranState extends State<PajEkran> {
  final NotificationService _notificationService = NotificationService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notification Demo')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 1. Bouton - Notifikasyon Imedya
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                children: [
                  ElevatedButton(
                    onPressed: () {
                      _notificationService.showImmediateNotification();
                    },
                    child: const Text('Immediate Notification'),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Appiye bouton sa a pou voye yon notifikasyon ki parèt imedyatman',
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const Divider(),

            // 2. Bouton - Notifikasyon Pwograme
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                children: [
                  ElevatedButton(
                    onPressed: () {
                      _notificationService.showScheduledNotification();
                    },
                    child: const Text('Scheduled Notification'),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Appiye bouton sa a - notifikasyon ap tande 5 segon anvan li parèt',
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const Divider(),

            // 3. Bouton - Notifikasyon Repete
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                children: [
                  ElevatedButton(
                    onPressed: () {
                      _notificationService.showRepeatingNotification();
                    },
                    child: const Text('Repeating Notification'),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Appiye bouton sa a - notifikasyon ap repete chak minit',
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const Divider(),

            // 4. Bouton - Notifikasyon ak Tèks Long
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                children: [
                  ElevatedButton(
                    onPressed: () {
                      _notificationService.showBigTextNotification();
                    },
                    child: const Text('Big Text Notification'),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Appiye bouton sa a - notifikasyon avèk anpil tèks ki ka expande',
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const Divider(),

            // 5. Bouton - Notifikasyon ak Bouton Aksyon
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                children: [
                  ElevatedButton(
                    onPressed: () {
                      _notificationService.showActionNotification();
                    },
                    child: const Text('Action Button Notification'),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Appiye bouton sa a - notifikasyon avèk bouton aksyon (Android)',
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const Divider(),

            // 6. Bouton - Anile Notifikasyon Repete
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: Column(
                children: [
                  ElevatedButton(
                    onPressed: () {
                      _notificationService.cancelRepeatingNotification();
                    },
                    child: const Text('Cancel Repeating Notification'),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Appiye bouton sa a pou stope notifikasyon repete yo',
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
