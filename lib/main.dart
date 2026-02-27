import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const ChatloopApp());
}

class ChatloopApp extends StatelessWidget {
  const ChatloopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chatloop',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        scaffoldBackgroundColor: AppColors.screenBackground,
        textTheme: GoogleFonts.poppinsTextTheme(),
      ),
      home: const ChatloopHomeScreen(),
    );
  }
}

class ChatloopHomeScreen extends StatefulWidget {
  const ChatloopHomeScreen({super.key});

  @override
  State<ChatloopHomeScreen> createState() => _ChatloopHomeScreenState();
}

class _ChatloopHomeScreenState extends State<ChatloopHomeScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animationController;
  int _selectedTab = 0;

  static const List<StoryItemData> _stories = [
    StoryItemData(name: 'Add Story', isAdd: true),
    StoryItemData(
      name: 'Henry',
      imageUrl: 'https://i.pravatar.cc/150?img=12',
      hasStory: true,
      isVerified: true,
    ),
    StoryItemData(
      name: 'Albert Flores',
      imageUrl: 'https://i.pravatar.cc/150?img=33',
      hasStory: true,
    ),
    StoryItemData(
      name: 'Floyd',
      imageUrl: 'https://i.pravatar.cc/150?img=11',
      hasStory: true,
    ),
    StoryItemData(
      name: 'Miles',
      imageUrl: 'https://i.pravatar.cc/150?img=52',
      hasStory: true,
    ),
  ];

  static const List<ChatTabData> _tabs = [
    ChatTabData(icon: Icons.groups_outlined, label: 'All', count: 3),
    ChatTabData(
      icon: Icons.mark_chat_unread_outlined,
      label: 'Unread Chats',
      count: 3,
    ),
    ChatTabData(icon: Icons.star_outline, label: 'Favourite Chats'),
    ChatTabData(icon: Icons.group_outlined, label: 'Group'),
  ];

  static const List<ChatItemData> _pinnedChats = [
    ChatItemData(
      name: 'Together',
      message: 'Just planted a new sapling today...',
      time: 'Yesterday',
      avatarUrl: 'https://i.pravatar.cc/150?img=25',
      status: ChatStatus.sent,
      isPinned: true,
    ),
    ChatItemData(
      name: 'Seetha',
      message: 'Good morning. How is your day starting...',
      time: 'Just now',
      avatarUrl: 'https://i.pravatar.cc/150?img=45',
      hasUnread: true,
      unreadCount: 1,
      showPresence: true,
      isPinned: true,
    ),
  ];

  static const List<ChatItemData> _allChats = [
    ChatItemData(
      name: 'Esther Howard',
      message: 'Just wrapped up a clean new UI...',
      time: 'Yesterday',
      avatarUrl: 'https://i.pravatar.cc/150?img=47',
      status: ChatStatus.read,
    ),
    ChatItemData(
      name: 'Robert Fox',
      message: 'The new feature looks great!',
      time: '01:04',
      avatarUrl: 'https://i.pravatar.cc/150?img=13',
    ),
    ChatItemData(
      name: 'Alam Khan',
      message: 'Acha kya haal hen',
      time: '05:44',
      avatarUrl: 'https://i.pravatar.cc/150?img=11',
    ),
    ChatItemData(
      name: 'Venice Sen',
      message: 'I live in Italy',
      time: '03:40',
      avatarUrl: 'https://i.pravatar.cc/150?img=19',
    ),
    ChatItemData(
      name: 'Sumaiyya Ahmed',
      message: 'Or sab theek?',
      time: '09:14',
      avatarUrl: 'https://i.pravatar.cc/150?img=10',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFD4E7F4),
              AppColors.screenBackground,
              Color(0xFFF5F9FC),
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      _buildStoriesSection(),
                      const SizedBox(height: 20),
                      _buildTabBar(),
                      const SizedBox(height: 16),
                      _buildPinnedChatsSection(),
                      const SizedBox(height: 16),
                      _buildAllChatsSection(),
                      const SizedBox(height: 100),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          FadeTransition(
            opacity: _animationController,
            child: Text(
              'Chatloop.',
              style: GoogleFonts.poppins(
                fontSize: 26,
                fontWeight: FontWeight.w600,
                color: AppColors.titleText,
                letterSpacing: -0.5,
              ),
            ),
          ),
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primaryBlue.withValues(alpha: 0.15),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () {},
                child: const Icon(
                  Icons.notifications_outlined,
                  color: AppColors.primaryBlue,
                  size: 22,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStoriesSection() {
    final slideAnimation =
        Tween<Offset>(
          begin: const Offset(-0.04, -0.06),
          end: Offset.zero,
        ).animate(
          CurvedAnimation(
            parent: _animationController,
            curve: const Interval(0.45, 1, curve: Curves.easeOut),
          ),
        );

    final fadeAnimation = Tween<double>(begin: 0.4, end: 1).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.5, 1, curve: Curves.easeOut),
      ),
    );

    return SlideTransition(
      position: slideAnimation,
      child: FadeTransition(
        opacity: fadeAnimation,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 20),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [AppColors.accentBlue, AppColors.lightBlue],
            ),
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: AppColors.primaryBlue.withValues(alpha: 0.3),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'All Story',
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.all(6),
                    child: Icon(
                      Icons.more_horiz,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                height: 90,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _stories.length,
                  itemBuilder: (context, index) =>
                      _buildStoryItem(_stories[index]),
                ),
              ),
              const SizedBox(height: 16),
              _buildStorySearchField(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStorySearchField() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: TextField(
        style: GoogleFonts.poppins(fontSize: 14, color: Colors.white),
        decoration: InputDecoration(
          hintText: 'Select or search for recent chats...',
          hintStyle: GoogleFonts.poppins(
            fontSize: 14,
            color: Colors.white.withValues(alpha: 0.7),
          ),
          prefixIcon: const Icon(Icons.search, color: Colors.white, size: 20),
          suffixIcon: Container(
            margin: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.tune, color: Colors.white, size: 18),
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 14,
          ),
        ),
      ),
    );
  }

  Widget _buildStoryItem(StoryItemData story) {
    return Padding(
      padding: const EdgeInsets.only(right: 16),
      child: Column(
        children: [
          Container(
            width: 58,
            height: 58,
            padding: const EdgeInsets.all(2.5),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: story.hasStory && !story.isAdd
                  ? const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Colors.white, Color(0xFFE3F2FD)],
                    )
                  : null,
              color: story.isAdd ? Colors.white.withValues(alpha: 0.3) : null,
            ),
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: story.isAdd
                    ? Colors.white.withValues(alpha: 0.2)
                    : Colors.white,
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.3),
                  width: 2,
                ),
              ),
              child: story.isAdd
                  ? const Icon(Icons.add, color: Colors.white, size: 26)
                  : ClipOval(
                      child: Image.network(
                        story.imageUrl!,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Container(
                            color: Colors.white.withValues(alpha: 0.3),
                            child: const Icon(
                              Icons.person,
                              color: Colors.white,
                            ),
                          );
                        },
                      ),
                    ),
            ),
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                story.name,
                style: GoogleFonts.poppins(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
              if (story.isVerified) ...[
                const SizedBox(width: 2),
                const Icon(Icons.verified, color: Colors.white, size: 12),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: List.generate(_tabs.length, (index) {
            final tab = _tabs[index];
            final isSelected = _selectedTab == index;

            return Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () => setState(() => _selectedTab = index),
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.tabSelected : Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        if (isSelected)
                          BoxShadow(
                            color: AppColors.tabSelected.withValues(alpha: 0.3),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Icon(
                          tab.icon,
                          size: 18,
                          color: isSelected
                              ? Colors.white
                              : AppColors.secondaryText,
                        ),
                        if (tab.count != null) ...[
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppColors.lightBlue
                                  : AppColors.screenBackground,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              '${tab.count}',
                              style: GoogleFonts.poppins(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: isSelected
                                    ? Colors.white
                                    : AppColors.secondaryText,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

  Widget _buildPinnedChatsSection() {
    return _buildChatSection(
      title: 'Pinned Chats',
      count: 12,
      leadingIcon: Icons.push_pin_outlined,
      chats: _pinnedChats,
    );
  }

  Widget _buildAllChatsSection() {
    return _buildChatSection(title: 'All Chats', count: 32, chats: _allChats);
  }

  Widget _buildProfilePage() {
    return Scaffold(
      body: Column(
        children: [
          CircleAvatar(child: Image.network("")),
          Text(
            "Name",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          TextField(),
          Text(
            "Email",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          TextField(),
          Text("Phone Number"),
          TextField(),
          Text("Gender"),
          Row(
            children: [
              Radio(value: "Male"),
              Radio(value: "Female"),
              Radio(value: "Other"),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildChatSection({
    required String title,
    required int count,
    required List<ChatItemData> chats,
    IconData? leadingIcon,
  }) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  if (leadingIcon != null) ...[
                    Icon(leadingIcon, size: 16, color: AppColors.secondaryText),
                    const SizedBox(width: 6),
                  ],
                  Text(
                    title,
                    style: GoogleFonts.poppins(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: AppColors.titleText,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.tabSelected,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      '$count',
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
              const Icon(
                Icons.more_horiz,
                color: AppColors.secondaryText,
                size: 20,
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        ...chats.map(_buildChatItem),
      ],
    );
  }

  Widget _buildChatItem(ChatItemData chat) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryBlue.withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Stack(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.screenBackground,
                    width: 2,
                  ),
                ),
                child: ClipOval(
                  child: Image.network(
                    chat.avatarUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: AppColors.screenBackground,
                        child: const Icon(
                          Icons.person,
                          color: AppColors.secondaryText,
                        ),
                      );
                    },
                  ),
                ),
              ),
              if (chat.showPresence || chat.hasUnread)
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    width: 14,
                    height: 14,
                    decoration: BoxDecoration(
                      color: AppColors.accentBlue,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          Text(
                            chat.name,
                            style: GoogleFonts.poppins(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: AppColors.titleText,
                            ),
                          ),
                          if (chat.isVerified) ...[
                            const SizedBox(width: 4),
                            const Icon(
                              Icons.verified,
                              color: AppColors.accentBlue,
                              size: 14,
                            ),
                          ],
                        ],
                      ),
                    ),
                    Text(
                      chat.time,
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.w400,
                        color: AppColors.mutedText,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        chat.message,
                        style: GoogleFonts.poppins(
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                          color: AppColors.secondaryText,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (chat.hasUnread && chat.unreadCount > 0)
                      _buildUnreadBadge(chat.unreadCount)
                    else if (chat.status == ChatStatus.read)
                      const Icon(
                        Icons.done_all,
                        color: AppColors.accentBlue,
                        size: 16,
                      )
                    else if (chat.status == ChatStatus.sent)
                      const Icon(
                        Icons.done_all,
                        color: AppColors.mutedText,
                        size: 16,
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUnreadBadge(int unreadCount) {
    return Container(
      margin: const EdgeInsets.only(left: 8),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: AppColors.accentBlue,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        '$unreadCount',
        style: GoogleFonts.poppins(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
    );
  }

  Widget _buildBottomNavBar() {
    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryBlue.withValues(alpha: 0.15),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(Icons.phone_outlined),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [AppColors.accentBlue, AppColors.lightBlue],
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: AppColors.accentBlue.withValues(alpha: 0.4),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Row(
              children: [
                const Icon(Icons.chat_bubble, color: Colors.white, size: 20),
                const SizedBox(width: 8),
                Text(
                  'Chats',
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          _buildNavItem(Icons.explore_outlined),
          _buildNavItem(Icons.settings_outlined),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, {bool isActive = false}) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Icon(
            icon,
            color: isActive ? AppColors.accentBlue : AppColors.mutedText,
            size: 24,
          ),
        ),
      ),
    );
  }
}

class AppColors {
  static const Color primaryBlue = Color(0xFF4A9FE8);
  static const Color accentBlue = Color(0xFF4BA3F0);
  static const Color lightBlue = Color(0xFF5BB4FF);
  static const Color screenBackground = Color(0xFFE8F1F8);
  static const Color tabSelected = Color(0xFF3D6D8E);
  static const Color titleText = Color(0xFF1A1A1A);
  static const Color secondaryText = Color(0xFF6B7280);
  static const Color mutedText = Color(0xFF9CA3AF);

  const AppColors._();
}

class StoryItemData {
  final String name;
  final String? imageUrl;
  final bool isAdd;
  final bool hasStory;
  final bool isVerified;

  const StoryItemData({
    required this.name,
    this.imageUrl,
    this.isAdd = false,
    this.hasStory = false,
    this.isVerified = false,
  });
}

class ChatTabData {
  final IconData icon;
  final String label;
  final int? count;

  const ChatTabData({required this.icon, required this.label, this.count});
}

enum ChatStatus { none, sent, read }

class ChatItemData {
  final String name;
  final String message;
  final String time;
  final String avatarUrl;
  final bool hasUnread;
  final int unreadCount;
  final bool isVerified;
  final bool showPresence;
  final bool isPinned;
  final ChatStatus status;

  const ChatItemData({
    required this.name,
    required this.message,
    required this.time,
    required this.avatarUrl,
    this.hasUnread = false,
    this.unreadCount = 0,
    this.isVerified = false,
    this.showPresence = false,
    this.isPinned = false,
    this.status = ChatStatus.none,
  });
}
