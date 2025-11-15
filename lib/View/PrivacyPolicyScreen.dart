import 'package:flutter/material.dart';
import '../const/AppColors.dart';

class PrivacyPolicyScreen extends StatefulWidget {
  const PrivacyPolicyScreen({Key? key}) : super(key: key);

  @override
  State<PrivacyPolicyScreen> createState() => _PrivacyPolicyScreenState();
}

class _PrivacyPolicyScreenState extends State<PrivacyPolicyScreen> {
  final ScrollController _scrollController = ScrollController();
  bool _showScrollToTop = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      if (_scrollController.offset > 300 && !_showScrollToTop) {
        setState(() => _showScrollToTop = true);
      } else if (_scrollController.offset <= 300 && _showScrollToTop) {
        setState(() => _showScrollToTop = false);
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToTop() {
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGrey,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.primaryNavy,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Privacy Policy',
          style: TextStyle(
            color: AppColors.white,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          ListView(
            controller: _scrollController,
            padding: const EdgeInsets.all(20),
            children: [
              // Header Icon
              _buildHeaderIcon(),

              const SizedBox(height: 24),

              // Introduction
              _buildIntroduction(),

              const SizedBox(height: 24),

              // Section 1: Information We Collect
              _buildSection(
                number: '1',
                title: 'Information We Collect',
                icon: Icons.info_outline_rounded,
                children: [
                  _buildSubSection(
                    title: 'a. Personal Information',
                    content: 'Information you provide voluntarily, such as:',
                    items: [
                      'Name',
                      'Email address',
                      'Phone number',
                      'Account details',
                    ],
                  ),
                  const SizedBox(height: 16),
                  _buildSubSection(
                    title: 'b. Non-Personal Information',
                    content: 'Automatically collected data such as:',
                    items: [
                      'Device type',
                      'Operating system',
                      'App performance data',
                      'Usage statistics',
                    ],
                  ),
                  const SizedBox(height: 16),
                  _buildSubSection(
                    title: 'c. Permissions',
                    content: 'Depending on the features you use, the app may request access to:',
                    items: [
                      'Storage',
                      'Camera',
                      'Microphone',
                      'Location',
                    ],
                    footer: 'You may allow or deny these permissions.',
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Section 2: How We Use Your Information
              _buildSection(
                number: '2',
                title: 'How We Use Your Information',
                icon: Icons.verified_user_outlined,
                children: [
                  _buildSubSection(
                    content: 'Your information may be used to:',
                    items: [
                      'Improve app performance and user experience',
                      'Provide core app features',
                      'Personalize content or settings',
                      'Communicate updates or important notifications',
                      'Maintain security and prevent misuse',
                    ],
                  ),
                  const SizedBox(height: 12),
                  _buildHighlightBox(
                    'We do not sell or rent your personal data to any third party.',
                    AppColors.success,
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Section 3: Data Storage & Security
              _buildSection(
                number: '3',
                title: 'Data Storage & Security',
                icon: Icons.lock_outline_rounded,
                children: [
                  _buildSubSection(
                    content: 'We take reasonable measures to protect your data from:',
                    items: [
                      'Unauthorized access',
                      'Data loss',
                      'Misuse',
                    ],
                  ),
                  const SizedBox(height: 12),
                  _buildHighlightBox(
                    'However, no method of transmission or storage is 100% secure.',
                    AppColors.warning,
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Section 4: Third-Party Services
              _buildSection(
                number: '4',
                title: 'Third-Party Services',
                icon: Icons.share_outlined,
                children: [
                  _buildSubSection(
                    content: 'Our app may use third-party tools such as:',
                    items: [
                      'Analytics services',
                      'Cloud storage services',
                      'Authentication providers',
                    ],
                    footer: 'These services have their own privacy policies, and we recommend reviewing them.',
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Section 5: Children's Privacy
              _buildSection(
                number: '5',
                title: 'Children\'s Privacy',
                icon: Icons.child_care_outlined,
                children: [
                  _buildSubSection(
                    content: 'We do not knowingly collect personal information from children under the age of 13. If such information is discovered, it will be deleted immediately.',
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Section 6: Your Rights
              _buildSection(
                number: '6',
                title: 'Your Rights',
                icon: Icons.gavel_rounded,
                children: [
                  _buildSubSection(
                    content: 'You may:',
                    items: [
                      'Access your data',
                      'Request deletion',
                      'Update or correct your information',
                      'Withdraw permissions at any time',
                    ],
                    footer: 'You can manage permissions directly from your device settings.',
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Section 7: Changes to This Policy
              _buildSection(
                number: '7',
                title: 'Changes to This Policy',
                icon: Icons.update_rounded,
                children: [
                  _buildSubSection(
                    content: 'We may update this Privacy Policy from time to time. Changes will be posted within the app.',
                  ),
                ],
              ),

              const SizedBox(height: 32),

              // Last Updated
              _buildLastUpdated(),

              const SizedBox(height: 20),
            ],
          ),

          // Scroll to Top Button
          if (_showScrollToTop)
            Positioned(
              right: 20,
              bottom: 20,
              child: FloatingActionButton(
                onPressed: _scrollToTop,
                backgroundColor: AppColors.primaryNavy,
                child: const Icon(Icons.arrow_upward, color: AppColors.white),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildHeaderIcon() {
    return Center(
      child: Container(
        width: 100,
        height: 100,
        decoration: BoxDecoration(
          gradient: AppColors.primaryGradient,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: AppColors.primaryNavy.withOpacity(0.3),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: const Icon(
          Icons.privacy_tip_rounded,
          size: 50,
          color: AppColors.white,
        ),
      ),
    );
  }

  Widget _buildIntroduction() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.lightBlue,
            AppColors.softSkyBlue.withOpacity(0.3),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.primarySkyBlue.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          const Text(
            'Privacy Policy',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryNavy,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'We respect your privacy and are committed to protecting your personal information. This Privacy Policy explains how our app collects, uses, and safeguards your data.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: AppColors.darkGrey,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection({
    required String number,
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.darkGrey.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section Header
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.primaryNavy,
                  AppColors.primaryNavy.withOpacity(0.8),
                ],
              ),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: Text(
                      number,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.white,
                    ),
                  ),
                ),
                Icon(icon, color: AppColors.white, size: 24),
              ],
            ),
          ),

          // Section Content
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: children,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSubSection({
    String? title,
    String? content,
    List<String>? items,
    String? footer,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title != null) ...[
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: AppColors.primaryNavy,
            ),
          ),
          const SizedBox(height: 8),
        ],
        if (content != null) ...[
          Text(
            content,
            style: const TextStyle(
              fontSize: 14,
              color: AppColors.darkGrey,
              height: 1.6,
            ),
          ),
          if (items != null) const SizedBox(height: 8),
        ],
        if (items != null)
          ...items.map((item) => Padding(
            padding: const EdgeInsets.only(left: 16, bottom: 6),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  margin: const EdgeInsets.only(top: 8),
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: AppColors.primarySkyBlue,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    item,
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppColors.darkGrey,
                      height: 1.6,
                    ),
                  ),
                ),
              ],
            ),
          )),
        if (footer != null) ...[
          const SizedBox(height: 8),
          Text(
            footer,
            style: TextStyle(
              fontSize: 13,
              color: AppColors.mediumGrey,
              fontStyle: FontStyle.italic,
              height: 1.5,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildHighlightBox(String text, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: color.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Icon(
            Icons.info_outline_rounded,
            color: color,
            size: 20,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 13,
                color: AppColors.darkGrey,
                fontWeight: FontWeight.w600,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLastUpdated() {
    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.lightBlue,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: AppColors.primarySkyBlue.withOpacity(0.3),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(
              Icons.calendar_today_rounded,
              color: AppColors.primaryNavy,
              size: 16,
            ),
            SizedBox(width: 8),
            Text(
              'Last Updated: November 2024',
              style: TextStyle(
                fontSize: 13,
                color: AppColors.primaryNavy,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}