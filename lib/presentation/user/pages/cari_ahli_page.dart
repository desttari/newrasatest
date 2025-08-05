import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:rasa_app/core/utils/extensions/build_context_ext.dart';
import 'package:rasa_app/presentation/profile/controller/get_user/fetch_user_provider.dart';
import 'package:rasa_app/presentation/user/controllers/get_all_user_tenaga_ahli/fetch_all_user_Tenaga_ahli_provider.dart';
import 'package:rasa_app/presentation/user/widgets/expert_card.dart';

class CariAhliPage extends ConsumerWidget {
  const CariAhliPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    final userState = ref.watch(fetchUserProvider(uid ?? ''));

    final tenagaAhli = ref.watch(fetchAllUserTenagaAhliProvider);
    return Scaffold(
      backgroundColor: const Color(0xFFF5F4F1),
      body: SafeArea(
        child: Column(
          children: [
            Gap(context.deviceHeight * 0.02),
            // Section title
            const Text(
              "CHAT DENGAN AHLI",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                letterSpacing: 1.1,
              ),
            ),

            const SizedBox(height: 16),

            // List of experts
            tenagaAhli.when(
              data: (data) {
                return Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: data!.length, // Example count
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 16),
                    itemBuilder: (context, index) {
                      return ExpertCard(
                        data: data[index],
                        currentUserId: uid ?? '',
                      );
                    },
                  ),
                );
              },
              error: (error, stack) => Center(child: Text('Error: $error')),
              loading: () => const Center(child: CircularProgressIndicator()),
            ),
          ],
        ),
      ),
    );
  }
}
