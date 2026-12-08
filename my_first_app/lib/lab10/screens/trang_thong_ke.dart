
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../app_colors.dart';
import '../models/chi_tieu_model.dart';

class TrangThongKe extends StatelessWidget {
  const TrangThongKe({super.key});

  String dinhDangTien(double soTien) {
    return '${soTien.toStringAsFixed(0)} đ';
  }

  Widget _buildThongKeCard({
    required String tieuDe,
    required String soTien,
    required Color mau,
    required IconData icon,
    required double tiLe,
    required String moTa,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: mau.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: mau),
              ),
              const SizedBox(width: 12),
              Text(
                tieuDe,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 15,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            soTien,
            style: TextStyle(
              color: mau,
              fontSize: 23,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: tiLe,
              minHeight: 9,
              backgroundColor: AppColors.background,
              color: mau,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            moTa,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final model = context.watch<ChiTieuModel>();

    final tong = model.tongThu + model.tongChi;
    final tiLeThu = tong == 0 ? 0.0 : model.tongThu / tong;
    final tiLeChi = tong == 0 ? 0.0 : model.tongChi / tong;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'FINANCE MANAGER',
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 10,
                letterSpacing: 1.5,
              ),
            ),
            SizedBox(height: 4),
            Text(
              'Thống kê tài chính',
              style: TextStyle(
                color: AppColors.navy,
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Thẻ số dư
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.navy,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    Icon(
                      Icons.account_balance_wallet_outlined,
                      color: Colors.white70,
                    ),
                    SizedBox(width: 10),
                    Text(
                      'SỐ DƯ HIỆN TẠI',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 13,
                        letterSpacing: 1,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Text(
                  dinhDangTien(model.soDu),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Tổng thu nhập trừ tổng chi tiêu',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 26),

          const Text(
            'Tổng quan thu chi',
            style: TextStyle(
              color: AppColors.textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 14),

          // Tổng thu
          _buildThongKeCard(
            tieuDe: 'Tổng thu nhập',
            soTien: dinhDangTien(model.tongThu),
            mau: AppColors.income,
            icon: Icons.trending_up,
            tiLe: tiLeThu,
            moTa: 'Chiếm ${(tiLeThu * 100).toStringAsFixed(1)}% tổng thu chi',
          ),

          const SizedBox(height: 14),

          // Tổng chi
          _buildThongKeCard(
            tieuDe: 'Tổng chi tiêu',
            soTien: dinhDangTien(model.tongChi),
            mau: AppColors.expense,
            icon: Icons.trending_down,
            tiLe: tiLeChi,
            moTa: 'Chiếm ${(tiLeChi * 100).toStringAsFixed(1)}% tổng thu chi',
          ),

          const SizedBox(height: 24),

          // Tổng số giao dịch
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppColors.border),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.lightBlue,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.receipt_long,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(width: 14),
                const Expanded(
                  child: Text(
                    'Tổng số giao dịch',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 14,
                    ),
                  ),
                ),
                Text(
                  '${model.giaoDich.length}',
                  style: const TextStyle(
                    color: AppColors.navy,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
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
