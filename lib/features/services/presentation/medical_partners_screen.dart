// ═══════════════════════════════════════════════════════════════════
// FILE:     medical_partners_screen.dart
// LAYER:    presentation
// PURPOSE:  Searchable list of 15 mock partner clinics/hospitals
//           with name, address, phone, and specialty chips.
//
// PLAIN ENGLISH:
//   Shows a search bar at the top filtering by name or specialty.
//   Each partner card has name, address, tappable phone number
//   (via url_launcher tel:), and specialty chips.
//
// WHO CREATES ME:
//   GoRouter at /services/medical.
//
// WHO USES ME:
//   Services hub's "Medical Partners" tile navigates here.
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_spacing.dart';
import 'package:sensei/core/widgets/idh_app_bar.dart';
import 'package:sensei/core/widgets/idh_card.dart';
import 'package:sensei/core/widgets/idh_chip.dart';
import 'package:sensei/core/widgets/idh_text_field.dart';

/// Medical Partners screen — searchable clinic/hospital list.
class MedicalPartnersScreen extends StatefulWidget {
  const MedicalPartnersScreen({super.key});

  @override
  State<MedicalPartnersScreen> createState() => _MedicalPartnersScreenState();
}

class _MedicalPartnersScreenState extends State<MedicalPartnersScreen> {
  String _query = '';

  List<_MedicalPartner> get _filtered {
    if (_query.isEmpty) return _partners;
    final q = _query.toLowerCase();
    return _partners.where((p) {
      return p.name.toLowerCase().contains(q) ||
          p.specialties.any((s) => s.toLowerCase().contains(q));
    }).toList();
  }

  Future<void> _callNumber(String number) async {
    final uri = Uri.parse('tel:$number');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not dial $number')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final results = _filtered;

    return Scaffold(
      appBar: const IdhAppBar.surface(title: 'Medical Partners'),
      body: Column(
        children: [
          // ─── Search bar ───────────────────────────────────────
          Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: IdhTextField(
              hint: 'Search by name or specialty...',
              prefixIcon: Icons.search,
              onChanged: (v) => setState(() => _query = v),
            ),
          ),

          // ─── Results count ────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                '${results.length} partner${results.length == 1 ? '' : 's'} found',
                style: Theme.of(context)
                    .textTheme
                    .labelSmall
                    ?.copyWith(color: AppColors.textMuted),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),

          // ─── Partner list ─────────────────────────────────────
          Expanded(
            child: results.isEmpty
                ? Center(
                    child: Text(
                      'No partners match your search',
                      style: Theme.of(context)
                          .textTheme
                          .bodyLarge
                          ?.copyWith(color: AppColors.textMuted),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.only(bottom: AppSpacing.huge),
                    itemCount: results.length,
                    itemBuilder: (context, index) {
                      final partner = results[index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.lg,
                          vertical: AppSpacing.xs,
                        ),
                        child: IdhCard(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Name
                              Text(
                                partner.name,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium,
                              ),
                              const SizedBox(height: AppSpacing.xs),

                              // Address
                              Row(
                                children: [
                                  const Icon(Icons.location_on,
                                      size: 14,
                                      color: AppColors.textMuted),
                                  const SizedBox(width: AppSpacing.xs),
                                  Expanded(
                                    child: Text(
                                      partner.address,
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(
                                              color:
                                                  AppColors.textSecondary),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: AppSpacing.xs),

                              // Phone (tappable)
                              GestureDetector(
                                onTap: () => _callNumber(partner.phone),
                                child: Row(
                                  children: [
                                    const Icon(Icons.phone,
                                        size: 14,
                                        color: AppColors.brandCrimson),
                                    const SizedBox(width: AppSpacing.xs),
                                    Text(
                                      partner.phone,
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(
                                            color: AppColors.brandCrimson,
                                            fontWeight: FontWeight.w600,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: AppSpacing.md),

                              // Specialty chips
                              Wrap(
                                spacing: AppSpacing.sm,
                                runSpacing: AppSpacing.xs,
                                children: partner.specialties
                                    .map((s) => IdhChip(label: s))
                                    .toList(),
                              ),
                            ],
                          ),
                        ),
                      ).animate().fadeIn(
                            duration: 350.ms,
                            delay: (60 * index).ms,
                          );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

// ── Mock partner data ───────────────────────────────────────────

class _MedicalPartner {
  const _MedicalPartner({
    required this.name,
    required this.address,
    required this.phone,
    required this.specialties,
  });
  final String name;
  final String address;
  final String phone;
  final List<String> specialties;
}

const _partners = [
  _MedicalPartner(
    name: 'Al-Salam International Hospital',
    address: 'Corniche El Nil, Maadi, Cairo',
    phone: '+20-2-2524-0250',
    specialties: ['General', 'Cardiology', 'Orthopedics'],
  ),
  _MedicalPartner(
    name: 'Dar El Fouad Hospital',
    address: '6th of October City, Giza',
    phone: '+20-2-3835-6030',
    specialties: ['Oncology', 'Neurology', 'Surgery'],
  ),
  _MedicalPartner(
    name: 'Cleopatra Hospital',
    address: 'Heliopolis, Cairo',
    phone: '+20-2-2414-3931',
    specialties: ['General', 'Pediatrics', 'Dermatology'],
  ),
  _MedicalPartner(
    name: 'El-Gouna Hospital',
    address: 'El Gouna, Red Sea',
    phone: '+20-65-358-0011',
    specialties: ['Emergency', 'Orthopedics'],
  ),
  _MedicalPartner(
    name: 'Nile Badrawi Hospital',
    address: 'Maadi, Cairo',
    phone: '+20-2-2524-0022',
    specialties: ['Cardiology', 'Urology', 'ENT'],
  ),
  _MedicalPartner(
    name: 'Saudi German Hospital',
    address: 'New Cairo, Cairo',
    phone: '+20-2-2686-4200',
    specialties: ['Surgery', 'Obstetrics', 'Gastroenterology'],
  ),
  _MedicalPartner(
    name: 'Alexandria University Hospital',
    address: 'Smouha, Alexandria',
    phone: '+20-3-429-0360',
    specialties: ['General', 'Neurology', 'Ophthalmology'],
  ),
  _MedicalPartner(
    name: 'Mansoura Specialized Hospital',
    address: 'El-Gomhuria St, Mansoura',
    phone: '+20-50-222-6000',
    specialties: ['Urology', 'Nephrology', 'Oncology'],
  ),
  _MedicalPartner(
    name: 'Ain Shams Specialized Hospital',
    address: 'Abbassia, Cairo',
    phone: '+20-2-2685-4010',
    specialties: ['Pediatrics', 'Hematology', 'General'],
  ),
  _MedicalPartner(
    name: 'Dr. Magdi Yacoub Heart Centre',
    address: 'Aswan',
    phone: '+20-97-241-4111',
    specialties: ['Cardiology', 'Cardiac Surgery'],
  ),
  _MedicalPartner(
    name: 'Global Care Hospital',
    address: '6th of October City, Giza',
    phone: '+20-2-3837-1100',
    specialties: ['Orthopedics', 'Physiotherapy', 'Sports Medicine'],
  ),
  _MedicalPartner(
    name: 'Tanta University Hospital',
    address: 'El-Geish St, Tanta',
    phone: '+20-40-334-7000',
    specialties: ['General', 'ENT', 'Dermatology'],
  ),
  _MedicalPartner(
    name: 'Zagazig General Hospital',
    address: 'Zagazig, Sharqia',
    phone: '+20-55-236-5100',
    specialties: ['General', 'Surgery', 'Obstetrics'],
  ),
  _MedicalPartner(
    name: 'Ismailia Medical Complex',
    address: 'El-Gomhuria St, Ismailia',
    phone: '+20-64-339-2000',
    specialties: ['General', 'Pediatrics', 'Ophthalmology'],
  ),
  _MedicalPartner(
    name: 'Sohag Teaching Hospital',
    address: 'Sohag City, Sohag',
    phone: '+20-93-460-1200',
    specialties: ['General', 'Urology', 'Cardiology'],
  ),
];
