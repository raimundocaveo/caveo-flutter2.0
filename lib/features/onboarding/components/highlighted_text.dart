
import 'package:flutter/material.dart';
import '../../../support/styles/app_colors.dart';
import '../../../support/styles/app_fonts.dart';
import '../../../support/utils/constants.dart';

class HighlightedText extends StatelessWidget {
  final String text;
  const HighlightedText({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    final sentences = _checkText(text);
<<<<<<< HEAD
    final textScale = MediaQuery.of(context).textScaleFactor;

    return Padding(
        padding:
            EdgeInsets.only(bottom: textScale > 1.0 ? 56.0 * textScale : 0.0),
        child: RichText(
          textScaleFactor: textScale,
          text: TextSpan(
            children: sentences.map((sentence) {
              return TextSpan(
                text: sentence[Constants.sentenceKey],
                style: sentence[Constants.decoratedKey]
                    ? AppFonts.golosTextSemiBold(14, AppColors.green)
                    : AppFonts.golosTextRegular(14, AppColors.white01),
              );
            }).toList(),
          ),
        ));
=======
    final textScaleFactor = MediaQuery.of(context).textScaleFactor;
    final paddingBottom = textScaleFactor > 1.0 ? 56.0 * textScaleFactor : 0.0;

    return Padding(
      padding: EdgeInsets.only(bottom: paddingBottom),
      child: RichText(
      textScaleFactor: MediaQuery.of(context).textScaleFactor,
        text: TextSpan(
          children: sentences.map((sentence) {
            return TextSpan(
              text: sentence[Constants.sentenceKey],
              style: sentence[Constants.decoratedKey]
                  ? AppFonts.golosTextSemiBold(14, AppColors.green)
                  : AppFonts.golosTextRegular(14, AppColors.white01),
            );
          }).toList(),
        ),
      )
    );
>>>>>>> 96fa0d84115f1f76a4dbc3c8bd9aac42af074fd4
  }

  List<Map<String, dynamic>> _checkText(String text) {
    final sentences = <Map<String, dynamic>>[];

    const textMarker = '#';
    const breakLine = '\n';
    const isTextDecorated = false;

    if (!text.contains(textMarker)) {
      sentences.add({
        Constants.decoratedKey: isTextDecorated,
        Constants.sentenceKey: text
      });
      return sentences;
    } else if (text.contains(breakLine)) {
      final firstSentence = text.substring(0, text.indexOf(breakLine));
      final secondSentence = text.substring(text.lastIndexOf(breakLine));

      sentences.addAll(_splitText(firstSentence));
      sentences.add({
        Constants.decoratedKey: isTextDecorated,
        Constants.sentenceKey: '$breakLine$breakLine'
      });
      sentences.addAll(_splitText(secondSentence));
      return sentences;
    }

    return _splitText(text);
  }

  List<Map<String, dynamic>> _splitText(String text) {
    const splitPattern = '#';
    final sentences = <Map<String, dynamic>>[];

    text.split(splitPattern).forEach((sentence) {
      final formattedText = sentence.trim();

      if (formattedText.isEmpty) return;

      var isDecoratedText = false;
      final markedText = '#$formattedText#';
      if (text.contains(markedText)) isDecoratedText = true;

      sentences.add({
        Constants.decoratedKey: isDecoratedText,
        Constants.sentenceKey: formattedText,
      });
      sentences.add({
        Constants.decoratedKey: false,
        Constants.sentenceKey: ' ',
      });
    });

    return sentences;
  }
}
