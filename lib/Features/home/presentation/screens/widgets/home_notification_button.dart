import 'package:chamsou/Features/notifications/presentation/screens/notifications_screen.dart';
import 'package:flutter/material.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';

class HomeNotificationButton extends StatelessWidget {
  const HomeNotificationButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: 40,
          width: 40,
          decoration: BoxDecoration(
            color: context.onPrimary.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(12),
          ),
          child: IconButton(
            icon: const Icon(Icons.notifications_none_rounded),
            color: context.onPrimary,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return NotificationsScreen();
                  },
                ),
              );
            },
            iconSize: 22,
          ),
        ),
        Positioned(
          top: 6,
          right: 6,
          child: Container(
            height: 8,
            width: 8,
            decoration: const BoxDecoration(
              color: Colors.redAccent,
              shape: BoxShape.circle,
            ),
          ),
        ),
      ],
    );
  }
}
