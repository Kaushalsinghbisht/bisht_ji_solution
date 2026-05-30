import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:bisht_ji_solution/app/core/theme/app_theme.dart';
import 'package:get/get.dart';
import 'package:bisht_ji_solution/app/controllers/dashboard_controller.dart';

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 60),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        border: Border(
          top: BorderSide(color: AppTheme.primaryColor.withOpacity(0.2), width: 1),
        ),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Brand Section
              Expanded(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.token_rounded, color: AppTheme.primaryColor, size: 30),
                        const SizedBox(width: 10),
                        Text(
                          'BISHT JI SOLUTION',
                          style: GoogleFonts.orbitron(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 2,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 25),
                    Text(
                      'Architecting the future of digital excellence and Recruitment strategy.',
                      style: GoogleFonts.outfit(
                        color: Colors.white70,
                        fontSize: 16,
                        height: 1.6,
                      ),
                    ),
                    const SizedBox(height: 30),
                    Row(
                      children: [
                        _buildSocialIcon(context, Icons.facebook),
                        _buildSocialIcon(context, Icons.link),
                        _buildSocialIcon(context, Icons.camera_alt),
                        _buildSocialIcon(context, Icons.alternate_email),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 60),
              // Links Sections
              _buildFooterLinkColumn(context, 'SERVICES', [
                'Mobile Development',
                'Web Solutions',
                'Digital Marketing',
                'Recruitment'
              ]),
              _buildFooterLinkColumn(context, 'COMPANY', [
                'About Us',
                'Our Portfolio',
                'Insights / Blog',
                'Careers'
              ]),
              _buildFooterLinkColumn(context, 'LEGAL', [
                'Privacy Policy',
                'Terms of Service',
                'Security',
                'Cookie Policy'
              ]),
            ],
          ),
          const SizedBox(height: 80),
          const Divider(color: Colors.white10),
          const SizedBox(height: 40),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '© 2026 Bisht Ji Solution. All Rights Reserved.',
                style: GoogleFonts.outfit(color: Colors.white30, fontSize: 14),
              ),
              Row(
                children: [
                  Text('MADE WITH ', style: GoogleFonts.orbitron(color: Colors.white30, fontSize: 10)),
                  const Icon(Icons.favorite, color: AppTheme.accentColor, size: 14),
                  Text(' FOR THE FUTURE', style: GoogleFonts.orbitron(color: Colors.white30, fontSize: 10)),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFooterLinkColumn(BuildContext context, String title, List<String> links) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.orbitron(
              color: AppTheme.primaryColor,
              fontSize: 14,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 25),
          ...links.map((link) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: MouseRegion(
              cursor: SystemMouseCursors.click,
            child: GestureDetector(
              onTap: () {
                final DashboardController dashboard = Get.find();
                if (link == 'Mobile Development') dashboard.changeTabIndex(1);
                else if (link == 'Web Solutions') dashboard.changeTabIndex(1);
                else if (link == 'Digital Marketing') dashboard.changeTabIndex(1);
                else if (link == 'Recruitment') dashboard.changeTabIndex(1);
                else if (link == 'About Us') dashboard.changeTabIndex(3);
                else if (link == 'Our Portfolio') dashboard.changeTabIndex(2);
                else if (link == 'Insights / Blog') dashboard.changeTabIndex(4);
                else if (link == 'Careers') dashboard.changeTabIndex(1); // Redirect to recruitment/services
              },
              child: Text(
                link,
                style: GoogleFonts.outfit(
                  color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.6),
                  fontSize: 15,
                ),
              ),
            ),
            ),
          )),
        ],
      ),
    );
  }

  Widget _buildSocialIcon(BuildContext context, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(right: 15),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Theme.of(context).primaryColor.withOpacity(0.1),
        shape: BoxShape.circle,
        border: Border.all(color: Theme.of(context).dividerColor.withOpacity(0.1)),
      ),
      child: Icon(icon, color: Theme.of(context).primaryColor, size: 18),
    );
  }
}
