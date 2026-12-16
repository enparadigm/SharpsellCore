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

class SimpleDirectory extends StatefulWidget {
  const SimpleDirectory({Key? key}) : super(key: key);

  @override
  State<SimpleDirectory> createState() => _SimpleDirectoryState();
}

class _SimpleDirectoryState extends State<SimpleDirectory> {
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
    const options = LiveOptions(
      showItemInterval: Duration(milliseconds: 50),
      showItemDuration: Duration(milliseconds: 100),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(
              left: SmartsellSpacingConstants().l2,
              right: SmartsellSpacingConstants().m,
              top: context.getBreakPoint != BreakPoint.mobile ? 0 : SmartsellSpacingConstants().l3,),
          child: Text(
            _getTopText(contentList, viewModel),
            style: context.theme.textTheme.paragraph1Dark,
          ),
        ),
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraint) {
              return LiveGrid.options(
                shrinkWrap: true,
                options: options,
                itemCount: contentList.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  childAspectRatio: 120 / 160,
                  crossAxisCount: [BreakPoint.mobile].contains(context.getBreakPoint) ? 2 : 5,
                  crossAxisSpacing: SmartsellSpacingConstants.spacing8,
                  mainAxisSpacing: SmartsellSpacingConstants.spacing8,
                ),
                padding: EdgeInsets.only(
                  right: constraint.maxWidth > SmartsellSpacingConstants.maxWidthConstant ? constraint.maxWidth - SmartsellSpacingConstants.maxWidthConstant : SmartsellSpacingConstants().l2,
                  left: SmartsellSpacingConstants().l2,
                  top: context.getBreakPoint != BreakPoint.mobile ? 0 : SmartsellSpacingConstants().m,
                  bottom: SmartsellSpacingConstants().m,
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
                      child: _getCard(contentList[index], viewModel),
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _getCard(Content obj, DirectoryViewModel viewModel) {
    if (obj is DirectoryWithInfo) {
      return FolderCard(obj);
    } else if (obj is PosterWithInfo) {
      return PosterCard(obj, viewModel.currDirectory.value!);
    } else if (obj is Video) {
      return VideoCard(obj, viewModel.currDirectory.value!);
    } else if (obj is Pdf) {
      return PdfCard(obj, viewModel.currDirectory.value!);
    } else {
      return const SizedBox();
    }
  }

  String _getTopText(List<Content> contentList, DirectoryViewModel viewModel) {
    final int count = contentList.length;
    if (viewModel.isSearchActive()) {
      return "'$count' Search ${count > 1 ? "results" : "result"} found";
    } else {
      return "Showing all '$count' ${count > 1 ? "items" : "item"}";
    }
  }
}
