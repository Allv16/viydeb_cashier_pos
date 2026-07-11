import 'package:viydeb_cashier_pos/common/texts/text_style.dart';
import 'package:viydeb_cashier_pos/common/widgets/buttons/filled_button.dart';
import 'package:viydeb_cashier_pos/common/widgets/margins/margins.dart';
import 'package:viydeb_cashier_pos/common/widgets/progress_indicator/progress_indicator.dart';
import 'package:viydeb_cashier_pos/core/constant/padding_constant.dart';
import 'package:viydeb_cashier_pos/features/member/data/repository/member_repository.dart';
import 'package:viydeb_cashier_pos/features/member/domain/member.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

Future<Member?> findMemberModalBuilder(BuildContext context, WidgetRef ref) {
  final TextEditingController phoneNumberController = TextEditingController(
    text: "085156644119",
  );
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  bool isLoading = false;
  bool isMemberFound = true;
  return showDialog(
    context: context,
    builder: (BuildContext context) {
      return StatefulBuilder(
        builder: (context, setState) {
          return Dialog(
            child: Container(
              constraints: BoxConstraints(
                maxWidth: MediaQuery.of(context).size.width / 2.5,
              ),
              padding: EdgeInsets.symmetric(
                horizontal: PaddingConstants.PADDING_LARGE,
                vertical: PaddingConstants.PADDING_2XL,
              ),
              child: SingleChildScrollView(
                child: Form(
                  key: formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Center(
                        child: titleLargeText(
                          "Cari Member",
                          color: Theme.of(context).primaryColor,
                        ),
                      ),
                      SizedBox(height: PaddingConstants.PADDING_2XL),
                      titleMediumText(
                        "Nomor Telepon",
                        color: Theme.of(context).colorScheme.outline,
                      ),
                      TextFormField(
                        controller: phoneNumberController,
                        validator: (value) {
                          if (value!.isEmpty) {
                            return "Nomor telepon tidak boleh kosong";
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          border: UnderlineInputBorder(),
                          contentPadding: EdgeInsets.only(bottom: 0),
                          hintText: "Contoh: 08123456789",
                          hintStyle: Theme.of(context).textTheme.labelSmall!
                              .copyWith(
                                color: Theme.of(
                                  context,
                                ).colorScheme.outline.withOpacity(0.5),
                              ),
                        ),
                        keyboardType: TextInputType.phone,
                      ),
                      if (!isMemberFound)
                        Padding(
                          padding: EdgeInsets.only(
                            top: PaddingConstants.PADDING_DEFAULT,
                          ),
                          child: bodySmallText(
                            "Member tidak ditemukan",
                            color: Theme.of(context).colorScheme.error,
                          ),
                        ),
                      verticalMarginDefault(),
                      FilledButtonFull(
                        isActive: !isLoading,
                        text: isLoading
                            ? CustomProgressIndicator(
                                color: Theme.of(context).colorScheme.surface,
                              )
                            : labelLargeText("Cari"),
                        onPressed: () async {
                          if (formKey.currentState!.validate()) {
                            setState(() {
                              isLoading = true;
                            });
                            final memberResponse = await ref
                                .read(memberRepositoryProvider)
                                .getMemberByPhone(
                                  phone: phoneNumberController.text,
                                );
                            setState(() {
                              isLoading = false;
                            });
                            if (memberResponse != null) {
                              Navigator.of(context).pop(memberResponse.member);
                            } else {
                              setState(() {
                                isMemberFound = false;
                              });
                            }
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      );
    },
  );
}
