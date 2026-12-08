
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../app_colors.dart';
import '../models/chi_tieu_model.dart';
import '../models/giao_dich.dart';

class ThemGiaoDich extends StatefulWidget {
  const ThemGiaoDich({super.key});

  @override
  State<ThemGiaoDich> createState() => _ThemGiaoDichState();
}

class _ThemGiaoDichState extends State<ThemGiaoDich> {
  final _formKey = GlobalKey<FormState>();
  final _tenController = TextEditingController();
  final _soTienController = TextEditingController();
  final _ghiChuController = TextEditingController();

  LoaiGiaoDich _loai = LoaiGiaoDich.chi;
  DateTime _ngay = DateTime.now();

  @override
  void dispose() {
    _tenController.dispose();
    _soTienController.dispose();
    _ghiChuController.dispose();
    super.dispose();
  }

  void _luuGiaoDich() {
    if (!_formKey.currentState!.validate()) return;

    final soTien = double.tryParse(
      _soTienController.text.trim(),
    );

    if (soTien == null || soTien <= 0) return;

    final giaoDich = GiaoDich(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      ten: _tenController.text.trim(),
      soTien: soTien,
      loai: _loai,
      ngay: _ngay,
      ghiChu: _ghiChuController.text.trim(),
    );

    context.read<ChiTieuModel>().themGiaoDich(giaoDich);

    Navigator.pop(context);
  }

  Future<void> _chonNgay() async {
    final ngayChon = await showDatePicker(
      context: context,
      initialDate: _ngay,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primary,
              onPrimary: Colors.white,
              surface: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );

    if (ngayChon != null) {
      setState(() {
        _ngay = ngayChon;
      });
    }
  }

  InputDecoration _inputDecoration({
    required String label,
    required IconData icon,
    String? hint,
  }) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      prefixIcon: Icon(
        icon,
        color: AppColors.textSecondary,
      ),
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 18,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(
          color: AppColors.primary,
          width: 1.5,
        ),
      ),
    );
  }

  Widget _buildLoaiGiaoDich({
    required LoaiGiaoDich loai,
    required String ten,
    required IconData icon,
    required Color mau,
    required Color mauNen,
  }) {
    final dangChon = _loai == loai;

    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () {
          setState(() {
            _loai = loai;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 18),
          decoration: BoxDecoration(
            color: dangChon ? mauNen : Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: dangChon ? mau : AppColors.border,
              width: dangChon ? 1.5 : 1,
            ),
          ),
          child: Column(
            children: [
              Icon(icon, color: mau, size: 26),
              const SizedBox(height: 8),
              Text(
                ten,
                style: TextStyle(
                  color: mau,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        iconTheme: const IconThemeData(
          color: AppColors.navy,
        ),
        title: const Text(
          'Thêm giao dịch',
          style: TextStyle(
            color: AppColors.navy,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            // Tiêu đề
            const Text(
              'Thông tin giao dịch',
              style: TextStyle(
                color: AppColors.navy,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Nhập thông tin để quản lý thu chi của bạn',
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 13,
              ),
            ),

            const SizedBox(height: 24),

            // Tên giao dịch
            const Text(
              'Tên giao dịch',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 9),
            TextFormField(
              controller: _tenController,
              decoration: _inputDecoration(
                label: 'Tên giao dịch',
                hint: 'Ví dụ: Ăn sáng, tiền lương...',
                icon: Icons.edit_note,
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Vui lòng nhập tên giao dịch';
                }
                return null;
              },
            ),

            const SizedBox(height: 20),

            // Số tiền
            const Text(
              'Số tiền',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 9),
            TextFormField(
              controller: _soTienController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: _inputDecoration(
                label: 'Số tiền',
                hint: 'Nhập số tiền',
                icon: Icons.payments_outlined,
              ),
              validator: (value) {
                final tien = double.tryParse(
                  (value ?? '').trim(),
                );

                if (tien == null || tien <= 0) {
                  return 'Vui lòng nhập số tiền hợp lệ';
                }
                return null;
              },
            ),

            const SizedBox(height: 20),

            // Loại giao dịch
            const Text(
              'Loại giao dịch',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 9),
            Row(
              children: [
                _buildLoaiGiaoDich(
                  loai: LoaiGiaoDich.thu,
                  ten: 'Thu nhập',
                  icon: Icons.trending_up,
                  mau: AppColors.income,
                  mauNen: AppColors.lightGreen,
                ),
                const SizedBox(width: 12),
                _buildLoaiGiaoDich(
                  loai: LoaiGiaoDich.chi,
                  ten: 'Chi tiêu',
                  icon: Icons.trending_down,
                  mau: AppColors.expense,
                  mauNen: AppColors.lightRed,
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Ngày giao dịch
            const Text(
              'Ngày giao dịch',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 9),
            InkWell(
              borderRadius: BorderRadius.circular(14),
              onTap: _chonNgay,
              child: Container(
                padding: const EdgeInsets.all(17),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.border),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.calendar_month,
                      color: AppColors.primary,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        '${_ngay.day}/${_ngay.month}/${_ngay.year}',
                        style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 15,
                        ),
                      ),
                    ),
                    const Icon(
                      Icons.keyboard_arrow_right,
                      color: AppColors.textSecondary,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Ghi chú
            const Text(
              'Ghi chú',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 9),
            TextFormField(
              controller: _ghiChuController,
              maxLines: 3,
              decoration: _inputDecoration(
                label: 'Ghi chú (không bắt buộc)',
                hint: 'Nhập nội dung ghi chú...',
                icon: Icons.notes,
              ),
            ),

            const SizedBox(height: 30),

            // Nút lưu
            SizedBox(
              height: 54,
              child: ElevatedButton.icon(
                onPressed: _luuGiaoDich,
                icon: const Icon(Icons.save_outlined),
                label: const Text(
                  'LƯU GIAO DỊCH',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
