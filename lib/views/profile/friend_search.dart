import 'package:core/core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:widget/index.dart';

part 'friend_search_mixin.dart';

class FriendSearch extends ConsumerStatefulWidget {
  const FriendSearch({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _FriendSearchState();
}

class _FriendSearchState extends ConsumerState<FriendSearch> with FriendSearchMixin {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: AppConstants.defaultPadding,
      children: [
        const SubHeadingText(text: 'Dost Bulucu'),
        MyTextFomField(
          controller: searchController,
          labelText: 'Ara...',
          hintText: 'Dostunuzun ismi...',
          suffixIcon: IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search),
          ),
        ),
      ],
    );
  }
}
