import 'package:flutter/material.dart';
import 'package:cardd/fooderlich_theme.dart' as app_theme;

class Card1 extends StatelessWidget {
  const Card1({super.key});

  final String category = 'Editor\'s Choice';
  final String title = 'The Art of Dough';
  final String description = 'Learn to make the perfect bread.';
  final String chef = 'Ray Wenderlich';

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: const EdgeInsets.all(16),
        constraints: const BoxConstraints.expand(width: 350, height: 450), //
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/meg.jpeg'),
            fit: BoxFit.cover,
          ),
          borderRadius: BorderRadius.all(Radius.circular(10.0)), //
        ),
        child: Stack(
          children: [
            // 1. หมวดหมู่ (วางตำแหน่งเริ่มต้น)
            Text(category, style: Theme.of(context).textTheme.bodyLarge),
            
            // 2. ชื่อเรื่อง (ห่างจากด้านบน 20)
            Positioned(
              top: 20,
              child: Text(title, style: Theme.of(context).textTheme.titleLarge),
            ),
            
            // 3. คำอธิบาย (ห่างจากล่าง 30, ขวา 0)
            Positioned(
              bottom: 30,
              right: 0,
              child: Text(description, style: Theme.of(context).textTheme.bodyLarge),
            ),
            
            // 4. ชื่อเชฟ (ห่างจากล่าง 10, ขวา 0)
            Positioned(
              bottom: 10,
              right: 0,
              child: Text(chef, style: Theme.of(context).textTheme.bodyLarge),
            ),
          ],
        ),
      ),
    );
  }
}
