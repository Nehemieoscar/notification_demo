# Aplikasyon Notification Demo - Eksplikasyon

## Ki sa aplikasyon sa a fè?

Aplikasyon sa a montre diferan tip notifikasyon lokal (local notifications) nan Flutter. Ou gen 6 bouton atravè aplikasyon:

1. **Immediate Notification** - Notifikasyon ki parèt imedyatman
2. **Scheduled Notification** - Notifikasyon pwograme (ap tande 5 segon anvan parèt)
3. **Repeating Notification** - Notifikasyon ki repete chak minit
4. **Big Text Notification** - Notifikasyon avèk tèks long ki ekspande
5. **Action Button Notification** - Notifikasyon avèk bouton aksyon (Android sèlman)
6. **Cancel Repeating Notification** - Bouton pou stope notifikasyon repete yo

## Fichye Prensipal Yo

### `notification_service.dart`
- **NotificationService** - Klas ki kontwole tout notifikasyon yo
- Mèthòd yo:
  - `initializeNotifications()` - Inisyalize sèvis notifikasyon
  - `showImmediateNotification()` - Voye notifikasyon imedya
  - `showScheduledNotification()` - Pwograme notifikasyon pou 5 segon pita
  - `showRepeatingNotification()` - Kòmanse notifikasyon repete
  - `showBigTextNotification()` - Montre notifikasyon ak tèks long
  - `showActionNotification()` - Montre notifikasyon ak bouton aksyon
  - `cancelRepeatingNotification()` - Stope notifikasyon repete

### `paj_ekran.dart`
- **PajEkran** - Ekran prensipal avèk 6 bouton
- Chak bouton rele yon mèthòd diferan nan NotificationService

### `main.dart`
- Inisyalize NotificationService anvan aplikasyon run
- Defini app configuration
- Monte PajEkran kòm home page

## Bibliyotèk Prensipal Yo

- **flutter_local_notifications** (^5.0.0+1) - Macht pou voye notifikasyon lokal
- **timezone** (^0.7.0) - Kontrol time zone ak pwograme notifikasyon

## Kóman Teste?

### Sou Android:
```bash
flutter run
```

### Sou iOS:
```bash
flutter run
```

## Pèmisyon Rekyis

### Android (AndroidManifest.xml)
```xml
<uses-permission android:name="android.permission.POST_NOTIFICATIONS" />
```

### iOS (Info.plist)
Pèmisyon yo an deja configure pou `flutter_local_notifications`

## Ki sa Ou Ka Aprann Nan Kod Sa?

1. **Kòman inisyalize notifikasyon** - Yo pase `InitializationSettings` avèk Android ak iOS konfigirasyon
2. **Kòman voye notifikasyon imedya** - `flutterLocalNotificationsPlugin.show()`
3. **Kòman pwograme notifikasyon** - `zonedSchedule()` avèk `TZDateTime`
4. **Kòman fè notifikasyon repete** - `periodicallyShow()` avèk `RepeatInterval`
5. **Kòman ajoute aksyon** - Defini `AndroidNotificationAction` pou bouton yo
6. **Kòman anile notifikasyon** - `flutterLocalNotificationsPlugin.cancel()`

## Prochèn Etap (Avanse)

Si ou vle travay ak notifikasyon pi konplèks:
- Ajoute image nan notifikasyon
- Intègre Firebase Cloud Messaging (FCM) pou notifikasyon distans
- Kreye custom notification sounds
- Ajoute deep linking pou klike sou notifikasyon

## Konsèy pou Debugging

- Tcheke Android Studio's logcat pou erè
- Teste sou aparèy reyèl (emulator ka gen limitasyon)
- Asire pèmisyon demanè yo sou Android 13+
- Sou iOS, tcheke notification settings nan app
