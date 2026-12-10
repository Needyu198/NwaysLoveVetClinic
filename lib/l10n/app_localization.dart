import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Holds the selected UI language and remembers it on this device.
class LocaleSettings extends ChangeNotifier {
  LocaleSettings._();

  static final LocaleSettings instance = LocaleSettings._();
  static const _preferenceKey = 'app_locale';

  Locale _locale = const Locale('en');
  Locale get locale => _locale;

  Future<void> load() async {
    final preferences = await SharedPreferences.getInstance();
    final languageCode = preferences.getString(_preferenceKey);
    if (languageCode == 'my' || languageCode == 'en') {
      _locale = Locale(languageCode!);
    } else if (WidgetsBinding.instance.platformDispatcher.locale.languageCode ==
        'my') {
      _locale = const Locale('my');
    }
  }

  Future<void> setLanguage(String languageCode) async {
    if (languageCode != 'my' && languageCode != 'en') return;
    final nextLocale = Locale(languageCode);
    if (_locale == nextLocale) return;
    _locale = nextLocale;
    notifyListeners();
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(_preferenceKey, languageCode);
  }
}

/// Small string catalog used by app screens while the full catalog grows.
/// Missing entries remain in English so dynamic/backend text is preserved.
class AppLocalization {
  const AppLocalization(this.locale);

  final Locale locale;
  bool get isMyanmar => locale.languageCode == 'my';

  String text(String english) =>
      isMyanmar ? (_myanmar[english] ?? english) : english;

  static const supportedLocales = [Locale('en'), Locale('my')];

  static const _myanmar = <String, String>{
    'English': 'အင်္ဂလိပ်',
    'Myanmar': 'မြန်မာ',
    'Language': 'ဘာသာစကား',
    'Log in': 'အကောင့်ဝင်ရန်',
    'Sign In': 'ဝင်ရောက်ရန်',
    'Email or Username': 'အီးမေးလ် သို့မဟုတ် အသုံးပြုသူအမည်',
    'Phone Number': 'ဖုန်းနံပါတ်',
    'Enter your Email or Username': 'အီးမေးလ် သို့မဟုတ် အသုံးပြုသူအမည် ထည့်ပါ',
    'Enter your phone number': 'ဖုန်းနံပါတ် ထည့်ပါ',
    'Password': 'စကားဝှက်',
    'Enter your password': 'စကားဝှက် ထည့်ပါ',
    'Enter your email, username, or phone number and password.':
        'အီးမေးလ်၊ အသုံးပြုသူအမည် သို့မဟုတ် ဖုန်းနံပါတ်နှင့် စကားဝှက်ကို ထည့်ပါ။',
    'Use email or username': 'အီးမေးလ် သို့မဟုတ် အသုံးပြုသူအမည်ကို သုံးရန်',
    'Use phone number': 'ဖုန်းနံပါတ်ကို သုံးရန်',
    'Forgot password?': 'စကားဝှက် မေ့နေပါသလား။',
    'My Pets': 'ကျွန်ုပ်၏ အိမ်မွေးတိရစ္ဆာန်များ',
    'Clinic': 'ဆေးခန်း',
    'Products': 'ပစ္စည်းများ',
    'Profile': 'ကိုယ်ရေးအချက်အလက်',
    'Reminders': 'သတိပေးချက်များ',
    'Care tasks': 'ပြုစုစောင့်ရှောက်မှု',
    'No reminders yet': 'သတိပေးချက် မရှိသေးပါ',
    'Add a reminder to stay on top of your pet’s care.':
        'အိမ်မွေးတိရစ္ဆာန်၏ ပြုစုစောင့်ရှောက်မှုကို မမေ့စေရန် သတိပေးချက် ထည့်ပါ။',
    'Add reminder': 'သတိပေးချက် ထည့်ရန်',
    'Appointments': 'ချိန်းဆိုမှုများ',
    'Upcoming clinic visits': 'လာမည့် ဆေးခန်းလာရောက်မှုများ',
    'No upcoming appointments': 'လာမည့် ချိန်းဆိုမှု မရှိပါ',
    'Info Sharing': 'သတင်းအချက်အလက်များ',
    'Latest posts from the clinic': 'ဆေးခန်း၏ နောက်ဆုံး ပို့စ်များ',
    'No posts yet': 'ပို့စ် မရှိသေးပါ',
    'Medical Summary': 'ဆေးမှတ်တမ်း အကျဉ်းချုပ်',
    'Vaccines': 'ကာကွယ်ဆေးများ',
    'Treatments': 'ကုသမှုများ',
    'Records': 'မှတ်တမ်းများ',
    'Account': 'အကောင့်',
    'Account Setting': 'အကောင့် ဆက်တင်များ',
    'Staff Profile': 'ဝန်ထမ်း ကိုယ်ရေးအချက်အလက်',
    'Clinic Assistant': 'ဆေးခန်း အကူအညီပေးသူ',
    'Saved Addresses': 'သိမ်းဆည်းထားသော လိပ်စာများ',
    'Notification Settings': 'အကြောင်းကြားချက် ဆက်တင်များ',
    'Change Password': 'စကားဝှက် ပြောင်းရန်',
    'Help & Support': 'အကူအညီနှင့် ပံ့ပိုးမှု',
    'Log Out': 'အကောင့်ထွက်ရန်',
    'Edit Profile': 'ကိုယ်ရေးအချက်အလက် ပြင်ဆင်ရန်',
    'Quick Actions': 'အမြန်လုပ်ဆောင်ချက်များ',
    'Location': 'တည်နေရာ',
    'Add Pet': 'အိမ်မွေးတိရစ္ဆာန် ထည့်ရန်',
    'Upcoming Appointments': 'လာမည့် ချိန်းဆိုမှုများ',
    'View All': 'အားလုံးကြည့်ရန်',
    'Book Appointment': 'ချိန်းဆိုရန်',
    'Reschedule': 'အချိန်ပြန်ညှိရန်',
    'Remind': 'သတိပေးရန်',
    'Cancel': 'ပယ်ဖျက်ရန်',
    'Clinic Information': 'ဆေးခန်း အချက်အလက်',
    'Categories': 'အမျိုးအစားများ',
    'Open today': 'ယနေ့ ဖွင့်သည်',
    'Doctor Profiles': 'တိရစ္ဆာန်ဆရာဝန်များ',
    'Clinic doctors will appear here once added by the clinic.':
        'ဆေးခန်းမှ ထည့်သွင်းပြီးပါက ဆရာဝန်များကို ဤနေရာတွင် ဖော်ပြပါမည်။',
    'No doctors listed yet': 'ဆရာဝန် မရှိသေးပါ',
    'Book appointment': 'ချိန်းဆိုရန်',
    'Book a visit with the clinic for your pet.':
        'သင့်အိမ်မွေးတိရစ္ဆာန်အတွက် ဆေးခန်းသို့ လာရောက်ရန် ချိန်းဆိုပါ။',
    'Health tips and clinic updates will appear here.':
        'ကျန်းမာရေး အကြံပြုချက်များနှင့် ဆေးခန်းသတင်းများကို ဤနေရာတွင် ဖော်ပြပါမည်။',
    'Today': 'ယနေ့',
    'Tomorrow': 'မနက်ဖြန်',
    'No products found': 'ကုန်ပစ္စည်း မတွေ့ပါ',
    'No product orders yet.': 'ကုန်ပစ္စည်း မှာယူမှု မရှိသေးပါ။',
    'Booking': 'ချိန်းဆိုခြင်း',
    'Queue': 'တန်းစီစာရင်း',
    'Home Visit': 'အိမ်တိုင်ရာရောက် ဝန်ဆောင်မှု',
    'Choose your pet, doctor, date, and preferred time slot.':
        'သင့်အိမ်မွေးတိရစ္ဆာန်၊ ဆရာဝန်၊ ရက်စွဲနှင့် အချိန်ကို ရွေးချယ်ပါ။',
    'Check the current waiting queue before visiting the clinic.':
        'ဆေးခန်းမလာမီ လက်ရှိ တန်းစီစောင့်ဆိုင်းမှုကို စစ်ဆေးပါ။',
    'Request a vet visit at your home for pets who cannot travel easily.':
        'သွားလာရန်ခက်ခဲသော အိမ်မွေးတိရစ္ဆာန်များအတွက် အိမ်တိုင်ရာရောက် ဆရာဝန်ခေါ်ယူပါ။',
    'Consultation, vaccination, surgery, dental care, and lab tests.':
        'ဆွေးနွေးတိုင်ပင်ခြင်း၊ ကာကွယ်ဆေးထိုးခြင်း၊ ခွဲစိတ်ခြင်း၊ သွားနှင့် ဓာတ်ခွဲစစ်ဆေးမှုများ။',
    'Grooming, pet spa, bathing, nail trimming, and boarding care.':
        'အလှပြင်ခြင်း၊ ရေချိုးပေးခြင်း၊ လက်သည်းညှပ်ခြင်းနှင့် ယာယီစောင့်ရှောက်ခြင်း။',
    'Review previous visits, prescriptions, and vaccination records.':
        'ယခင်လာရောက်မှုများ၊ ဆေးညွှန်းများနှင့် ကာကွယ်ဆေးမှတ်တမ်းများကို ကြည့်ရန်။',
    'Quick guidance for bleeding, poisoning, choking, and heat stroke.':
        'သွေးထွက်ခြင်း၊ အဆိပ်မိခြင်း၊ အသက်ရှူကျပ်ခြင်းနှင့် အပူလွန်ကဲခြင်းအတွက် အမြန်လမ်းညွှန်။',
    'Call the clinic or prepare directions for your visit.':
        'ဆေးခန်းသို့ ဖုန်းခေါ်ရန် သို့မဟုတ် လာရောက်ရန် လမ်းညွှန်ရယူပါ။',
    'Medical Services': 'ဆေးကုသမှု ဝန်ဆောင်မှုများ',
    'Pet Care Services': 'အိမ်မွေးတိရစ္ဆာန် စောင့်ရှောက်မှု ဝန်ဆောင်မှုများ',
    'History': 'မှတ်တမ်း',
    'First Aid Info': 'ရှေးဦးသူနာပြု အချက်အလက်',
    'Contact Clinic': 'ဆေးခန်းသို့ ဆက်သွယ်ရန်',
    'Address': 'လိပ်စာ',
    'Phone': 'ဖုန်း',
    'Clinic Hours': 'ဆေးခန်း ဖွင့်ချိန်',
    'Call': 'ဖုန်းခေါ်ရန်',
    'Directions': 'လမ်းညွှန်',
    'Book': 'ချိန်းဆိုရန်',
    'Continue': 'ဆက်လုပ်ရန်',
    'Sort by': 'စီရန်',
    'Add to Cart': 'ဈေးခြင်းထဲ ထည့်ရန်',
    'Buy Now': 'ယခု ဝယ်ရန်',
    'Shopping Cart': 'ဈေးခြင်း',
    'Checkout': 'ငွေရှင်းရန်',
    'Payment': 'ငွေပေးချေမှု',
    'No products available.': 'ကုန်ပစ္စည်း မရှိပါ။',
    'Save Settings': 'ဆက်တင်များ သိမ်းရန်',
    'Profile updated successfully':
        'ကိုယ်ရေးအချက်အလက်ကို အောင်မြင်စွာ ပြင်ဆင်ပြီးပါပြီ',
    // Shared role navigation and dashboards.
    'Dashboard': 'ပင်မစာမျက်နှာ',
    'Management': 'စီမံခန့်ခွဲမှု',
    'Staff': 'ဝန်ထမ်း',
    'Today Total\nAppointments': 'ယနေ့ စုစုပေါင်း ချိန်းဆိုမှုများ',
    'Today Total Appointments': 'ယနေ့ စုစုပေါင်း ချိန်းဆိုမှုများ',
    'Today’s Appointments': 'ယနေ့ ချိန်းဆိုမှုများ',
    'View All Appointments': 'ချိန်းဆိုမှု အားလုံးကြည့်ရန်',
    'Walk in': 'တိုက်ရိုက်လာရောက်မှု',
    'Pets & Owners': 'တိရစ္ဆာန်နှင့် ပိုင်ရှင်များ',
    'Reports': 'အစီရင်ခံစာများ',
    'Appointments starting within 30 minutes':
        'မိနစ် ၃၀ အတွင်း စတင်မည့် ချိန်းဆိုမှုများ',
    'Clinic operations and patient services':
        'ဆေးခန်းလုပ်ငန်းများနှင့် လူနာဝန်ဆောင်မှုများ',
    'Confirm, assign and reschedule': 'အတည်ပြု၊ တာဝန်ခွဲဝေ၊ အချိန်ပြန်ညှိရန်',
    'Manage the live clinic queue': 'ဆေးခန်းတန်းစီစာရင်းကို စီမံရန်',
    'Inventory': 'စာရင်းလက်ကျန်',
    'Stock, alerts and restock requests':
        'လက်ကျန်၊ သတိပေးချက်နှင့် ပြန်လည်ဖြည့်တင်းရန် တောင်းဆိုချက်များ',
    'Point of Sale': 'အရောင်းစနစ်',
    'Sell products and collect payments':
        'ပစ္စည်းရောင်းချပြီး ငွေပေးချေမှု လက်ခံရန်',
    'Billing & Payments': 'ငွေတောင်းခံခြင်းနှင့် ငွေပေးချေမှုများ',
    'Collect cash and reconcile QR sales':
        'ငွေသားလက်ခံပြီး QR အရောင်းစာရင်း ညှိရန်',
    'Medical Records': 'ဆေးမှတ်တမ်းများ',
    'View finalized clinical records': 'အတည်ပြုပြီး ဆေးမှတ်တမ်းများ ကြည့်ရန်',
    'Home Visits': 'အိမ်တိုင်ရာရောက် ဝန်ဆောင်မှုများ',
    'Verify and coordinate visits': 'လာရောက်မှုများ စစ်ဆေးညှိနှိုင်းရန်',
    'Health Posts': 'ကျန်းမာရေး ပို့စ်များ',
    'Review published clinic content':
        'ဆေးခန်းမှ ထုတ်ဝေထားသော အကြောင်းအရာများကို စစ်ဆေးရန်',
    'Up Next': 'နောက်တစ်ဆင့်',
    'No patients waiting': 'စောင့်ဆိုင်းနေသော လူနာမရှိပါ',
    'Today’s active queue is clear.': 'ယနေ့ တန်းစီစောင့်ဆိုင်းမှု မရှိပါ။',
    'Quick Menu': 'အမြန်မီနူး',
    'Write a post': 'ပို့စ်ရေးရန်',
    'Share advice with pet owners':
        'အိမ်မွေးတိရစ္ဆာန် ပိုင်ရှင်များနှင့် အကြံပြုချက် မျှဝေရန်',
    'Manage posts': 'ပို့စ်များ စီမံရန်',
    'Edit, schedule, or archive':
        'ပြင်ဆင်၊ အချိန်ဇယားသတ်မှတ်၊ သို့မဟုတ် သိမ်းဆည်းရန်',
    'New Feeds': 'သတင်းအသစ်များ',
    'View all': 'အားလုံးကြည့်ရန်',
    'Waiting': 'စောင့်ဆိုင်းနေသည်',
    'Completed': 'ပြီးစီးသည်',
    'Publish helpful pet-care advice and it will appear here for owners.':
        'အသုံးဝင်သော အိမ်မွေးတိရစ္ဆာန် စောင့်ရှောက်ရေး အကြံပြုချက်များ ထုတ်ဝေပါ။ ဤနေရာတွင် ဖော်ပြပါမည်။',
    'Write your first post': 'ပထမဆုံး ပို့စ်ရေးပါ',
    'System Overview': 'စနစ် အကျဉ်းချုပ်',
    'Total Users': 'အသုံးပြုသူ စုစုပေါင်း',
    'Doctors': 'ဆရာဝန်များ',
    'Pet Owners': 'အိမ်မွေးတိရစ္ဆာန် ပိုင်ရှင်များ',
    'Today Appts': 'ယနေ့ ချိန်းဆိုမှုများ',
    'In Queue': 'တန်းစီနေသူများ',
    'Pending Approvals': 'အတည်ပြုရန် စောင့်ဆိုင်းနေသည်',
    'Doctor Verifications': 'ဆရာဝန် အတည်ပြုစစ်ဆေးမှုများ',
    'Pending Accounts': 'စောင့်ဆိုင်းနေသော အကောင့်များ',
    'Alerts': 'သတိပေးချက်များ',
    'All clear': 'ပြဿနာမရှိပါ',
    'No stock alerts.': 'လက်ကျန်ပစ္စည်း သတိပေးချက်မရှိပါ။',
    'Low stock': 'လက်ကျန်နည်းနေသည်',
    'Expired items': 'သက်တမ်းကုန်ပစ္စည်းများ',
    'Recent Activity': 'လတ်တလော လုပ်ဆောင်ချက်များ',
    'View all activity': 'လုပ်ဆောင်ချက်အားလုံး ကြည့်ရန်',
    'Users and Roles': 'အသုံးပြုသူများနှင့် အခန်းကဏ္ဍများ',
    'Accounts, roles and status': 'အကောင့်များ၊ အခန်းကဏ္ဍများနှင့် အခြေအနေ',
    'Doctor Verification': 'ဆရာဝန် အတည်ပြုစစ်ဆေးခြင်း',
    'Review applications and licenses':
        'လျှောက်လွှာများနှင့် လိုင်စင်များကို စစ်ဆေးရန်',
    'Audit Logs': 'စစ်ဆေးမှု မှတ်တမ်းများ',
    'Sensitive actions and changes':
        'အရေးကြီး လုပ်ဆောင်ချက်များနှင့် ပြောင်းလဲမှုများ',
    'Operational Reports': 'လုပ်ငန်းဆောင်ရွက်မှု အစီရင်ခံစာများ',
    'Appointments, queue, payments, and services':
        'ချိန်းဆိုမှုများ၊ တန်းစီစာရင်း၊ ငွေပေးချေမှုနှင့် ဝန်ဆောင်မှုများ',
    'Log out?': 'အကောင့်မှ ထွက်မည်လား။',
    'End the system administrator session?':
        'စနစ်စီမံခန့်ခွဲသူ၏ အသုံးပြုမှုကို အဆုံးသတ်မလား။',
    'Back': 'နောက်သို့',
    'Shift': 'အလုပ်ချိန်',
    'Staff attendance': 'ဝန်ထမ်းတက်ရောက်မှု',
    'Staff attendance is not yet tracked.':
        'ဝန်ထမ်းတက်ရောက်မှုကို မှတ်တမ်းမတင်ရသေးပါ။',
    'confirmation call': 'အတည်ပြုဖုန်းခေါ်ဆိုမှု',
    'confirmation calls': 'အတည်ပြုဖုန်းခေါ်ဆိုမှုများ',
    'due': 'ပြုလုပ်ရန်ရှိသည်',
    'Edit profile': 'ကိုယ်ရေးအချက်အလက် ပြင်ဆင်ရန်',
    'Update name, email, phone and photo':
        'အမည်၊ အီးမေးလ်၊ ဖုန်းနှင့် ဓာတ်ပုံ ပြင်ဆင်ရန်',
    'Change password': 'စကားဝှက် ပြောင်းရန်',
    'Update your sign-in password': 'အကောင့်ဝင် စကားဝှက် ပြောင်းရန်',
    'Security': 'လုံခြုံရေး',
    'Two-factor and active sessions':
        'နှစ်ဆင့်အတည်ပြုခြင်းနှင့် အသုံးပြုနေသော စက်များ',
    'Notification settings': 'အကြောင်းကြားချက် ဆက်တင်များ',
    'Choose which alerts you receive': 'လက်ခံမည့် သတိပေးချက်များကို ရွေးချယ်ပါ',
    'This device': 'ဤစက်',
    'Admin ID': 'စီမံခန့်ခွဲသူ ID',
    'Role': 'အခန်းကဏ္ဍ',
    'On': 'ဖွင့်ထားသည်',
    'Off': 'ပိတ်ထားသည်',
  };
}

extension AppLocalizationContext on BuildContext {
  AppLocalization get strings => AppLocalization(Localizations.localeOf(this));
  String tr(String english) => strings.text(english);
}

Future<void> showLanguagePicker(BuildContext context) async {
  final current = LocaleSettings.instance.locale.languageCode;
  final languageCode = await showModalBottomSheet<String>(
    context: context,
    showDragHandle: true,
    builder: (sheetContext) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: current == 'en'
                ? const Icon(Icons.check_rounded)
                : const SizedBox(width: 24),
            title: const Text('English'),
            onTap: () => Navigator.of(sheetContext).pop('en'),
          ),
          ListTile(
            leading: current == 'my'
                ? const Icon(Icons.check_rounded)
                : const SizedBox(width: 24),
            title: const Text('မြန်မာ'),
            onTap: () => Navigator.of(sheetContext).pop('my'),
          ),
          const SizedBox(height: 8),
        ],
      ),
    ),
  );

  if (languageCode != null) {
    await LocaleSettings.instance.setLanguage(languageCode);
  }
}
