import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:rasa_app/core/routers/router_name.dart';
import 'package:rasa_app/core/utils/extensions/build_context_ext.dart';
import 'package:rasa_app/presentation/konsulen/controllers/get_all_user/fetch_all_user_provider.dart';

class KonsulenPesanTerbaruSection extends ConsumerWidget {
  const KonsulenPesanTerbaruSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(fetchAllUserProvider);
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Pesan Terbaru',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                  fontSize: 16,
                  letterSpacing: 1.2,
                ),
          ),
          const SizedBox(height: 12),
          user.when(
            data: (data) {
              return SizedBox(
                height: context.deviceHeight * 0.15,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: data!.length, // bisa disesuaikan
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        context.pushNamed(
                          RouteName.chatRoomKonsulen,
                        );
                      },
                      child: Column(
                        children: [
                          Container(
                            width: context.deviceHeight * 0.1,
                            height: context.deviceHeight * 0.1,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade300,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Icon(
                              Icons.person,
                              size: 40,
                              color: Colors.white,
                            ),
                          ),
                          Gap(8),
                          Text(
                            data[index].fullName ?? 'User ${index + 1}',
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white,
                                ),
                          )
                        ],
                      ),
                    );
                  },
                ),
              );
            },
            error: (error, stack) => Text(
              'Error: $error',
              style: TextStyle(color: Colors.red),
            ),
            loading: () => const Center(child: CircularProgressIndicator()),
          )
        ],
      ),
    );
  }
}
