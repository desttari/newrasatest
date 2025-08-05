import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:rasa_app/core/utils/constant/app_colors.dart';
import 'package:rasa_app/presentation/konsulen/widgets/chat_konsulen_item.dart';

class KonsulenChatListSection extends StatelessWidget {
  const KonsulenChatListSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColor.primaryWhite,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                'Daftar Pesan',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppColor.textColor,
                      fontSize: 16,
                      letterSpacing: 1.2,
                    ),
              ),
            ),
            Expanded(
              child: ListView.separated(
                itemCount: 10, // Ganti dengan jumlah pesan yang sesuai
                separatorBuilder: (_, __) => const Gap(10),
                itemBuilder: (context, index) {
                  return ChatKonsulenItem(
                    name: 'User ${index + 1}',
                    lastMessage: 'Pesan terakhir dari Konsulen ${index + 1}',
                    time: '12:00 PM',
                    isOnline: index % 2 == 0,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
