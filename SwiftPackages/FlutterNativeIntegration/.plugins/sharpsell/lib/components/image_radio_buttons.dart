import 'package:flutter/material.dart';
import 'package:sharpsell/smartsell/app/extensions/context_extensions.dart';
import 'package:sharpsell/smartsell/app/styles/smartsell_spacing_constants.dart';
import 'package:sharpsell/smartsell/app/common_widgets/mandatory_field_text.dart';

class ImageRadioButtons extends StatefulWidget {
  final List<ImageRadioOption> options;
  final Function(int) onChange;
  final String headingText;
  final bool isMandatory;
  final int defaultSelectedValue;
  final int crossAxisCount;
  final double childAspectRatio;
  final bool withIcon;
  final bool isFullWidgetClickable;

  const ImageRadioButtons({
    super.key,
    required this.options,
    required this.onChange,
    required this.headingText,
    required this.isMandatory,
    required this.defaultSelectedValue,
    this.crossAxisCount = 3,
    this.childAspectRatio = 1,
    this.withIcon = false,
    this.isFullWidgetClickable = false,
  });

  const ImageRadioButtons.withIcon({
    super.key,
    required this.options,
    required this.onChange,
    required this.headingText,
    required this.isMandatory,
    required this.defaultSelectedValue,
    this.crossAxisCount = 3,
    this.childAspectRatio = 1,
    this.withIcon = true,
    this.isFullWidgetClickable = false,
  });

  @override
  State<ImageRadioButtons> createState() => _ImageRadioButtonsState();
}

class _ImageRadioButtonsState extends State<ImageRadioButtons> {
  int _groupValue = -1;

  @override
  void initState() {
    super.initState();
    _groupValue = widget.defaultSelectedValue;
  }

  Widget _buildHeadingText() {
    if (widget.headingText.isNotEmpty) {
      if (widget.isMandatory) {
        return MandatoryFieldText(title: widget.headingText);
      } else {
        return Text(
          widget.headingText,
          style: context.theme.textTheme.paragraph1Dark.copyWith(
            fontWeight: FontWeight.w600,
          ),
        );
      }
    } else {
      return Container();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildHeadingText(),
        SizedBox(height: SmartsellSpacingConstants.spacing8),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: widget.crossAxisCount,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            childAspectRatio: widget.childAspectRatio,
          ),
          itemCount: widget.options.length,
          itemBuilder: (context, index) {
            final option = widget.options[index];

            return Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: _groupValue == index
                      ? context.theme.brandSecondaryLight
                      : context.theme.lightGrey,
                  width: _groupValue == index ? 2 : 1,
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: Stack(
                  children: [
                    // Background Image
                    if (widget.isFullWidgetClickable)
                      InkWell(
                        onTap: () => _onRadioButtonTap(index),
                        child: _getWidget(option),
                      )
                    else
                      _getWidget(option),
                    // Radio Button Overlay
                    _getRadioButton(index, _groupValue == index),
                  ],
                ),
              ),
            );
          },
        ),
        if (widget.options.isNotEmpty) ...[
          SizedBox(height: SmartsellSpacingConstants.spacing8),
          Text(
            'Select a background image for your video',
            style: context.theme.textTheme.paragraph2Dark.copyWith(
              color: context.theme.darkGrey,
            ),
          ),
        ],
      ],
    );
  }

  Widget _getRadioButton(int index, bool isSelected) {
    if (widget.withIcon) {
      return Positioned(
        top: SmartsellSpacingConstants.spacing8,
        left: SmartsellSpacingConstants.spacing8,
        child: InkWell(
          onTap: () => _onRadioButtonTap(index),
          child: Container(
            height: SmartsellSpacingConstants.spacing16,
            width: SmartsellSpacingConstants.spacing16,
            // padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              color: context.theme.white,
              shape: BoxShape.circle,
              border: Border.all(
                color: isSelected
                    ? context.theme.brandSecondaryLight
                    : context.theme.grey2,
              ),
            ),
            child: isSelected
                ? Icon(
                    Icons.check_circle,
                    color: context.theme.brandSecondaryLight,
                    size: 12,
                  )
                : null,
          ),
        ),
      );
    } else {
      return Positioned(
        top: 2,
        left: 2,
        child: Radio<int>(
          value: index,
          groupValue: _groupValue,
          onChanged: (value) => _onRadioButtonTap(value),
          activeColor: context.theme.brandSecondaryLight,
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          visualDensity: VisualDensity.compact,
        ),
      );
    }
  }

  Widget _getWidget(ImageRadioOption option) {
    if (option.imageUrl != null) {
      return Image.network(
        option.imageUrl!,
        width: double.infinity,
        height: double.infinity,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return ColoredBox(
            color: context.theme.lightGrey,
            child: Icon(
              Icons.image,
              color: context.theme.darkGrey,
            ),
          );
        },
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return ColoredBox(
            color: context.theme.lightGrey,
            child: Center(
              child: CircularProgressIndicator(
                value: loadingProgress.expectedTotalBytes != null
                    ? loadingProgress.cumulativeBytesLoaded /
                        loadingProgress.expectedTotalBytes!
                    : null,
                strokeWidth: 2,
              ),
            ),
          );
        },
      );
    } else {
      return Container(
        height: double.infinity,
        width: double.infinity,
        color: context.theme.lightGrey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.not_interested, color: context.theme.grey2, size: 40),
            Text("None", style: context.theme.textTheme.paragraph5Dark),
          ],
        ),
      );
    }
  }

  void _onRadioButtonTap(int? index) {
    if (index != null) {
      setState(() {
        _groupValue = index;
      });
      widget.onChange(index);
    }
  }
}

class ImageRadioOption {
  final String? imageUrl;
  final String? title;
  final bool isDefault;

  ImageRadioOption({
    required this.imageUrl,
    this.title,
    this.isDefault = false,
  });
}
