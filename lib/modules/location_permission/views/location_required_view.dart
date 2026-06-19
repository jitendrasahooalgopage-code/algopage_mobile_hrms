import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

class LocationRequiredView extends StatelessWidget {
  const LocationRequiredView({super.key});

  @override
  Widget build(BuildContext context) {
    // Premium color palette definitions
    final Color primaryColor = Colors.grey.shade900; // Deep luxury charcoal/slate
    final Color accentRed = const Color(0xFFE53935);   // Sophisticated crimson red
    final Color surfaceColor = Colors.grey.shade50;   // Soft off-white canvas

    return Scaffold(
      backgroundColor: surfaceColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 24.0),
          child: Column(
            children: [
              const Spacer(),

              // Premium Soft Ripple / Radar Effect for Warning State
              Stack(
                alignment: Alignment.center,
                children: [
                  // Outer subtle aura
                  Container(
                    height: 180,
                    width: 180,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: accentRed.withOpacity(0.04),
                    ),
                  ),
                  // Middle aura
                  Container(
                    height: 140,
                    width: 140,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: accentRed.withOpacity(0.08),
                    ),
                  ),
                  // Center Glass-like Container
                  Container(
                    height: 96,
                    width: 96,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: accentRed.withOpacity(0.12),
                          blurRadius: 24,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Icon(
                        Icons.location_off_rounded,
                        size: 40,
                        color: accentRed,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 40),

              // Headline Typography
              Text(
                "Device Location Off",
                style: TextStyle(
                  color: primaryColor,
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.5,
                ),
              ),

              const SizedBox(height: 14),

              // Body copy using specific line-height and softer shade
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Text(
                  "To ensure accurate workspace check-ins, please toggle your system location services back on.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 15,
                    height: 1.5,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),

              const Spacer(),

              // Modern System Informational Tile
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Row(
                  children: [
                    Icon(Icons.tune_rounded, color: Colors.grey.shade700, size: 20),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Text(
                        "We will automatically refresh once your system setting changes.",
                        style: TextStyle(
                          color: Colors.grey.shade700,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Premium Call to Action Button
              SizedBox(
                width: double.infinity,
                height: 56, // Tall, premium touch target
                child: ElevatedButton(
                  onPressed: () async {
                    await Geolocator.openLocationSettings();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.white,
                    elevation: 4,
                    shadowColor: primaryColor.withOpacity(0.3),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Open System Settings",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.2,
                        ),
                      ),
                      SizedBox(width: 8),
                      Icon(Icons.arrow_forward_rounded, size: 18),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}