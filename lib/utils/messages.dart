import 'package:get/get.dart';

class Messages extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
    'en_US': {
      'hi': 'Hi Mohammed',
      'settings': 'Settings',
      'dark_mode': 'Dark Mode',
    },
    'ar_PS': {
      'hi': 'أهلاً محمد',
      'settings': 'الإعدادات',
      'dark_mode': 'الوضع الليلي',
    },
  };
}
