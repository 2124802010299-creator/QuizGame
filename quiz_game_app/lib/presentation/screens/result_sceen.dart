// lib/presentation/screens/result_screen.dart

import 'package:flutter/material.dart';
// Đường dẫn IMPORT đến các domain khác:
import '../../core/theme/app_theme.dart';
import '../../domain/models/question_model.dart';
// Đường dẫn IMPORT đến screens:
import 'home_screen.dart';

class ResultScreen extends StatelessWidget {
  final QuizResult result;

  const ResultScreen({super.key, required this.result});

  @override
  Widget build(BuildContext context) {
    double percentage = (result.correctAnswers / result.totalQuestions) * 100;
    String status;
    if (percentage == 100) {
      status = 'Hoàn hảo!';
    } else if (percentage >= 70) {
      status = 'Tuyệt vời!';
    } else if (percentage >= 50) {
      status = 'Khá tốt!';
    } else {
      status = 'Cố gắng hơn nhé!';
    }

    Color statusColor = percentage >= 70
        ? AppColors.correct
        : AppColors.incorrect;

    // Sử dụng PopScope để ngăn chặn người dùng quay lại màn hình quiz bằng nút back vật lý/hệ thống
    return PopScope(
      canPop: false,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Kết quả Quiz'),
          automaticallyImplyLeading: false, // Ẩn nút back
        ),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Text(
                  status,
                  style: Theme.of(
                    context,
                  ).textTheme.displayLarge?.copyWith(color: statusColor),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 30),

                // Hiển thị điểm số
                Text(
                  'Bạn đã trả lời đúng ${result.correctAnswers} / ${result.totalQuestions} câu hỏi.',
                  style: Theme.of(context).textTheme.titleLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),

                // Hiển thị phần trăm
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    'Tỷ lệ đúng: ${percentage.toStringAsFixed(1)}%',
                    style: Theme.of(
                      context,
                    ).textTheme.titleLarge?.copyWith(color: AppColors.primary),
                  ),
                ),

                // Hiển thị thời gian chơi
                const SizedBox(height: 10),
                Text(
                  'Ngày chơi: ${result.date.day}/${result.date.month}/${result.date.year}',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),

                const SizedBox(height: 50),

                // Nút quay về trang chủ
                ElevatedButton.icon(
                  icon: const Icon(Icons.home),
                  label: const Text('QUAY VỀ TRANG CHỦ'),
                  onPressed: () {
                    // Xóa tất cả các màn hình cũ (QuizScreen) và chuyển đến HomeScreen
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(
                        builder: (context) => const HomeScreen(),
                      ),
                      (Route<dynamic> route) => false,
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
