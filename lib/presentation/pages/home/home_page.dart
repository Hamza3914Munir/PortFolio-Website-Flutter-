import 'package:flutter/material.dart';
import 'package:nimbus/presentation/pages/home/sections/about_me_section.dart';
import 'package:nimbus/presentation/pages/home/sections/education_section.dart';
import 'package:nimbus/presentation/pages/home/sections/footer_section.dart';
import 'package:nimbus/presentation/pages/home/sections/header_section/header_section.dart';
import 'package:nimbus/presentation/pages/home/sections/nav_section/site_nav_bar.dart';
import 'package:nimbus/presentation/pages/home/sections/projects_section.dart';
import 'package:nimbus/presentation/pages/home/sections/skills_section.dart';
import 'package:nimbus/presentation/pages/home/sections/work_experience_section.dart';
import 'package:nimbus/presentation/widgets/app_drawer.dart';
import 'package:nimbus/presentation/widgets/floating_whatsapp_button.dart';
import 'package:nimbus/presentation/widgets/ui/contact_dialog.dart';
import 'package:nimbus/presentation/widgets/ui/ui_kit.dart';
import 'package:nimbus/values/values.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey();
  final ScrollController _scrollController = ScrollController();
  final GlobalKey _topKey = GlobalKey();

  final List<NavLink> _links = [
    NavLink(StringConst.ABOUT),
    NavLink(StringConst.SKILLS),
    NavLink(StringConst.PROJECTS),
    NavLink(StringConst.WORK_EXPERIENCE),
    NavLink(StringConst.EDUCATION),
    NavLink('Contact'),
  ];

  int _activeIndex = -1;
  bool _scrolled = false;
  bool _showBackToTop = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  /// Highlights the nav link for the section at the top of the screen.
  void _onScroll() {
    final position = _scrollController.position;
    final scrolled = position.pixels > 8;
    // At the very end the footer has its own "Back to top" link, and the
    // floating button would sit on top of it.
    final atFooter = position.pixels > position.maxScrollExtent - 200;
    final showBackToTop = position.pixels > 700 && !atFooter;

    var active = -1;
    for (var i = 0; i < _links.length; i++) {
      final box = _links[i].key.currentContext?.findRenderObject();
      if (box is! RenderBox || !box.attached) continue;
      final top = box.localToGlobal(Offset.zero).dy;
      if (top <= kNavHeight + 160) active = i;
    }
    if (position.pixels >= position.maxScrollExtent - 4) {
      active = _links.length - 1;
    }

    if (active != _activeIndex ||
        scrolled != _scrolled ||
        showBackToTop != _showBackToTop) {
      setState(() {
        _activeIndex = active;
        _scrolled = scrolled;
        _showBackToTop = showBackToTop;
      });
    }
  }

  void _scrollTo(GlobalKey key) {
    final context = key.currentContext;
    if (context == null) return;
    Scrollable.ensureVisible(
      context,
      duration: const Duration(milliseconds: 750),
      curve: Curves.easeInOutCubic,
    );
  }

  void _scrollToTop() {
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 750),
      curve: Curves.easeInOutCubic,
    );
  }

  void _openContact() => showContactDialog(context);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: Colors.white,
      endDrawerEnableOpenDragGesture: false,
      endDrawer: AppDrawer(
        links: _links,
        activeIndex: _activeIndex,
        onLinkTap: (i) => _scrollTo(_links[i].key),
        onLogoTap: _scrollToTop,
        onHireMe: _openContact,
      ),
      body: Stack(
        children: [
          Column(
            children: [
              SiteNavBar(
                links: _links,
                activeIndex: _activeIndex,
                elevated: _scrolled,
                onLinkTap: (i) => _scrollTo(_links[i].key),
                onLogoTap: _scrollToTop,
                onMenuTap: () => _scaffoldKey.currentState?.openEndDrawer(),
                onHireMe: _openContact,
              ),
              Expanded(
                child: SingleChildScrollView(
                  controller: _scrollController,
                  child: Column(
                    children: [
                      HeaderSection(key: _topKey, onHireMe: _openContact),
                      KeyedSubtree(
                        key: _links[0].key,
                        child: const AboutMeSection(),
                      ),
                      KeyedSubtree(
                        key: _links[1].key,
                        child: const SkillsSection(),
                      ),
                      KeyedSubtree(
                        key: _links[2].key,
                        child: const ProjectsSection(),
                      ),
                      KeyedSubtree(
                        key: _links[3].key,
                        child: const WorkExperienceSection(),
                      ),
                      KeyedSubtree(
                        key: _links[4].key,
                        child: const EducationSection(),
                      ),
                      KeyedSubtree(
                        key: _links[5].key,
                        child: FooterSection(
                          onHireMe: _openContact,
                          onBackToTop: _scrollToTop,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Positioned(
            right: context.isMobile ? 16 : 24,
            bottom: context.isMobile ? 16 : 24,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                IgnorePointer(
                  ignoring: !_showBackToTop,
                  child: AnimatedOpacity(
                    opacity: _showBackToTop ? 1 : 0,
                    duration: const Duration(milliseconds: 200),
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 12, right: 6),
                      child: _BackToTopButton(onPressed: _scrollToTop),
                    ),
                  ),
                ),
                const FloatingWhatsAppButton(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BackToTopButton extends StatelessWidget {
  const _BackToTopButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: AppShadow.float,
      ),
      child: IconCircleButton(
        icon: Icons.arrow_upward_rounded,
        tooltip: 'Back to top',
        size: 44,
        onPressed: onPressed,
      ),
    );
  }
}
