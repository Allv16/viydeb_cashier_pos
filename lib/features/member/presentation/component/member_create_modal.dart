import 'package:viydeb_cashier_pos/common/texts/text_style.dart';
import 'package:viydeb_cashier_pos/common/widgets/margins/margins.dart';
import 'package:viydeb_cashier_pos/common/widgets/progress_indicator/progress_indicator.dart';
import 'package:viydeb_cashier_pos/core/constant/padding_constant.dart';
import 'package:viydeb_cashier_pos/features/member/data/repository/member_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

Future<void> createMemberModalBuilder(BuildContext context, WidgetRef ref) {
  final TextEditingController memberNameController = TextEditingController();
  final TextEditingController memberAddressController = TextEditingController();
  final TextEditingController memberPhoneController = TextEditingController();
  final TextEditingController memberBirthDateController =
      TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  return showDialog(
    context: context,
    builder: (BuildContext context) {
      bool isLoading = false;
      DateTime? selectedDate;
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
                          "Tambah Member",
                          color: Theme.of(context).primaryColor,
                        ),
                      ),
                      SizedBox(height: PaddingConstants.PADDING_2XL),
                      titleMediumText(
                        "Nama",
                        color: Theme.of(context).colorScheme.outline,
                      ),
                      TextFormField(
                        controller: memberNameController,
                        validator: (value) {
                          if (value!.isEmpty) {
                            return "Nama member tidak boleh kosong";
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          border: UnderlineInputBorder(),
                          contentPadding: EdgeInsets.only(bottom: 0),
                          hintText: "Contoh: John Doe",
                          hintStyle: Theme.of(context).textTheme.labelSmall!
                              .copyWith(
                                color: Theme.of(
                                  context,
                                ).colorScheme.outline.withOpacity(0.5),
                              ),
                        ),
                        keyboardType: TextInputType.text,
                      ),
                      verticalMarginLarge(),
                      titleMediumText(
                        "Alamat",
                        color: Theme.of(context).colorScheme.outline,
                      ),
                      TextFormField(
                        controller: memberAddressController,
                        validator: (value) {
                          if (value!.isEmpty) {
                            return "Alamat member tidak boleh kosong";
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          border: UnderlineInputBorder(),
                          contentPadding: EdgeInsets.only(bottom: 0),
                          hintText: "Kelurahan/Kecamatan/Kota",
                          hintStyle: Theme.of(context).textTheme.labelSmall!
                              .copyWith(
                                color: Theme.of(
                                  context,
                                ).colorScheme.outline.withOpacity(0.5),
                              ),
                        ),
                        keyboardType: TextInputType.text,
                      ),
                      verticalMarginLarge(),
                      titleMediumText(
                        "Nomor Telepon",
                        color: Theme.of(context).colorScheme.outline,
                      ),
                      TextFormField(
                        controller: memberPhoneController,
                        validator: (value) {
                          if (value!.isEmpty) {
                            return "Nomor telepon member tidak boleh kosong";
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
                      verticalMarginLarge(),
                      titleMediumText(
                        "Tanggal Lahir",
                        color: Theme.of(context).colorScheme.outline,
                      ),
                      TextFormField(
                        controller: memberBirthDateController,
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
                        readOnly: true,
                        validator: (value) {
                          if (value!.isEmpty) {
                            return "Tanggal lahir tidak boleh kosong";
                          }
                          return null;
                        },
                        onTap: () async {
                          DateTime? pickedDate = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime(1900),
                            lastDate: DateTime.now(),
                          );
                          if (pickedDate != null) {
                            setState(() {
                              selectedDate = pickedDate;
                              memberBirthDateController.text =
                                  "${pickedDate.day.toString().padLeft(2, '0')}/${pickedDate.month.toString().padLeft(2, '0')}/${pickedDate.year}";
                            });
                          }
                        },
                      ),
                      verticalMarginLarge(),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          onPressed: () async {
                            if (formKey.currentState!.validate()) {
                              setState(() {
                                isLoading = true;
                              });
                              await ref
                                  .read(memberRepositoryProvider)
                                  .createMember(
                                    name: memberNameController.text,
                                    address: memberAddressController.text,
                                    phone: memberPhoneController.text,
                                    birthDate: selectedDate!,
                                  );
                              ref.invalidate(fetchMembersProvider);
                              Navigator.of(context).pop();
                            }
                          },
                          child: isLoading
                              ? CustomProgressIndicator(
                                  size: 16,
                                  color: Theme.of(context).canvasColor,
                                )
                              : Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.save_outlined, size: 16),
                                    horizontalMargin2XS(),
                                    titleMediumText("Simpan"),
                                  ],
                                ),
                        ),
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
