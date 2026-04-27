import 'package:flutter/material.dart';
import '../theme/colors.dart';

class PaymentsScreen extends StatelessWidget {
  const PaymentsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'To\'lovlar',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textDark,
                  ),
                ),
                const SizedBox(height: 16),
                // Search field
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.02),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: const TextField(
                    decoration: InputDecoration(
                      icon: Icon(Icons.search, color: AppColors.textLight),
                      hintText: 'Xizmat yoki tashkilotni qidiring',
                      hintStyle: TextStyle(color: AppColors.textLight),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: GridView.count(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 1.1,
              children: [
                _buildPaymentCategory(Icons.phone_android, 'Mobil aloqa', Colors.orange),
                _buildPaymentCategory(Icons.wifi, 'Internet', Colors.blue),
                _buildPaymentCategory(Icons.lightbulb_outline, 'Kommunal', Colors.yellow.shade700),
                _buildPaymentCategory(Icons.account_balance, 'Davlat xizmatlari', Colors.green),
                _buildPaymentCategory(Icons.tv, 'Televideniye', Colors.purple),
                _buildPaymentCategory(Icons.directions_car, 'Jarima va soliqlar', Colors.red),
                _buildPaymentCategory(Icons.videogame_asset, 'O\'yinlar', Colors.indigo),
                _buildPaymentCategory(Icons.more_horiz, 'Boshqa', Colors.grey),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentCategory(IconData icon, String title, Color color) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 32),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: AppColors.textDark,
            ),
          ),
        ],
      ),
    );
  }
}
