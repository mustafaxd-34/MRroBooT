class Topic {
  final String year, title, body;
  const Topic(this.year, this.title, this.body);
}

class Section {
  final String name;
  final List<Topic> topics;
  const Section(this.name, this.topics);
}

const servers = <Section>[
  Section('Windows Server عبر السنين', [
    Topic('2003', 'Windows Server 2003', '''نزل: أبريل 2003

أهم المميزات:
• Active Directory أحسن وأسهل في الإدارة
• IIS 6.0 أكتر أماناً
• Volume Shadow Copy للنسخ الاحتياطي
• Group Policy أقوى

نهاية الدعم: 14 يوليو 2015
لو لقيته في شركة فده نظام قديم جداً وخطر أمنياً، لازم يتم ترقيته.'''),
    Topic('2005', 'Windows Server 2003 R2', '''نزل: ديسمبر 2005

إضافات على 2003:
• DFS Replication أحسن
• أدوات إدارة التخزين
• تحسينات للفروع (Branch Offices)

نهاية الدعم: 14 يوليو 2015'''),
    Topic('2008', 'Windows Server 2008', '''نزل: فبراير 2008

أهم المميزات:
• أول ظهور لـ Hyper-V (المحاكاة الافتراضية)
• Server Core: نسخة من غير واجهة رسومية
• IIS 7 و Server Manager
• Read-Only Domain Controller (RODC)
• Network Access Protection

نهاية الدعم: 14 يناير 2020'''),
    Topic('2009', 'Windows Server 2008 R2', '''نزل: أكتوبر 2009

• أول سيرفر 64-bit فقط
• PowerShell 2.0
• DirectAccess و BranchCache
• AD Recycle Bin: ترجع الحاجات المحذوفة من AD
• Hyper-V أحسن مع Live Migration

نهاية الدعم: 14 يناير 2020'''),
    Topic('2012', 'Windows Server 2012', '''نزل: سبتمبر 2012

• Server Manager جديد وإدارة عدة سيرفرات
• Hyper-V 3.0 أقوى
• ReFS و Storage Spaces
• PowerShell 3.0
• Dynamic Access Control

نهاية الدعم: 10 أكتوبر 2023'''),
    Topic('2013', 'Windows Server 2012 R2', '''نزل: أكتوبر 2013

• تحسينات كبيرة في Hyper-V
• Storage Tiering
• Work Folders
• PowerShell 4.0 و DSC

نهاية الدعم: 10 أكتوبر 2023'''),
    Topic('2016', 'Windows Server 2016', '''نزل: أكتوبر 2016

• Nano Server: نسخة خفيفة جداً
• دعم Containers و Docker
• Storage Spaces Direct
• Shielded VMs
• Windows Defender مدمج

الدعم الممتد لحد: 12 يناير 2027'''),
    Topic('2018', 'Windows Server 2019', '''نزل: أكتوبر 2018

• Windows Admin Center: إدارة من المتصفح
• دعم Kubernetes أحسن
• Storage Migration Service
• تحسينات الأمان (Defender ATP)

الدعم الممتد لحد: 9 يناير 2029'''),
    Topic('2021', 'Windows Server 2022', '''نزل: أغسطس 2021

• Secured-core Server
• TLS 1.3 افتراضي
• تكامل أحسن مع Azure Arc
• SMB over QUIC (في Azure Edition)
• أداء أحسن للـ Containers

الدعم الممتد لحد: 14 أكتوبر 2031'''),
    Topic('2024', 'Windows Server 2025', '''نزل: نوفمبر 2024

• Hotpatching: تحديثات من غير Restart (بتحتاج Azure Arc)
• SMB over QUIC متاح في كل الإصدارات
• تحسينات في Active Directory
• أمان وأداء تخزين أعلى

الدعم الممتد لحد: نوفمبر 2034

ملحوظة: اتأكد دايماً من مواعيد الدعم من موقع Microsoft لأنها ممكن تتحدث.'''),
  ]),
  Section('أدوار السيرفر (Roles)', [
    Topic('', 'Active Directory (AD DS)', '''دليل الشركة: بيخزن المستخدمين والأجهزة والصلاحيات.

• Domain Controller (DC): السيرفر اللي عليه AD
• Forest > Domain > OU > Objects
• Group Policy بتطبق إعدادات على كل الأجهزة مرة واحدة
• Kerberos بروتوكول تسجيل الدخول
• بيتعمل أكتر من DC عشان لو واحد وقع'''),
    Topic('', 'DNS و DHCP', '''DNS: يحول الأسماء لعناوين IP. في بيئة AD الـ DNS ضروري جداً، ولو وقع ما حدش هيسجل دخول.

DHCP: يوزع IP تلقائي على الأجهزة.
• Scope: نطاق العناوين
• Reservation: IP ثابت لجهاز معين
• Lease: مدة استخدام الـ IP'''),
    Topic('', 'File / Print / IIS / Hyper-V', '''• File Server: مشاركة الملفات والصلاحيات (NTFS و Share)
• Print Server: إدارة الطابعات
• IIS: سيرفر مواقع الويب من Microsoft
• Hyper-V: تشغيل أكتر من سيرفر افتراضي على جهاز واحد
• WSUS: إدارة تحديثات Windows للشركة'''),
  ]),
  Section('Linux و التخزين و Cloud', [
    Topic('', 'سيرفرات Linux', '''توزيعات شهيرة للسيرفرات:
• Ubuntu Server و Debian
• Red Hat Enterprise Linux (RHEL) و Rocky و AlmaLinux

أوامر أساسية: ls, cd, cat, grep, chmod, systemctl, ssh, df -h, top

بيتاخد في الاتصال عن بعد بـ SSH (بورت 22) و Windows بيستخدم RDP (بورت 3389).'''),
    Topic('', 'RAID: حماية البيانات', '''• RAID 0: سرعة بدون حماية
• RAID 1: نسخة مطابقة (Mirror)
• RAID 5: 3 دسكات على الأقل، بيتحمل فشل دسك واحد
• RAID 6: بيتحمل فشل دسكين
• RAID 10: سرعة وحماية، 4 دسكات

مهم: RAID مش بديل للـ Backup!'''),
    Topic('', 'Virtualization و Cloud', '''• Virtualization: تشغيل عدة أجهزة افتراضية على جهاز واحد (VMware, Hyper-V, Proxmox)
• Cloud: AWS و Microsoft Azure و Google Cloud
• IaaS: سيرفر جاهز، PaaS: منصة، SaaS: برنامج جاهز مثل Microsoft 365

قاعدة Backup 3-2-1: 3 نسخ، على نوعين تخزين مختلفين، ونسخة واحدة خارج المكان.'''),
  ]),
];

const networking = <Section>[
  Section('الأساسيات', [
    Topic('', 'أنواع الشبكات', '''• PAN: شبكة شخصية (بلوتوث)
• LAN: شبكة محلية في مكتب أو بيت
• MAN: شبكة مدينة
• WAN: شبكة واسعة بتربط مدن ودول، والإنترنت أكبر WAN'''),
    Topic('', 'أجهزة الشبكة', '''• Hub: قديم، بيبعت لكل الأجهزة (Layer 1)
• Switch: بيبعت للجهاز المطلوب بس عن طريق MAC (Layer 2)
• Router: بيربط شبكات ببعض عن طريق IP (Layer 3)
• Access Point: بيوفر Wi-Fi
• Firewall: بيفلتر الحركة وبيحمي الشبكة
• Modem: بيوصلك بمزود الإنترنت'''),
    Topic('', 'أشكال الشبكات (Topologies)', '''• Star: كل الأجهزة على Switch (الأشهر)
• Bus: كابل واحد (قديم)
• Ring: دائرة
• Mesh: كل جهاز متوصل بغيره (أمان عالي وتكلفة عالية)
• Hybrid: خليط'''),
    Topic('', 'IPv4 و IPv6', '''IPv4: 32 bit مثل 192.168.1.10 (حوالي 4.3 مليار عنوان وخلصوا تقريباً)
IPv6: 128 bit مثل 2001:db8::1 (عدد ضخم جداً)

عناوين خاصة (Private):
• 10.0.0.0/8
• 172.16.0.0/12
• 192.168.0.0/16

APIPA: 169.254.x.x يعني الجهاز ماخدش IP من DHCP.
Loopback: 127.0.0.1 هو جهازك نفسه.'''),
    Topic('', 'ورقة غش Subnetting', '''/24 = 255.255.255.0 = 254 جهاز
/25 = 255.255.255.128 = 126 جهاز
/26 = 255.255.255.192 = 62 جهاز
/27 = 255.255.255.224 = 30 جهاز
/28 = 255.255.255.240 = 14 جهاز
/29 = 255.255.255.248 = 6 أجهزة
/30 = 255.255.255.252 = 2 جهاز

القانون: عدد الأجهزة = 2 أس (عدد بتات الـ Host) ناقص 2.'''),
  ]),
  Section('Wi-Fi عبر السنين', [
    Topic('', 'معايير Wi-Fi', '''• 802.11b (1999): 11 Mbps على 2.4GHz
• 802.11a (1999): 54 Mbps على 5GHz
• 802.11g (2003): 54 Mbps على 2.4GHz
• 802.11n / Wi-Fi 4 (2009): حتى 600 Mbps
• 802.11ac / Wi-Fi 5 (2014): عدة Gbps نظرياً على 5GHz
• 802.11ax / Wi-Fi 6 (2019): حتى 9.6 Gbps، وكفاءة أعلى مع أجهزة كتير
• Wi-Fi 6E (2020): بيضيف نطاق 6GHz
• 802.11be / Wi-Fi 7 (2024): سرعات نظرية حتى 46 Gbps

2.4GHz: مدى أبعد وسرعة أقل. 5GHz: أسرع ومدى أقل.'''),
  ]),
  Section('الكابلات', [
    Topic('', 'كابلات Ethernet', '''• Cat5e: 1 Gbps لحد 100 متر
• Cat6: 1 Gbps لحد 100 متر، و10 Gbps لحد 55 متر
• Cat6a: 10 Gbps لحد 100 متر
• Cat8: 25 و40 Gbps لمسافات قصيرة (داتا سنتر)

أقصى طول لكابل Ethernet نحاس: 100 متر.
التوصيل: T568B هو الأشهر.

الفايبر:
• Single-mode: مسافات طويلة جداً
• Multi-mode: مسافات قصيرة'''),
  ]),
  Section('Ports و البروتوكولات', [
    Topic('', 'أشهر الـ Ports', '''20/21 FTP
22 SSH
23 Telnet (غير آمن)
25 SMTP
53 DNS
67/68 DHCP
80 HTTP
110 POP3
143 IMAP
443 HTTPS
445 SMB
3389 RDP'''),
    Topic('', 'TCP و UDP', '''TCP: موثوق، بيتأكد إن البيانات وصلت (Handshake ثلاثي). للويب والإيميل والملفات.
UDP: أسرع وبدون تأكيد. للمكالمات والفيديو والألعاب و DNS.'''),
  ]),
  Section('أمن الشبكات', [
    Topic('', 'أساسيات الحماية', '''• Firewall: يسمح ويمنع حركة حسب قواعد
• VPN: نفق مشفر آمن عبر الإنترنت
• Segmentation: تقسيم الشبكة بـ VLAN
• MFA: تحقق بخطوتين
• تحديث الأنظمة باستمرار
• استخدام WPA3 أو WPA2 للـ Wi-Fi'''),
    Topic('', 'أشهر الهجمات', '''• Phishing: رسائل مزيفة لسرقة البيانات
• DDoS: إغراق الخدمة بطلبات كتير
• Man-in-the-Middle: التجسس على الاتصال
• Ransomware: تشفير ملفاتك وطلب فدية
• Brute Force: تجريب باسوردات كتير

الحل دايماً: وعي + تحديثات + Backup.'''),
  ]),
];

const certs = <Section>[
  Section('الخريطة', [
    Topic('', 'خريطة الشهادات (من الصفر للاحتراف)', '''🟢 مبتدئ (Help Desk):
• CompTIA A+ : هاردوير وويندوز وحل المشاكل
• Google IT Support / Microsoft Fundamentals (مثل MS-900)

🟡 شبكات:
• CompTIA Network+
• Cisco CCNA ← الأهم للشبكات

🟠 سيرفرات:
• Microsoft Windows Server Administrator Associate
• Azure AZ-900 ثم AZ-104

🔴 أمن:
• CompTIA Security+ ← البداية
• eJPT / PNPT / CEH ← اختبار اختراق للمبتدئين
• OSCP ← متقدم وعملي
• CISSP ← للإدارة بعد خبرة

الترتيب المقترح: A+ ← Network+ ← CCNA ← Security+ ← تخصص (سيرفرات أو أمن).

⚠️ الأكواد والأسعار والمواعيد بتتغير. اتأكد دايماً من موقع الجهة المانحة قبل الحجز.'''),
  ]),
  Section('Cisco', [
    Topic('', 'CCNA 200-301', '''حسب موقع Cisco وقت كتابة التطبيق:
• امتحان واحد: 200-301
• المدة: 120 دقيقة
• التكلفة: حوالي 300 دولار (اتأكد من الموقع)
• مفيش شروط مسبقة
• الصلاحية: 3 سنين

📅 تحديث مهم:
• النسخة v1.1: آخر يوم امتحان 2 فبراير 2027
• النسخة v2.0: بتبدأ 3 فبراير 2027 (نفس الكود 200-301)

📚 مجالات v1.1 الست:
1. Network Fundamentals
2. Network Access (VLAN, STP, Wi-Fi)
3. IP Connectivity (Routing, OSPF) ← أكبر وزن 25%
4. IP Services (NAT, DHCP, NTP...)
5. Security Fundamentals
6. Automation and Programmability

🧪 المذاكرة: ذاكر بالعملي على Cisco Packet Tracer. خطة 8-12 أسبوع مناسبة.
💡 المهارات اللي بتتعلمها بتنفع في النسخة الجديدة كمان.'''),
    Topic('', 'خطة مذاكرة CCNA في 12 أسبوع', '''الأسابيع 1-2: OSI و IP و Subnetting (اتمرن يومياً)
الأسبوع 3: Switching و VLAN و Trunk
الأسبوع 4: STP و EtherChannel
الأسبوع 5: Routing Static
الأسابيع 6-7: OSPF
الأسبوع 8: NAT و ACL
الأسبوع 9: IP Services و IPv6
الأسبوع 10: الأمان والـ Wi-Fi
الأسبوع 11: الأتمتة و APIs
الأسبوع 12: امتحانات تجريبية بالوقت ومراجعة الأخطاء

✅ احجز الامتحان لما تنجح في التجريبي باستمرار.'''),
  ]),
  Section('Microsoft', [
    Topic('', 'MCSA راح فين؟', '''MCSA (Microsoft Certified Solutions Associate) كانت أشهر شهادة سيرفرات (2008/2012/2016).

📌 Microsoft اتخلت عنها في 2021 وبدلتها بشهادات تعتمد على الوظيفة (Role-Based).

البدائل الحالية:
• Microsoft 365 Fundamentals (MS-900)
• Azure Fundamentals (AZ-900)
• Security Fundamentals (SC-900)
• Azure Administrator (AZ-104)
• Endpoint Administrator (MD-102)
• Identity and Access Administrator (SC-300)
• Windows Server Administrator Associate للسيرفرات

لو لقيت كورسات بتقول MCSA، دي معلومات قديمة، بس المحتوى مفيد جداً للفهم.'''),
    Topic('', 'Windows Server Administrator Associate', '''حسب معلومات Microsoft وقت الكتابة:
• الشهادة كانت اسمها Windows Server Hybrid Administrator Associate وبتتطلب امتحانين: AZ-800 و AZ-801
• Microsoft بتحدث الشهادة وبتغير اسمها لـ Windows Server Administrator Associate
• امتحان واحد جديد (AZ-802) بيحل محل AZ-800 و AZ-801
• الامتحانين القدام اتوقفوا في 30 سبتمبر 2026

يقيس مهارات: AD DS, DNS, DHCP, التخزين، الأمان، التوافر العالي، التعافي من الكوارث، الترحيل، والمراقبة في بيئات On-Prem وHybrid.

⚠️ اتأكد من تفاصيل الامتحان الجديد وموعد توفره بلغتك من learn.microsoft.com.'''),
  ]),
  Section('CompTIA', [
    Topic('', 'A+ و Network+ و Security+', '''CompTIA شهادات محايدة (مش مرتبطة بشركة):

• A+ : امتحانين (Core 1 و Core 2). الأكواد الحالية 220-1201 و 220-1202 (النسخة V15) حسب CompTIA
• Network+ : N10-009. امتحان واحد، شبكات بشكل عام
• Security+ : SY0-701 (ممكن تظهر نسخة أحدث، اتأكد)

أنسب لـ: بداية الشغل في الدعم الفني والأمن، وبتتطلب غالباً في الوظايف الحكومية والكبيرة.
صلاحية الشهادة: 3 سنين وبتتجدد بتعليم مستمر.
مدة الامتحان: حوالي 90 دقيقة وحتى 90 سؤال (أسئلة اختيار وأسئلة عملية).

⚠️ الأسعار بتختلف حسب الدولة، اتأكد من موقع CompTIA.'''),
  ]),
  Section('الأمن و Red Team', [
    Topic('', 'شهادات اختبار الاختراق', '''مرتبة من الأسهل:
• eJPT (INE): عملية للمبتدئين
• PNPT (TCM Security): عملية وفيها تقرير
• CompTIA PenTest+ : مختلطة
• CEH (EC-Council): معروفة في الوظايف، نظرية أكتر
• OSCP (OffSec): عملية وصعبة ومحترمة جداً
• CRTO و OSEP: متقدمة للـ Red Team والـ Active Directory

ملحوظة: الشهادة مش بديل للمهارة. ابني معمل منزلي و Portfolio.'''),
    Topic('', 'شهادات الدفاع و SOC', '''• Security+ : الأساس
• CompTIA CySA+ : تحليل أمني
• BTL1 : عملية للـ Blue Team
• Microsoft SC-200 : Security Operations Analyst
• Splunk Core Certified User/Power User
• GIAC (GSEC, GCIH) : غالية لكن قوية
• CISSP : إدارة الأمن بعد 5 سنين خبرة تقريباً'''),
  ]),
  Section('نصائح', [
    Topic('', 'إزاي تذاكر وتنجح من أول مرة؟', '''1. حمّل Exam Objectives من الموقع الرسمي، هي خريطتك
2. ذاكر بنظام: فيديو ← قراءة ← تطبيق عملي ← أسئلة
3. الـ Lab أهم من الحفظ (Packet Tracer, Hyper-V, VirtualBox)
4. حل امتحانات تجريبية بالوقت
5. راجع أخطاءك واكتبها في ملف
6. نم كويس قبل الامتحان
7. اقرأ السؤال كامل، واستبعد الإجابات الغلط
8. ما تعتمدش على Braindumps (بتضرك وبتخالف شروط الامتحان)

💡 كل درس في MrRoboot ليه أسئلة. استخدم "تدريب عشوائي" كل يوم.'''),
  ]),
];
