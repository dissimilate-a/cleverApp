import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';


class AppHeader extends StatelessWidget {
  final VoidCallback? onProfileTap;

  const AppHeader({
    super.key,
    this.onProfileTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 40, left: 17, right: 17),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SvgPicture.asset(
            'assets/images/Logo.svg'
          ),
          if (onProfileTap != null)
            GestureDetector(
              onTap: onProfileTap,
              child: SvgPicture.asset(
                'assets/images/icon=circle-user.svg',
                width: 24,
                height: 24,
              ),
            ),
        ],
      ),
    );
  }
}

