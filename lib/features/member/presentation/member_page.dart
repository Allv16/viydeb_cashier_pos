import 'package:viydeb_cashier_pos/common/texts/text_style.dart';
import 'package:viydeb_cashier_pos/common/widgets/margins/margins.dart';
import 'package:viydeb_cashier_pos/common/widgets/shimmers/text_shimmer.dart';
import 'package:viydeb_cashier_pos/core/constant/padding_constant.dart';
import 'package:viydeb_cashier_pos/core/constant/radius_constant.dart';
import 'package:viydeb_cashier_pos/core/utils/date_utils.dart';
import 'package:viydeb_cashier_pos/core/utils/states/error_state.dart';
import 'package:viydeb_cashier_pos/features/member/data/repository/member_repository.dart';
import 'package:viydeb_cashier_pos/features/member/domain/member.dart';
import 'package:viydeb_cashier_pos/features/member/presentation/component/member_create_modal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shimmer/shimmer.dart';

class MemberPage extends ConsumerWidget {
  MemberPage({super.key});

  static const _nameFlex = 4;
  static const _addressFlex = 4;
  static const _birthDateFlex = 3;
  static const _createdAtFlex = 3;
  final int pageSize = 10;
  final ScrollController _scrollController = ScrollController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: const EdgeInsets.only(
        right: PaddingConstants.PADDING_2XL,
        left: PaddingConstants.PADDING_2XL,
        top: PaddingConstants.PADDING_2XL,
      ),
      child: Column(
        children: [
          titleLargeText("Member", color: Theme.of(context).primaryColor),
          verticalMarginDefault(),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              OutlinedButton.icon(
                onPressed: () {
                  createMemberModalBuilder(context, ref);
                },
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Theme.of(context).primaryColor),
                ),
                label: labelLargeText(
                  "Tambah Member",
                  color: Theme.of(context).primaryColor,
                ),
                icon: Icon(Icons.person_add, size: 20),
              ),
            ],
          ),
          verticalMarginDefault(),
          Container(
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor.withOpacity(.7),
              borderRadius: BorderRadius.circular(RadiusConstants.RADIUS_XS),
            ),
            child: Padding(
              padding: const EdgeInsets.all(PaddingConstants.PADDING_DEFAULT),
              child: Column(
                children: [
                  _memberLayout(
                    nameCol: titleMediumText(
                      "Nama",
                      color: Theme.of(context).canvasColor,
                    ),
                    addressCol: titleMediumText(
                      "Alamat",
                      color: Theme.of(context).canvasColor,
                    ),
                    birthDateCol: titleMediumText(
                      "Tanggal Lahir",
                      color: Theme.of(context).canvasColor,
                    ),
                    createdAtCol: titleMediumText(
                      "Dibuat",
                      color: Theme.of(context).canvasColor,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Expanded(
            child: Consumer(
              builder: (context, ref, child) {
                final firstPageAsync = ref.watch(
                  fetchMembersProvider(page: 1, pageSize: pageSize),
                );
                return firstPageAsync.when(
                  error: (error, stackTrace) {
                    // Display the error state only once
                    return ListView(
                      children: [
                        ErrorState(
                          subtitle: 'Gagal memuat data ${error.toString()}',
                          error: error,
                          onRetry: () {
                            ref.invalidate(
                              fetchMembersProvider(page: 1, pageSize: pageSize),
                            );
                          },
                        ),
                      ],
                    );
                  },
                  loading: () => ListView.builder(
                    itemBuilder: (context, index) => _itemShimmer(context),
                  ),
                  data: (response) {
                    // If no error, proceed with the ListView.builder
                    return ListView.builder(
                      controller: _scrollController,
                      itemBuilder: (context, index) {
                        final page = index ~/ pageSize + 1;
                        final indexInPage = index % pageSize;

                        final membersResponseAsync = ref.watch(
                          fetchMembersProvider(page: page, pageSize: pageSize),
                        );

                        return membersResponseAsync.when(
                          error: (error, stackTrace) {
                            // Handle errors for individual pages
                            return bodyMediumText("Error");
                          },
                          loading: () => _itemShimmer(context),
                          data: (response) {
                            if (indexInPage >= response.members!.length) {
                              return null; // Skip rendering if the index is out of bounds
                            }
                            final member = response.members![indexInPage];
                            return _memberItem(
                              context,
                              member: member,
                              index: index,
                            );
                          },
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _itemShimmer(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.black87,
      highlightColor: Colors.black87.withOpacity(.23),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: PaddingConstants.PADDING_DEFAULT,
          vertical: PaddingConstants.PADDING_SMALL,
        ),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: Theme.of(
                context,
              ).colorScheme.surfaceContainerHighest.withOpacity(.1),
              width: .8,
            ),
          ),
        ),
        child: TextShimmer(width: double.infinity),
      ),
    );
  }

  Row _memberLayout({
    required Widget nameCol,
    required Widget addressCol,
    required Widget birthDateCol,
    required Widget createdAtCol,
  }) {
    return Row(
      children: [
        Expanded(
          flex: _nameFlex,
          child: Container(child: nameCol),
        ),
        Expanded(
          flex: _addressFlex,
          child: Container(child: addressCol),
        ),
        Expanded(
          flex: _birthDateFlex,
          child: Container(child: birthDateCol),
        ),
        Expanded(
          flex: _createdAtFlex,
          child: Container(child: createdAtCol),
        ),
      ],
    );
  }

  Widget _memberItem(
    BuildContext context, {
    required Member member,
    required int index,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: PaddingConstants.PADDING_DEFAULT,
        vertical: PaddingConstants.PADDING_DEFAULT,
      ),
      decoration: BoxDecoration(
        color: index.isOdd
            ? Theme.of(context).colorScheme.surfaceContainerLow
            : Theme.of(context).colorScheme.surfaceContainerHigh,
        borderRadius: BorderRadius.all(
          Radius.circular(RadiusConstants.RADIUS_XS),
        ),
      ),
      child: _memberLayout(
        nameCol: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            labelLargeText(member.name),
            verticalMargin2XS(),
            bodyMediumText(member.phone),
          ],
        ),
        addressCol: labelLargeText(member.address),
        birthDateCol: labelLargeText(member.birthDate),
        createdAtCol: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            labelMediumText(member.createdBy!.username),
            labelLargeText(formatDateTimeFromJson(member.createdAt)),
          ],
        ),
      ),
    );
  }
}
