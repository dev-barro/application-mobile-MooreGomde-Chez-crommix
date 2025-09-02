import 'package:flutter/material.dart';

class customAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final bool showBackButton;
  final bool showSearchButton;
  final List<Widget>? actions;
  final Color? backgroundColor;
  final Color? titleColor;
  final IconThemeData? iconTheme;
  final bool automaticallyImplyLeading;
  final PreferredSizeWidget? bottom;

  const customAppBar({
    super.key,
    this.title,
    this.showBackButton = false,
    this.showSearchButton = false,
    this.actions,
    this.backgroundColor,
    this.titleColor,
    this.bottom,
    this.iconTheme,
    this.automaticallyImplyLeading = true,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: backgroundColor ?? Colors.blue,
      leading: showBackButton
          ? IconButton(
              icon: Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.of(context).pop(),
            )
          : null,

         
      title: Row(
        children: [
          Expanded(
            child: Text(
              title ?? '',
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: titleColor ?? Colors.white),
            ),
          ),if (showSearchButton)
            IconButton(
              icon: Icon(Icons.search, color: titleColor ?? Colors.white),
              onPressed: () {},
            ),
          if (actions != null) ...actions!,
        ],
     
    ),
      centerTitle: true,
      iconTheme: iconTheme ?? IconThemeData(color: Colors.white),
      automaticallyImplyLeading: automaticallyImplyLeading,
      bottom: bottom,
    );

  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
