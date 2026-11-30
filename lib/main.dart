import 'package:material_ui/material_ui.dart';

void main() => runApp(const MyApp());

const String kAvatarImage = 'images/avatar.png'; // ảnh đại diện
const String kEshopImage = 'images/project_eshop.png'; // ảnh dự án E-Shop
const String kCryptoImage = 'images/project.png'; // ảnh dự án Crypto Vault

// Bảng màu dùng chung
const Color kBackground = Color(0xFFF8FAFC);
const Color kTextDark = Color(0xFF0F172A);
const Color kTextBody = Color(0xFF475569);
const Color kTextGrey = Color(0xFF64748B);
const Color kBorder = Color(0xFFE2E8F0);
const Color kSoftFill = Color(0xFFF1F5F9);
const Color kPrimary = Color(0xFF0284C7);

class SkillModel {
  final String name;
  final IconData icon;
  final Color color; // màu chữ + icon
  final Color background; // màu nền của chip

  const SkillModel({
    required this.name,
    this.icon = Icons.star,
    this.color = Colors.blue,
    this.background = const Color(0xFFE0F2FE),
  });
}

class ProjectModel {
  final String title;
  final String subtitle;
  final String image;

  const ProjectModel({
    required this.title,
    required this.subtitle,
    required this.image,
  });
}

class ContactModel {
  final String title;
  final IconData icon;
  final bool isHeader; // dòng tiêu đề "Contact Information" in đậm

  const ContactModel({
    required this.title,
    this.icon = Icons.info_outline,
    this.isHeader = false,
  });
}

// DANH SÁCH ĐỐI TƯỢNG (List<Model>)
const List<SkillModel> skillList = [
  SkillModel(
    name: 'Flutter',
    icon: Icons.flutter_dash,
    color: Color(0xFF0369A1),
    background: Color(0xFFE0F2FE),
  ),
  SkillModel(
    name: 'Dart',
    icon: Icons.code,
    color: Color(0xFF15803D),
    background: Color(0xFFDCFCE7),
  ),
  SkillModel(
    name: 'Clean Arch',
    icon: Icons.layers,
    color: Color(0xFFBE123C),
    background: Color(0xFFFFE4E6),
  ),
  SkillModel(
    name: 'UI/UX',
    icon: Icons.design_services,
    color: Color(0xFF7E22CE),
    background: Color(0xFFF3E8FF),
  ),
  SkillModel(
    name: 'Firebase',
    icon: Icons.local_fire_department,
    color: Color(0xFFB45309),
    background: Color(0xFFFEF3C7),
  ),
];

const List<ProjectModel> projectList = [
  ProjectModel(
    title: 'E-Shop Flutter',
    subtitle: 'Mobile App • 2026',
    image: kEshopImage,
  ),
  ProjectModel(
    title: 'Crypto Vault',
    subtitle: 'Finance • Clean Arch',
    image: kCryptoImage,
  ),
];

const List<ContactModel> contactList = [
  ContactModel(
    title: 'Contact Information',
    icon: Icons.alternate_email,
    isHeader: true,
  ),
  ContactModel(title: 'alex.rivers@email.com', icon: Icons.email),
  ContactModel(title: '+81 (90) 1234-5678', icon: Icons.phone),
];


//Main
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Profile',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        colorSchemeSeed: kPrimary,
        scaffoldBackgroundColor: kBackground,
      ),
      home: const ProfileScreen(),
    );
  }
}
// MÀN HÌNH PROFILE (khung thiết kế Figma rộng 390px)
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const double pagePadding = 32; // lề trái/phải của toàn màn hình

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(pagePadding, 12, pagePadding, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(child: ProfileHeader()),
              const SizedBox(height: 24),
              const StatsCard(),
              const SizedBox(height: 28),

              // ---------- About Me ----------
              const SectionTitle('About Me'),
              const SizedBox(height: 8),
              const Text(
                'Passionate Lead Mobile Engineer specialized in Flutter, Dart, '
                'and building high-performance cross-platform applications. '
                'Focused on elegant architecture, intuitive UX, and design systems.',
                style: TextStyle(fontSize: 14, height: 1.5, color: kTextBody),
              ),
              const SizedBox(height: 24),

              // ---------- Skills & Expertise ----------
              const SectionTitle('Skills & Expertise'),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8, // khoảng cách ngang giữa các chip
                runSpacing: 10, // khoảng cách giữa 2 hàng chip
                children: skillList
                    .map((skill) => SkillChip(skill: skill))
                    .toList(),
              ),
              const SizedBox(height: 28),
              // ---------- Featured Projects ----------
              const SectionTitle('Featured Projects'),
              const SizedBox(height: 12),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: ProjectCard(project: projectList[0])),
                  const SizedBox(width: 12), // khe hở giữa 2 thẻ
                  Expanded(child: ProjectCard(project: projectList[1])),
                ],
              ),
              const SizedBox(height: 28),

              // ---------- Contact ----------
              const ContactCard(),
            ],
          ),
        ),
      ),
    );
  }
}

// AVATAR + TÊN + CHỨC DANH + VỊ TRÍ
class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  // Bán kính gốc – mọi kích thước viền & huy hiệu đều tính theo biến này
  static const double avatarRadius = 64;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            // Lồng CircleAvatar: vòng ngoài = màu viền, vòng trong chứa ảnh
            const CircleAvatar(
              radius: avatarRadius,
              backgroundColor: kBorder,
              child: CircleAvatar(
                radius: avatarRadius * 0.96,
                backgroundColor: Colors.white,
                child: CircleAvatar(
                  radius: avatarRadius * 0.90,
                  backgroundImage: AssetImage(kAvatarImage),
                ),
              ),
            ),
            // Huy hiệu xác minh ở góc dưới bên phải
            const Positioned(
              bottom: avatarRadius * 0.04, //dùng như thế này để không bị lệch khi thay đổi avatarRadius
              right: avatarRadius * 0.04,
              child: CircleAvatar(
                radius: avatarRadius * 0.19, // viền trắng
                backgroundColor: Colors.white,
                child: CircleAvatar(
                  radius: avatarRadius * 0.15, // nền xanh bên trong
                  backgroundColor: kPrimary,
                  child: Icon(
                    Icons.check,
                    size: avatarRadius * 0.18,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        const Text(
          'Alex Rivers',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: kTextDark,
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'Lead Mobile Engineer',
          style: TextStyle(fontSize: 15, color: kTextGrey),
        ),
        const SizedBox(height: 10),
        // Chip vị trí: Container + BoxDecoration (nền, bo góc, viền)
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: kSoftFill,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: kBorder),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.location_on, size: 14, color: kTextGrey),
              SizedBox(width: 4),
              Text(
                'Tokyo, Japan',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF334155),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// THẺ THỐNG KÊ: 148 Projects | 9 Yrs Experience | 4.9 Rating
class StatsCard extends StatelessWidget {
  const StatsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16), // padding: đệm bên trong
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFEEF2F6)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0F000000),
            blurRadius: 12,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          _buildStat('148', 'Projects'),
          _buildDivider(),
          _buildStat('9 Yrs', 'Experience'),
          _buildDivider(),
          _buildStat('4.9', 'Rating'),
        ],
      ),
    );
  }

  Widget _buildStat(String value, String label) {
    return Expanded(
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: kTextDark,
            ),
          ),
          const SizedBox(height: 2),
          Text(label, style: const TextStyle(fontSize: 12, color: kTextGrey)),
        ],
      ),
    );
  }

  Widget _buildDivider() => Container(width: 1, height: 36, color: kBorder);
}

// TIÊU ĐỀ MỖI MỤC
class SectionTitle extends StatelessWidget {
  final String text;

  const SectionTitle(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 17,
        fontWeight: FontWeight.bold,
        color: kTextDark,
      ),
    );
  }
}

// CHIP KỸ NĂNG
class SkillChip extends StatelessWidget {
  final SkillModel skill;

  const SkillChip({super.key, required this.skill});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: skill.background,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(skill.icon, size: 14, color: skill.color),
          const SizedBox(width: 6),
          Text(
            skill.name,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: skill.color,
            ),
          ),
        ],
      ),
    );
  }
}

// THẺ DỰ ÁN (ảnh + tên + mô tả)
class ProjectCard extends StatelessWidget {
  final ProjectModel project;

  const ProjectCard({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias, // cắt phần ảnh thừa ra ngoài góc bo
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: kBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            project.image,
            height: 80,
            width: double.infinity,
            fit: BoxFit.cover, // lấp đầy khung, không méo ảnh
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  project.title,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: kTextDark,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  project.subtitle,
                  style: const TextStyle(fontSize: 11.5, color: kTextGrey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// THẺ LIÊN HỆ: Card + ListView.builder + ListTile
class ContactCard extends StatelessWidget {
  const ContactCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      color: Colors.white,
      surfaceTintColor: Colors.transparent,
      elevation: 2,
      shadowColor: const Color(0x22000000),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: kBorder),
      ),
      child: ListView.builder(
        shrinkWrap: true, // nằm trong SingleChildScrollView nên co theo nội dung
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.zero,
        itemCount: contactList.length,
        itemBuilder: (context, index) {
          final contact = contactList[index];
          return Column(
            children: [
              if (index > 0)
                const Divider(height: 1, thickness: 1, color: kSoftFill),
              ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 14),
                leading: Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: kSoftFill,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    contact.icon,
                    size: 20,
                    color: const Color(0xFF334155),
                  ),
                ),
                title: Text(
                  contact.title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight:
                        contact.isHeader ? FontWeight.w600 : FontWeight.w400,
                    letterSpacing: 0,
                    color: kTextDark,
                  ),
                ),
                trailing: const Icon(
                  Icons.chevron_right,
                  size: 20,
                  color: kTextGrey,
                ),
                onTap: () {},
              ),
            ],
          );
        },
      ),
    );
  }
}
