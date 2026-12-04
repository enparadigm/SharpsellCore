import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sharpsell/components/sharpsell_auto_animated/auto_animated.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/directory/directory_view_model.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/directory/widgets/folder_card.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/directory/widgets/pdf_card.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/directory/widgets/poster_card.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/directory/widgets/video_card.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/db/content/content_models.dart';
import 'package:sharpsell/smartsell/features/sharpsell_enablement/models/ui/ui_models.dart';

class TwoTierDirectory extends StatefulWidget {
  const TwoTierDirectory({Key? key}) : super(key: key);

  @override
  State<TwoTierDirectory> createState() => _TwoTierDirectoryState();
}

class _TwoTierDirectoryState extends State<TwoTierDirectory> {
  @override
  Widget build(BuildContext context) {
    final viewModel = context.read<DirectoryViewModel>();
    return ValueListenableBuilder<List<Content>>(
      valueListenable: viewModel.contentForDisplay,
      builder: (_, contentList, __) {
        return _getContentList(context, contentList, viewModel);
      },
    );
  }

  Widget _getContentList(
    BuildContext context,
    List<Content> contentList,
    DirectoryViewModel viewModel,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (viewModel.isSearchActive())
          Padding(
            padding: EdgeInsets.only(
              left: SmartsellSpacingConstants().m,
              right: SmartsellSpacingConstants().m,
              top: context.getBreakPoint != BreakPoint.mobile ? 0 : SmartsellSpacingConstants().l3,
            ),
            child: Text(
              _getTopText(viewModel),
              style: context.theme.textTheme.paragraph1Dark,
            ),
          )
        else
          const SizedBox(),
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraint) {
              return ListView.builder(
                padding: EdgeInsets.only(right: constraint.maxWidth > SmartsellSpacingConstants.maxWidthConstant ? constraint.maxWidth - SmartsellSpacingConstants.maxWidthConstant : 0, top: context.getBreakPoint == BreakPoint.mobile ? SmartsellSpacingConstants.spacing16 : 0),
                itemCount: contentList.length,
                itemBuilder: (context, index) {
                  final Content obj = contentList[index];
                  if (obj is DirectoryWithInfo && obj.childContent.isNotEmpty) {
                    return _getCard(context, viewModel, obj);
                  } else {
                    return const SizedBox();
                  }
                },
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _getCard(
    BuildContext context,
    DirectoryViewModel viewModel,
    DirectoryWithInfo directoryWithInfo,
  ) {
    const options = LiveOptions(
      showItemInterval: Duration(milliseconds: 50),
      showItemDuration: Duration(milliseconds: 100),
    );
    return Padding(
      padding: EdgeInsets.only(
        bottom: SmartsellSpacingConstants().l1,
        left: SmartsellSpacingConstants().m,
        right: SmartsellSpacingConstants().m,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(left: SmartsellSpacingConstants().doubleXS),
            child: Text(
              viewModel.getName(directoryWithInfo),
              style: context.theme.textTheme.heading3Dark,
            ),
          ),
          SizedBox(height: SmartsellSpacingConstants().s),
          if ([BreakPoint.mobile].contains(context.getBreakPoint))
            SizedBox(
              height: 160,
              child: ListView.separated(
                shrinkWrap: true,
                itemCount: directoryWithInfo.childContent.length,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  final Content obj = directoryWithInfo.childContent[index];
                  return _childCard(directoryWithInfo.childContent[index], directoryWithInfo);
                  // if (obj is DirectoryWithInfo) {
                  //   return FolderCard(obj);
                  // } else if (obj is PosterWithInfo) {
                  //   return PosterCard(obj, directoryWithInfo);
                  // } else if (obj is Video) {
                  //   return VideoCard(obj, directoryWithInfo);
                  // } else if (obj is Pdf) {
                  //   return PdfCard(obj, directoryWithInfo);
                  // } else {
                  //   return const SizedBox();
                  // }
                },
                separatorBuilder: (BuildContext context, int index) {
                  if (index != directoryWithInfo.childContent.length - 1) {
                    return SizedBox(width: SmartsellSpacingConstants.spacing8);
                  } else {
                    return const SizedBox();
                  }
                },
              ),
            )
          else
            SizedBox(
              child: LiveGrid.options(
                shrinkWrap: true,
                options: options,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: directoryWithInfo.childContent.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  childAspectRatio: 120 / 160,
                  crossAxisCount: 5,
                  crossAxisSpacing: SmartsellSpacingConstants.spacing8,
                  mainAxisSpacing: SmartsellSpacingConstants.spacing8,
                ),
                itemBuilder: (BuildContext context, int index, Animation<double> animation) {
                  return FadeTransition(
                    opacity: Tween<double>(
                      begin: 0,
                      end: 1,
                    ).animate(animation),
                    // And slide transition
                    child: SlideTransition(
                      position: Tween<Offset>(
                        begin: const Offset(0, -0.1),
                        end: Offset.zero,
                      ).animate(animation),
                      // Paste you Widget
                      child: _childCard(directoryWithInfo.childContent[index], directoryWithInfo),
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }

  Widget _childCard(Content obj, DirectoryWithInfo directoryWithInfo) {
    if (obj is DirectoryWithInfo) {
      return FolderCard(obj);
    } else if (obj is PosterWithInfo) {
      return PosterCard(obj, directoryWithInfo);
    } else if (obj is Video) {
      return VideoCard(obj, directoryWithInfo);
    } else if (obj is Pdf) {
      return PdfCard(obj, directoryWithInfo);
    } else {
      return const SizedBox();
    }
  }

  String _getTopText(DirectoryViewModel viewModel) {
    final int count = viewModel.searchResultCountFor2Tier;
    return "'$count' Search ${count > 1 ? "results" : "result"} found";
  }
}
