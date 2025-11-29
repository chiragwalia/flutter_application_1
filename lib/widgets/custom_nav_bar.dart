import 'package:flutter/material.dart';

class CustomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    return SizedBox(
      width: size.width,
      height: 80,
      child: Stack(
        children: [
          CustomPaint(
            size: Size(size.width, 80),
            painter: NavBarPainter(),
          ),
          Positioned(
            top: 15,
            left: 0,
            right: 0,
            child: Center(
              child: FloatingActionButton(
                backgroundColor: Colors.orange,
                shape: const CircleBorder(),
                elevation: 0.1,
                onPressed: () => onTap(2),
                child: const Icon(Icons.menu_book, color: Colors.white),
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            height: 60,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IconButton(
                  icon: Icon(
                    Icons.search,
                    color: currentIndex == 0 ? Colors.orange : Colors.grey.shade400,
                  ),
                  onPressed: () => onTap(0),
                ),
                IconButton(
                  icon: Icon(
                    Icons.explore,
                    color: currentIndex == 1 ? Colors.orange : Colors.grey.shade400,
                  ),
                  onPressed: () => onTap(1),
                ),
                SizedBox(width: size.width * 0.20), // Space for FAB
                IconButton(
                  icon: Icon(
                    Icons.bookmark,
                    color: currentIndex == 3 ? Colors.orange : Colors.grey.shade400,
                  ),
                  onPressed: () => onTap(3),
                ),
                IconButton(
                  icon: Icon(
                    Icons.person,
                     color: currentIndex == 4 ? Colors.orange : Colors.grey.shade400,
                  ),
                  onPressed: () => onTap(4),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}

class NavBarPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.fill;

    Path path = Path();
    
    // Start slightly below the top to allow for the bump
    double top = 22; 
    
    path.moveTo(0, top);
    
    // Left line
    path.lineTo(size.width * 0.30, top);
    
    // Gradual Up Curve
    path.cubicTo(
      size.width * 0.425, top, // Control point 1: Pulls along the baseline
      size.width * 0.40, 0,   // Control point 2: Pulls towards the peak height
      size.width * 0.50, 0,   // End point (Peak)
    );
    
    // Gradual Down Curve
    path.cubicTo(
      size.width * 0.575, 0,   // Control point 1: Pulls along the peak height
      size.width * 0.60, top, // Control point 2: Pulls towards the baseline
      size.width * 0.675, top, // End point: Back to baseline
    );
    
    // Right line
    path.lineTo(size.width, top);
    
    // Bottom and sides
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();

    // Draw shadow
    canvas.drawShadow(path, Colors.black, 5, true);
    
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
