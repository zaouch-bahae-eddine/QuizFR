import 'package:flutter/material.dart';

class SectionItem extends StatefulWidget {
  final int id;
  final String title;
  final bool isSelected;
  final bool isCompleted;
  final VoidCallback? onTap;

  const SectionItem({
    super.key,
    required this.id,
    required this.title,
    this.isSelected = false,
    this.isCompleted = false,
    required this.onTap,
  });

  @override
  State<SectionItem> createState() => _SectionItemState();
}

class _SectionItemState extends State<SectionItem> {
  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      padding: const EdgeInsets.all(16.0),
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: widget.isSelected
            ? const Color.fromARGB(255, 221, 75, 75)
            : Colors.deepPurple,
        boxShadow: [
          BoxShadow(
            color: const Color.fromARGB(100, 0, 0, 0),
            blurRadius: 4.0,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            alignment: Alignment.center,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color.fromARGB(255, 220, 212, 234),
            ),
            child: const Text(
              '1',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(width: 16.0),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              // Title
              children: [
                Text(
                  widget.title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    fontSize: 18,
                  ),
                ),
                SizedBox(height: 16.0),
                // Action buttons
                SizedBox(
                  height: 32,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      // play button
                      SectionItemButton(
                        icon: widget.isSelected
                            ? Icons.pause
                            : Icons.play_arrow,
                        label: 'Ecouter',
                        onPressed: widget.onTap!,
                      ),
                      SizedBox(width: 16),
                      // read button
                      SectionItemButton(
                        icon: Icons.book_rounded,
                        label: 'Lire',
                        onPressed: () {},
                      ),
                      SizedBox(width: 16),
                      // read button
                      SectionItemButton(
                        icon: Icons.quiz_rounded,
                        label: 'Quiz',
                        onPressed: () {},
                      ),
                      SizedBox(width: 16),
                      SectionItemButton(
                        icon: Icons.download_rounded,
                        label: 'Télécharger',
                        onPressed: () {
                          // Handle download action
                        },
                      ),
                    ],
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

class SectionItemButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  const SectionItemButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: Colors.orange, width: 1),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Row(
          children: [
            Icon(icon, size: 16, color: Colors.orange),
            SizedBox(width: 4),
            Text(label, style: TextStyle(color: Colors.orange, fontSize: 14)),
          ],
        ),
      ),
    );
  }
}
