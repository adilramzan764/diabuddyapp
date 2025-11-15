import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../const/AppColors.dart';

class TermsConditionsScreen extends StatefulWidget {
  const TermsConditionsScreen({Key? key}) : super(key: key);

  @override
  State<TermsConditionsScreen> createState() => _TermsConditionsScreenState();
}

class _TermsConditionsScreenState extends State<TermsConditionsScreen> {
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

  void _copyToClipboard(String text, String label) {
    Clipboard.setData(ClipboardData(text: text));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$label copied to clipboard'),
        backgroundColor: AppColors.success,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
      ),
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
          'Terms & Conditions',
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

              // Section 1: Acceptance of Terms
              _buildSection(
                number: '1',
                title: 'Acceptance of Terms',
                icon: Icons.check_circle_outline,
                children: [
                  _buildParagraph(
                    'By downloading, accessing, or using this app, you agree to follow these Terms & Conditions. If you do not agree, please discontinue use of the app.',
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Section 2: Use of the App
              _buildSection(
                number: '2',
                title: 'Use of the App',
                icon: Icons.phonelink_setup_rounded,
                children: [
                  _buildSubSection(
                    content: 'You agree to use the app only for:',
                    items: [
                      'Legal purposes',
                      'Personal and non-commercial use',
                      'Activities that do not violate any laws or regulations',
                    ],
                    isPositive: true,
                  ),
                  const SizedBox(height: 16),
                  _buildSubSection(
                    content: 'You must not:',
                    items: [
                      'Modify, copy, or distribute app content',
                      'Attempt to hack, reverse engineer, or disrupt the app',
                      'Use the app to upload harmful, abusive, or illegal content',
                    ],
                    isPositive: false,
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Section 3: User Accounts
              _buildSection(
                number: '3',
                title: 'User Accounts',
                icon: Icons.account_circle_outlined,
                children: [
                  _buildParagraph(
                    'If the app requires you to create an account:',
                  ),
                  const SizedBox(height: 12),
                  _buildSubSection(
                    items: [
                      'You are responsible for keeping your login information secure',
                      'You must provide accurate and up-to-date information',
                      'You must notify us immediately if you suspect unauthorized access',
                    ],
                  ),
                  const SizedBox(height: 12),
                  _buildHighlightBox(
                    'We reserve the right to suspend or terminate accounts that violate our policies.',
                    AppColors.warning,
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Section 4: Intellectual Property
              _buildSection(
                number: '4',
                title: 'Intellectual Property',
                icon: Icons.copyright_outlined,
                children: [
                  _buildParagraph(
                    'All content, logos, design, text, and features within the app are owned by us or our licensors. You may not reuse or reproduce any part of the app without permission.',
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Section 5: Third-Party Services
              _buildSection(
                number: '5',
                title: 'Third-Party Services',
                icon: Icons.extension_outlined,
                children: [
                  _buildSubSection(
                    content: 'The app may use third-party services such as:',
                    items: [
                      'Analytics tools',
                      'Advertisements',
                      'Cloud storage',
                      'Authentication services',
                    ],
                  ),
                  const SizedBox(height: 12),
                  _buildParagraph(
                    'These services have their own terms and privacy policies. We are not responsible for their content or practices.',
                    style: const TextStyle(
                      fontSize: 13,
                      color: AppColors.mediumGrey,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Section 6: Limitation of Liability
              _buildSection(
                number: '6',
                title: 'Limitation of Liability',
                icon: Icons.warning_amber_outlined,
                children: [
                  _buildSubSection(
                    content: 'We are not responsible for:',
                    items: [
                      'Any damages or losses caused by the use of the app',
                      'Inaccurate information',
                      'Service interruptions',
                      'Unauthorized access by third parties',
                    ],
                  ),
                  const SizedBox(height: 12),
                  _buildHighlightBox(
                    'You use the app at your own risk.',
                    AppColors.error,
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Section 7: Changes to the App
              _buildSection(
                number: '7',
                title: 'Changes to the App',
                icon: Icons.update_rounded,
                children: [
                  _buildParagraph(
                    'We may update, improve, or remove features at any time without notice. We may also modify these Terms & Conditions when necessary.',
                  ),
                  const SizedBox(height: 12),
                  _buildHighlightBox(
                    'Continued use of the app means you accept the updated terms.',
                    AppColors.primaryNavy,
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Section 8: Termination
              _buildSection(
                number: '8',
                title: 'Termination',
                icon: Icons.cancel_outlined,
                children: [
                  _buildSubSection(
                    content: 'We may suspend or terminate your access to the app if:',
                    items: [
                      'You violate these terms',
                      'You misuse features',
                      'You engage in harmful or illegal activity',
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Section 9: Governing Law
              _buildSection(
                number: '9',
                title: 'Governing Law',
                icon: Icons.gavel_rounded,
                children: [
                  _buildParagraph(
                    'These Terms & Conditions are governed by applicable local laws. Any disputes will be handled according to legal guidelines in your region.',
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Section 10: Contact Us
              _buildSection(
                number: '10',
                title: 'Contact Us',
                icon: Icons.contact_support_outlined,
                children: [
                  _buildParagraph(
                    'If you have any questions about these Terms & Conditions, please contact us at:',
                  ),
                  const SizedBox(height: 16),
                  _buildContactInfo(),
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
          Icons.description_rounded,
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
            'Terms & Conditions',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryNavy,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Welcome to our app. By using our application, you agree to the terms outlined below. Please read them carefully before using the app.',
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

  Widget _buildParagraph(String text, {TextStyle? style}) {
    return Text(
      text,
      style: style ??
          const TextStyle(
            fontSize: 14,
            color: AppColors.darkGrey,
            height: 1.6,
          ),
    );
  }

  Widget _buildSubSection({
    String? content,
    List<String>? items,
    bool? isPositive,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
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
                  child: Icon(
                    isPositive == true
                        ? Icons.check_circle
                        : isPositive == false
                        ? Icons.cancel
                        : Icons.circle,
                    size: isPositive != null ? 16 : 6,
                    color: isPositive == true
                        ? AppColors.success
                        : isPositive == false
                        ? AppColors.error
                        : AppColors.primarySkyBlue,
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
                color: color == AppColors.primaryNavy ? color : AppColors.darkGrey,
                fontWeight: FontWeight.w600,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactInfo() {
    return Column(
      children: [
        _buildContactCard(
          icon: Icons.email_outlined,
          label: 'Email',
          value: 'yourappsupport@email.com',
          onTap: () => _copyToClipboard('yourappsupport@email.com', 'Email'),
        ),
        const SizedBox(height: 12),
        _buildContactCard(
          icon: Icons.phone_outlined,
          label: 'Phone',
          value: '+000-000-0000',
          onTap: () => _copyToClipboard('+000-000-0000', 'Phone number'),
        ),
      ],
    );
  }

  Widget _buildContactCard({
    required IconData icon,
    required String label,
    required String value,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.lightBlue,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: AppColors.primarySkyBlue.withOpacity(0.3),
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.primaryNavy.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, color: AppColors.primaryNavy, size: 20),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.mediumGrey,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 14,
                      color: AppColors.primaryNavy,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.content_copy_rounded,
              color: AppColors.primaryNavy,
              size: 18,
            ),
          ],
        ),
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