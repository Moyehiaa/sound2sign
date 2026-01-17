import 'package:flutter/material.dart';
import '../../const.dart';
import '../../widgets/sound_alert_tile.dart';
import '../../widgets/primary_button.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Status Card
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: kSurface,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 16,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: kAccent.withOpacity(0.14),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(Icons.graphic_eq_rounded, color: kAccent),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Listening status",
                        style: TextStyle(
                          fontWeight: FontWeight.w900,
                          color: kText,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "Listening • Last sound: Fire Alarm (2:15 PM)",
                        style: TextStyle(color: kText2),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          const Text(
            "Recent alerts",
            style: TextStyle(fontWeight: FontWeight.w900, color: kText),
          ),
          const SizedBox(height: 10),

          const SoundAlertTile(
            icon: Icons.local_fire_department_rounded,
            title: "Fire Alarm",
            subtitle: "Detected",
            time: "2:15 PM",
            color: kDanger,
          ),
          const SizedBox(height: 10),
          const SoundAlertTile(
            icon: Icons.notifications_active_rounded,
            title: "Doorbell",
            subtitle: "Detected",
            time: "2:10 PM",
            color: Color(0xFF3A7BD5),
          ),

          const SizedBox(height: 18),

          PrimaryButton(
            label: "Start / Pause Listening",
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Listening toggle (demo)")),
              );
            },
          ),

          const SizedBox(height: 18),

          // SOS Hint (UI only)
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: kDanger.withOpacity(0.08),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: kDanger.withOpacity(0.18)),
            ),
            child: const Row(
              children: [
                Icon(Icons.warning_rounded, color: kDanger),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    "SOS is always available for emergencies.",
                    style: TextStyle(color: kText2),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
