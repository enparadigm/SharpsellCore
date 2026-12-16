import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/extensions/extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';

class Breadcrums extends StatefulWidget {
  final List<Breadcrum> pageList;

  const Breadcrums({Key? key, required this.pageList}) : super(key: key);

  @override
  State<Breadcrums> createState() => _BreadcrumsState();
}

class _BreadcrumsState extends State<Breadcrums> {
  @override
  Widget build(BuildContext context) {
    final count = widget.pageList.length;
    if (count == 0) return Container();
    final List<Widget> allCrums = [];
    allCrums
        // ..add(getHomeIcon())
        // ..add(getRightArrow())
        .add(getText(widget.pageList[0].title, widget.pageList[0].function));

    if (count > 1) {
      allCrums.add(getRightArrow());
      if (count == 2) {
        allCrums.add(getText(widget.pageList[1].title, widget.pageList[1].function, isCurrent: true));
      } else if (count == 3) {
        allCrums
          ..add(getText(widget.pageList[1].title, widget.pageList[1].function))
          ..add(getRightArrow())
          ..add(getText(widget.pageList[count - 1].title, widget.pageList[count - 1].function, isCurrent: true));
      } else if (count == 4) {
        allCrums
          ..add(getText(
            widget.pageList[1].title,
            widget.pageList[1].function,
          ),)
          ..add(getRightArrow())
          ..add(getText(widget.pageList[count - 2].title, widget.pageList[count - 2].function))
          ..add(getRightArrow())
          ..add(getText(widget.pageList[count - 1].title, widget.pageList[count - 1].function, isCurrent: true));
      } else {
        allCrums
          ..add(getText(widget.pageList[1].title, widget.pageList[1].function))
          ..add(getRightArrow())
          ..add(getText('...', widget.pageList[1].function))
          ..add(getRightArrow())
          ..add(getText(widget.pageList[count - 2].title, widget.pageList[count - 2].function))
          ..add(getRightArrow())
          ..add(getText(widget.pageList[count - 1].title, widget.pageList[count - 1].function, isCurrent: true));
      }
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: allCrums,
    );
  }

  Widget getRightArrow() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: SmartsellSpacingConstants.spacing8),
      child: Icon(
        Icons.chevron_right,
        size: 16,
        color: context.theme.grey2,
      ),
    );
  }

  Widget getHomeIcon(Function() function) {
    return InkWell(
      onTap: function,
      child: Padding(
        padding: const EdgeInsets.all(2.0),
        child: Icon(
          Icons.home_outlined,
          size: 20,
          color: context.theme.darkGrey,
        ),
      ),
    );
  }

  Widget getText(String text, Function() function, {bool isCurrent = false}) {
    if (text.toLowerCase() == "home") {
      return getHomeIcon(function);
    }
    return InkWell(
      onTap: isCurrent ? null : function,
      child: Text(text.length > 65 ? '${text.substring(0, 65)}...' : text, style: getTextStyle(isCurrent)),
    );
  }

  TextStyle getTextStyle(bool isCurrent) {
    Color textColor = context.theme.black;
    Color backColor = context.theme.transparent;
    if (isCurrent) {
      textColor = context.theme.grey3;
      backColor = context.theme.white;
    } else {
      textColor = context.theme.darkGrey;
      backColor = context.theme.transparent;
    }
    return isCurrent ? context.theme.textTheme.paragraph1Dark.copyWith(color: textColor,
      backgroundColor: backColor,) : context.theme.textTheme.paragraph2Dark.copyWith(color: textColor,
      backgroundColor: backColor,);
  }
}

class Breadcrum {
  String title = '';
  String path = '';
  Function() function;

  Breadcrum({required this.title, this.path = "", required this.function});
}
