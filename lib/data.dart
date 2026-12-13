class Q {
  final String q;
  final List<String> o;
  final int a;
  const Q(this.q, this.o, this.a);
}

class Lesson {
  final String title, body;
  final List<Q> qs;
  const Lesson(this.title, this.body, this.qs);
}

class Level {
  final String name, emoji, job;
  final List<Lesson> ls;
  const Level(this.name, this.emoji, this.job, this.ls);
}

const levels = <Level>[
  Level('المستوى 1: أساسيات Help Desk', '🎧', 'تقدر تشتغل Help Desk Level 1 (مبتدئ)', [
    Lesson('إيه هو الـ Help Desk؟',
        'الـ Help Desk هو أول نقطة اتصال للموظفين لما يقابلهم مشكلة تقنية: كمبيوتر مش بيفتح، إنترنت واقف، باسورد اتنسى.\n\nشغلك:\n• تسمع المشكلة كويس\n• تسأل أسئلة توضح الموضوع\n• تحلها لو بسيطة، أو تحولها للمستوى الأعلى (Level 2)\n\nالمستويات: Level 1 مشاكل بسيطة، Level 2 مشاكل أعمق، Level 3 مهندسين متخصصين.\n\nأهم مهارة: الصبر والتواصل الكويس، مش بس المعلومات.',
        [Q('أول شخص بيستقبل مشكلة الموظف هو؟', ['مدير الشركة', 'الـ Help Desk', 'مهندس الشبكات'], 1),
         Q('لو المشكلة أعقد من قدرتك تعمل إيه؟', ['تتجاهلها', 'تحولها لمستوى أعلى', 'تقفل التذكرة'], 1)]),
    Lesson('التذاكر (Tickets) والتعامل مع العميل',
        'كل مشكلة بتتسجل في تذكرة (Ticket) فيها: اسم الموظف، وصف المشكلة، الأولوية، والحل.\n\nخطوات التعامل:\n1. رحّب وسمّع الموظف إنك فاهمه\n2. اسأل: إيه اللي حصل؟ امتى بدأت؟ في حاجة اتغيرت؟\n3. جرّب الحل وقوله بتعمل إيه\n4. اتأكد إنها اتحلت\n5. سجّل الحل واقفل التذكرة\n\nأدوات شهيرة: Jira Service Management, Freshdesk, ServiceNow.',
        [Q('ليه بنسجل كل مشكلة في Ticket؟', ['عشان نتابع ونوثق الحل', 'عشان نزعّل الموظف', 'مش مهم'], 0),
         Q('بعد ما تحل المشكلة لازم؟', ['تمشي علطول', 'تتأكد إنها اتحلت وتقفل التذكرة', 'تبدأ مشكلة تانية من غير تسجيل'], 1)]),
    Lesson('أشهر مشاكل الكمبيوتر وحلولها',
        'أول حل في IT: أعد التشغيل (Restart) — بيحل نسبة كبيرة من المشاكل.\n\n• الجهاز بطيء: افتح Task Manager وشوف مين مستهلك الرام\n• مفيش إنترنت: اتأكد من الكابل أو الواي فاي، وجرب ipconfig\n• الطابعة مش شغالة: اتأكد من الكابل والـ Driver وإنها Online\n• نسي الباسورد: Reset من Active Directory\n\nقاعدة ذهبية: ابدأ بالأسهل الأول، وغيّر حاجة واحدة كل مرة.',
        [Q('أسهل وأول حل لمشاكل كتير هو؟', ['تغيير الويندوز', 'Restart', 'شراء جهاز جديد'], 1),
         Q('الجهاز بطيء، تفتح إيه؟', ['Task Manager', 'Paint', 'Calculator'], 0)]),
  ]),
  Level('المستوى 2: Windows و Active Directory', '🪟', 'تقدر تشتغل Desktop Support / Help Desk Level 2', [
    Lesson('أساسيات Windows',
        'لازم تعرف:\n• Task Manager (Ctrl+Shift+Esc): العمليات والأداء\n• Device Manager: الأجهزة والـ Drivers\n• Control Panel / Settings\n• Event Viewer: سجل الأخطاء\n• Services: خدمات النظام\n\nومهم: Safe Mode لما الويندوز مش بيفتح عادي.',
        [Q('فين تشوف الـ Drivers؟', ['Device Manager', 'Paint', 'Notepad'], 0),
         Q('سجل الأخطاء في Windows اسمه؟', ['Event Viewer', 'Task Bar', 'Start Menu'], 0)]),
    Lesson('Active Directory والصلاحيات',
        'الـ Active Directory (AD) بيخزن مستخدمين الشركة وأجهزتها في مكان واحد.\n\n• User: حساب الموظف\n• Group: مجموعة مستخدمين بصلاحيات واحدة\n• OU: تنظيم المستخدمين في أقسام\n• Domain: النطاق الكبير للشركة\n\nأشهر طلب: Reset Password و Unlock Account.\nدايماً اتأكد من هوية الموظف قبل ما تغير أي حاجة!',
        [Q('AD بيستخدم في؟', ['إدارة المستخدمين والأجهزة', 'تعديل الصور', 'تشغيل الألعاب'], 0),
         Q('قبل Reset Password لازم؟', ['تتأكد من هوية الموظف', 'تعمل Format', 'تفصل النت'], 0)]),
  ]),
  Level('المستوى 3: أساسيات الشبكات', '🌐', 'تقدر تشتغل Network Support / Junior Network Admin', [
    Lesson('IP و DNS و DHCP',
        '• IP Address: عنوان الجهاز في الشبكة (مثلاً 192.168.1.10)\n• DHCP: بيدي الأجهزة IP أوتوماتيك\n• DNS: بيحول اسم الموقع (google.com) لـ IP\n• Gateway: البوابة اللي بتوصلك بالإنترنت\n• Subnet Mask: بتحدد حجم الشبكة\n\nلو النت واقف والـ IP بيبدأ بـ 169.254 يبقى الـ DHCP مش شغال!',
        [Q('مين بيحول اسم الموقع لـ IP؟', ['DHCP', 'DNS', 'Router'], 1),
         Q('مين بيدي IP أوتوماتيك؟', ['DHCP', 'DNS', 'Printer'], 0)]),
    Lesson('نموذج OSI',
        'نموذج OSI بيشرح إزاي البيانات بتتنقل في 7 طبقات:\n7 Application\n6 Presentation\n5 Session\n4 Transport (TCP/UDP)\n3 Network (IP, Router)\n2 Data Link (MAC, Switch)\n1 Physical (الكابلات)\n\nحيلة للحفظ: لو في مشكلة، ابدأ من الطبقة 1 (الكابل) وطلّع لفوق.',
        [Q('الـ Router شغال في أي طبقة؟', ['Layer 3', 'Layer 1', 'Layer 7'], 0),
         Q('الكابلات تبع أي طبقة؟', ['Physical', 'Transport', 'Application'], 0)]),
    Lesson('أوامر الشبكة',
        'افتح CMD واستخدم:\n• ipconfig: يعرض الـ IP\n• ping 8.8.8.8: يختبر الاتصال بالإنترنت\n• ping google.com: يختبر الـ DNS كمان\n• tracert google.com: يوريك المسار\n• nslookup: يسأل الـ DNS\n\nلو ping 8.8.8.8 شغال وping google.com لا، المشكلة في DNS.',
        [Q('أمر عرض الـ IP؟', ['ipconfig', 'format', 'shutdown'], 0),
         Q('ping 8.8.8.8 شغال وgoogle.com لا، المشكلة؟', ['DNS', 'الكابل', 'الشاشة'], 0)]),
  ]),
  Level('المستوى 4: مهندس شبكات (CCNA)', '🛰️', 'تقدر تشتغل Network Engineer مبتدئ', [
    Lesson('Switch و Router و VLAN',
        '• Switch: بيوصل الأجهزة جوه نفس الشبكة (Layer 2)\n• Router: بيوصل شبكات ببعض (Layer 3)\n• VLAN: بيقسم الشبكة منطقياً (مثلاً قسم المحاسبة منفصل عن الاستقبال)\n• Trunk: خط واحد بيحمل أكتر من VLAN\n\nأداة تتدرب بيها مجاناً: Cisco Packet Tracer.',
        [Q('VLAN بيستخدم في؟', ['تقسيم الشبكة منطقياً', 'شحن الموبايل', 'طباعة'], 0),
         Q('أداة تدريب مجانية من Cisco؟', ['Packet Tracer', 'Photoshop', 'Word'], 0)]),
    Lesson('Routing والـ Subnetting',
        'الـ Subnetting يعني تقسيم شبكة كبيرة لشبكات أصغر.\nمثال: 192.168.1.0/24 يعني 254 جهاز.\n/25 = 126 جهاز، /26 = 62 جهاز.\n\nالـ Routing: إزاي الراوتر يختار الطريق. Static (يدوي) أو Dynamic (OSPF, RIP).\n\nالخطوة الجاية: شهادة CCNA.',
        [Q('/24 تدي كام جهاز تقريباً؟', ['254', '10', '1000'], 0),
         Q('OSPF نوعه؟', ['Dynamic Routing', 'Printer', 'Browser'], 0)]),
  ]),
];

const path = ['Help Desk', 'Desktop Support', 'SysAdmin', 'Network Engineer', 'Senior / Cloud'];

