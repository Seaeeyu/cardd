import 'package:flutter/material.dart';
import 'package:cardd/fooderlich_theme.dart' as app_theme;

class Card3 extends StatelessWidget {
  const Card3({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        constraints: const BoxConstraints.expand(
          width: 350,
          height: 450,
        ),
        decoration: const BoxDecoration(
          image: DecorationImage(
            
            image: AssetImage('assets/images/mag.jpg'), 
            fit: BoxFit.cover,
          ),
          borderRadius: BorderRadius.all(Radius.circular(10.0)),
        ),
        child: Stack(
          children: [
            // 1. ส่วนสีพื้นหลังจางๆ (Overlay) เพื่อให้อ่านตัวหนังสือชัดขึ้น
            Container(
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.6),
                borderRadius: const BorderRadius.all(Radius.circular(10.0)),
              ),
            ),
            // 2. เนื้อหาภายใน Card
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.book,
                    color: Colors.white,
                    size: 40,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Recipe Trends',
                    style: Theme.of(context).textTheme.displayMedium,
                  ),
                  const SizedBox(height: 16), // เว้นระยะก่อนถึงกลุ่ม Chip
                  // 3. ส่วน Wrap สำหรับ Chip (ลบ Center ออกเพื่อให้ชิดซ้าย)
                  Wrap(
                    alignment: WrapAlignment.start,
                    spacing: 12,    // ระยะห่างระหว่าง Chip (12px ตามโจทย์)
                    runSpacing: 12, // ระยะห่างระหว่างบรรทัด
                    children: [
                      _buildChip('Healthy', context),
                      _buildChip('Vegan', context),
                      _buildChip('Carrots', context),
                      _buildChip('Greens', context),
                      _buildChip('Wheat', context),
                      _buildChip('Pescetarian', context),
                      _buildChip('Mint', context),
                      _buildChip('Lemongrass', context),
                      _buildChip('Salad', context),
                      _buildChip('Water', context),
                    ],
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  // ฟังก์ชันช่วยสร้าง Chip เพื่อให้โค้ดสะอาดขึ้น
  Widget _buildChip(String label, BuildContext context) {
    return Chip(
      label: Text(
        label,
        style: Theme.of(context).textTheme.bodyLarge,
      ),
      backgroundColor: Colors.black.withOpacity(0.7),
      // ถ้าใส่ onDeleted จะมีปุ่มกากบาทโผล่มา ถ้าไม่อยากได้ให้ลบออกครับ
    );
  }
}