import 'package:flutter/material.dart';

class TermsOfServicePage extends StatelessWidget {
  const TermsOfServicePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context),
              const SizedBox(height: 49),
              _buildPageTitle(),
              const SizedBox(height: 49),
              _buildTermsContent(),
              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, top: 20),
      child: GestureDetector(
        onTap: () {
          Navigator.pop(context);
        },
        child: const Icon(
          Icons.arrow_back,
          color: Colors.black,
          size: 30,
        ),
      ),
    );
  }

  Widget _buildPageTitle() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 30),
      child: Text(
        'Terms of service',
        style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w700,
          fontFamily: 'Inter',
        ),
      ),
    );
  }

  Widget _buildTermsContent() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 30),
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: const Color(0x1CD65858),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle('Current Laws for Mobile App Privacy Policies'),
          const SizedBox(height: 12),
          _sectionBody(
            'Several laws globally impact mobile app privacy policies. The GDPR in the EU, the CCPA in California, and various other regional laws mandate clear, concise privacy policies for apps handling personal data. These laws also dictate consent requirements and user rights regarding their data.',
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 20),
            child: Divider(color: Colors.black12, thickness: 1),
          ),
          _sectionTitle('General Data Protection Regulation (GDPR)'),
          const SizedBox(height: 12),
          _sectionBody(
            '•  The GDPR is a comprehensive data protection law that applies to all entities processing the personal data of EU residents, regardless of where the entity is based.\n'
            '•  It mandates clear consent for data collection, gives individuals rights over their data (like access, rectification, and erasure rights), and requires data processors to implement protective measures.\n'
            '•  Non-compliance can result in significant fines, up to 4% of annual global turnover or €20 million, whichever is higher.',
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 20),
            child: Divider(color: Colors.black12, thickness: 1),
          ),
          _sectionTitle('Children’s Online Privacy Protection Act (COPPA)'),
          const SizedBox(height: 12),
          _sectionBody(
            '•  COPPA applies to websites and online services (including mobile apps) that collect information from children under the age of 13.\n'
            '•  It requires obtaining verifiable parental consent before collecting personal information from children, providing a clear privacy policy, and maintaining the confidentiality and security of the information.\n'
            '•  Non-compliance can result in civil penalties.',
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String text) {
    return Text(
      text,
      style: const TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        fontFamily: 'Inter',
        color: Colors.black,
      ),
    );
  }

  Widget _sectionBody(String text) {
    return Text(
      text,
      textAlign: TextAlign.justify,
      style: const TextStyle(
        fontSize: 11,
        fontFamily: 'Inter',
        height: 1.6,
        color: Colors.black87,
        fontWeight: FontWeight.w400,
      ),
    );
  }
}