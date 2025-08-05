import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:rasa_app/core/helpers/custom_app_bar.dart';
import 'package:rasa_app/core/routers/router_name.dart';
import 'package:rasa_app/core/utils/constant/app_colors.dart';
import 'package:rasa_app/core/utils/extensions/build_context_ext.dart';
import 'package:rasa_app/presentation/konsulen/widgets/chat_konsulen_item.dart';
import 'package:rasa_app/presentation/konsulen/widgets/section/konsulen_chat_list_section.dart';
import 'package:rasa_app/presentation/konsulen/widgets/section/konsulen_pesan_terbaru_section.dart';

class KonsulenPage extends StatelessWidget {
  const KonsulenPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.buttonColor,
      appBar: CustomAppBar(
        backgroundColor: AppColor.buttonColor,
        actions: [
          IconButton(
            icon: const Icon(
              Icons.person,
              color: AppColor.primaryWhite,
              size: 30,
            ),
            onPressed: () {
              context.pushNamed(RouteName.profileAhli);
            },
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: Alignment.center,
            child: Text(
              'Pesan Masuk',
              style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: 30,
                    letterSpacing: 5,
                    color: AppColor.primaryWhite,
                  ),
            ),
          ),
          const SizedBox(height: 20),
          const KonsulenPesanTerbaruSection(),

          /// 🟢 Container putih di-expand agar isi sisa layar
          KonsulenChatListSection()
        ],
      ),
    );
  }
}
