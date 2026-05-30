import 'dart:ui';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:get/get.dart';
import 'package:bisht_ji_solution/app/controllers/contact_controller.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:bisht_ji_solution/app/routes/app_pages.dart';
import 'package:bisht_ji_solution/app/core/theme/app_theme.dart';
import 'package:bisht_ji_solution/widgets/futuristic_background.dart';
import 'package:bisht_ji_solution/widgets/footer.dart';
import 'package:google_fonts/google_fonts.dart';

class ContactView extends GetView<ContactController> {
  ContactView({super.key});

  final _formKey = GlobalKey<FormBuilderState>();

  @override
  Widget build(BuildContext context) {
    return FuturisticBackground(
      child: SingleChildScrollView(
        child: Column(
          children: [
            // Futuristic Hero Header for Contact
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 60, vertical: 120),
              decoration: const BoxDecoration(
                color: Colors.transparent,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(25),
                    decoration: BoxDecoration(
                      color: AppTheme.primaryColor.withOpacity(0.1),
                      shape: BoxShape.circle,
                      border: Border.all(color: AppTheme.primaryColor.withOpacity(0.3), width: 1),
                    ),
                    child: const Icon(Icons.support_agent_rounded, size: 60, color: AppTheme.primaryColor),
                  ).animate().scale(duration: 500.ms, curve: Curves.easeOutBack),
                  const SizedBox(height: 30),
                  Text(
                    'CONTACT US',
                    style: GoogleFonts.orbitron(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 48, letterSpacing: 2),
                  ).animate().fadeIn().slideY(),
                  const SizedBox(height: 20),
                  Container(
                    constraints: const BoxConstraints(maxWidth: 800),
                    child: Text(
                      "We'd love to hear from you! Reach out to us for any inquiries or to start your next big project.",
                      style: GoogleFonts.outfit(color: Colors.white70, fontSize: 20),
                      textAlign: TextAlign.center,
                    ),
                  ).animate().fadeIn(delay: 200.ms),
                ],
              ),
            ),
            
            const SizedBox(height: 50),
            
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 60),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Contact Form
                  Expanded(flex: 3, child: _buildContactFormSection(context)),
                  const SizedBox(width: 60),
                  // Contact Info & Map
                  Expanded(flex: 2, child: _buildInfoAndMapSection(context)),
                ],
              ),
            ),
            const SizedBox(height: 150),
            const Footer(),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoAndMapSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildContactInfoSection(context),
        const SizedBox(height: 50),
        _buildMapSection(context),
      ]
          .animate(interval: 200.ms)
          .fadeIn(duration: 500.ms)
          .slideX(begin: 0.2),
    );
  }

  Widget _buildContactInfoSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _AnimatedContactTile(
          icon: Icons.location_on_rounded,
          title: 'Our Location',
          value: 'Dehradun, Uttarakhand, India',
          onTap: () => launchUrl(Uri.parse('https://maps.google.com/?q=Dehradun,Uttarakhand')),
          index: 0,
        ),
        const SizedBox(height: 20),
        _AnimatedContactTile(
          icon: Icons.phone_rounded,
          title: 'Call Us',
          value: '+91 8865825709',
          onTap: () => launchUrl(Uri.parse('tel:+918865825709')),
          index: 1,
        ),
        const SizedBox(height: 20),
        _AnimatedContactTile(
          icon: Icons.email_rounded,
          title: 'Email Us',
          value: 'kaushalsinghbisht44@gmail.com',
          onTap: () => launchUrl(Uri.parse('mailto:kaushalsinghbisht44@gmail.com')),
          index: 2,
        ),
        const SizedBox(height: 20),
        _AnimatedContactTile(
          icon: Icons.access_time_rounded,
          title: 'Working Hours',
          value: 'Mon-Fri: 9AM - 6PM\nSat: 10AM - 2PM',
          onTap: null,
          index: 3,
        ),
      ],
    );
  }

  Widget _buildMapSection(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white10, width: 2),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: SizedBox(
          height: 400,
          child: kIsWeb 
            ? Stack(
                children: [
                  Image.asset(
                    'assets/images/portfolio/portfolio_bg_placeholder.jpg',
                    width: double.infinity,
                    height: 400,
                    fit: BoxFit.cover,
                  ),
                  Container(
                    color: Colors.black.withOpacity(0.6),
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.map_rounded, color: AppTheme.primaryColor, size: 60),
                          const SizedBox(height: 20),
                          Text(
                            'DEHRADUN, INDIA',
                            style: GoogleFonts.orbitron(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
                          ),
                          const SizedBox(height: 30),
                          ElevatedButton.icon(
                            onPressed: () => launchUrl(Uri.parse('https://maps.google.com/?q=Dehradun,Uttarakhand')),
                            icon: const Icon(Icons.open_in_new_rounded),
                            label: const Text('VIEW ON GOOGLE MAPS'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppTheme.primaryColor,
                              foregroundColor: Colors.black,
                              padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              )
            : GoogleMap(
                initialCameraPosition: const CameraPosition(
                  target: LatLng(30.3165, 78.0322),
                  zoom: 12,
                ),
                markers: {
                  const Marker(
                    markerId: MarkerId('office'),
                    position: LatLng(30.3165, 78.0322),
                    infoWindow: InfoWindow(title: 'Bisht Ji Solution'),
                  ),
                },
              ),
        ),
      ),
    );
  }

  Widget _buildContactFormSection(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(60),
      decoration: BoxDecoration(
        color: AppTheme.darkSurfaceColor.withOpacity(0.4),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white.withOpacity(0.05)),
      ),
      child: FormBuilder(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'SEND US A MESSAGE',
              style: GoogleFonts.orbitron(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 24),
            ),
            const SizedBox(height: 15),
            Text('We will get back to you as soon as possible.', style: GoogleFonts.outfit(color: Colors.white70)),
            const SizedBox(height: 40),
            Row(
              children: [
                Expanded(
                  child: _buildTextField('name', 'Your Name', Icons.person_outline),
                ),
                const SizedBox(width: 25),
                Expanded(
                  child: _buildTextField(
                    'email', 'Email Address', Icons.email_outlined,
                    validators: FormBuilderValidators.compose([FormBuilderValidators.required(), FormBuilderValidators.email()])
                  ),
                ),
              ],
            ),
            const SizedBox(height: 25),
            FormBuilderDropdown(
              name: 'subject',
              decoration: InputDecoration(
                labelText: 'Subject',
                filled: true,
                fillColor: Colors.white.withOpacity(0.05),
                prefixIcon: const Icon(Icons.subject_rounded, color: Colors.white70),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
                enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
                focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide(color: AppTheme.primaryColor)),
                labelStyle: const TextStyle(color: Colors.white70),
              ),
              items: const [
                DropdownMenuItem(value: 'General Inquiry', child: Text('General Inquiry')),
                DropdownMenuItem(value: 'Service Inquiry', child: Text('Service Inquiry')),
                DropdownMenuItem(value: 'Partnership', child: Text('Partnership')),
                DropdownMenuItem(value: 'Careers', child: Text('Careers')),
              ],
              validator: FormBuilderValidators.required(),
            ),
            const SizedBox(height: 25),
            FormBuilderTextField(
              name: 'message',
              decoration: InputDecoration(
                labelText: 'Your Message',
                alignLabelWithHint: true,
                filled: true,
                fillColor: Colors.white.withOpacity(0.05),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
                enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
                focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide(color: AppTheme.primaryColor)),
                labelStyle: const TextStyle(color: Colors.white70),
              ),
              maxLines: 8,
              validator: FormBuilderValidators.required(),
            ),
            const SizedBox(height: 30),
            FormBuilderCheckbox(
              name: 'agree',
              title: RichText(
                text: TextSpan(
                  text: 'I agree to the ',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.blueGrey),
                  children: [
                    TextSpan(
                      text: 'Privacy Policy',
                      style: TextStyle(
                        color: AppTheme.accentColor,
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.underline,
                      ),
                      recognizer: TapGestureRecognizer()..onTap = () => Get.toNamed(Routes.privacy),
                    ),
                  ],
                ),
              ),
              validator: FormBuilderValidators.equal(true, errorText: 'You must agree to the terms'),
              activeColor: AppTheme.accentColor,
            ),
            const SizedBox(height: 40),
            MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(
                onTap: () {
                  if (_formKey.currentState?.saveAndValidate() ?? false) {
                    controller.submitForm(_formKey.currentState!.value);
                  }
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(colors: [AppTheme.primaryColor, AppTheme.primaryLightColor]),
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(color: AppTheme.primaryColor.withOpacity(0.4), blurRadius: 15, offset: const Offset(0, 5))
                    ]
                  ),
                  child: const Center(
                    child: Text('Send Message', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn().slideX(begin: -0.2);
  }

  Widget _buildTextField(String name, String label, IconData icon, {String? Function(String?)? validators}) {
    return FormBuilderTextField(
      name: name,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.white70),
        filled: true,
        fillColor: Colors.white.withOpacity(0.05),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide.none),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(15), borderSide: BorderSide(color: AppTheme.primaryColor)),
        labelStyle: const TextStyle(color: Colors.white70),
      ),
      validator: validators ?? FormBuilderValidators.required(),
    );
  }
}

class _AnimatedContactTile extends StatefulWidget {
  final IconData icon;
  final String title;
  final String value;
  final VoidCallback? onTap;
  final int index;

  const _AnimatedContactTile({
    required this.icon,
    required this.title,
    required this.value,
    this.onTap,
    required this.index
  });

  @override
  State<_AnimatedContactTile> createState() => _AnimatedContactTileState();
}

class _AnimatedContactTileState extends State<_AnimatedContactTile> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      cursor: widget.onTap != null ? SystemMouseCursors.click : SystemMouseCursors.basic,
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutBack,
          padding: const EdgeInsets.all(25),
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.001)
            ..scale(isHovered ? 1.02 : 1.0)
            ..translate(isHovered ? 5.0 : 0.0, 0.0),
          decoration: BoxDecoration(
            color: AppTheme.darkSurfaceColor.withOpacity(0.5),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: isHovered ? AppTheme.primaryColor.withOpacity(0.5) : Colors.white10),
          ),
          child: Row(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: isHovered ? AppTheme.primaryColor : AppTheme.primaryLightColor.withOpacity(0.15),
                  shape: BoxShape.circle,
                  boxShadow: [
                    if (isHovered)
                      BoxShadow(color: AppTheme.primaryColor.withOpacity(0.4), blurRadius: 10, offset: const Offset(0, 5))
                  ]
                ),
                child: Icon(widget.icon, color: isHovered ? Colors.white : AppTheme.primaryColor, size: 28),
              ),
              const SizedBox(width: 25),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(widget.title, style: GoogleFonts.orbitron(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 16)),
                    const SizedBox(height: 8),
                    Text(widget.value, style: GoogleFonts.outfit(color: AppTheme.primaryColor, fontWeight: FontWeight.w500)),
                  ],
                ),
              ),
              if (widget.onTap != null)
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  child: Icon(Icons.arrow_forward_ios_rounded, color: isHovered ? AppTheme.accentColor : Colors.grey.withOpacity(0.3), size: 16),
                ).animate(target: isHovered ? 1 : 0).moveX(begin: 0, end: 5),
            ],
          ),
        ),
      ),
    );
  }
}