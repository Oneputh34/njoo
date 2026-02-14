//import 'package:telephony/telephony.dart';
//import 'package:permission_handler/permission_handler.dart';

/*class SmsService {
  final Telephony _telephony = Telephony.instance;
  static const String smsCommandNumber = '12345'; // Numéro NJO'O

  Future<bool> requestPermissions() async {
    final sms = await Permission.sms.request();
    final phone = await Permission.phone.request();
    return sms.isGranted && phone.isGranted;
  }

  Future<bool> sendRideRequestViaSms({
    required String pickupLocation,
    required String dropoffLocation,
    required String passengerPhone,
  }) async {
    final message = 'NJOO|$pickupLocation|$dropoffLocation|$passengerPhone|${DateTime.now().millisecondsSinceEpoch}';

    try {
      await _telephony.sendSms(to: smsCommandNumber, message: message);
      return true;
    } catch (e) {
      return false;
    }
  }

  void listenForResponses(Function(String message) onResponse) {
    _telephony.listenIncomingSms(
      onNewMessage: (SmsMessage message) {
        if (message.address == smsCommandNumber) {
          onResponse(message.body ?? '');
        }
      },
      listenInBackground: false,
    );
  }
}*/