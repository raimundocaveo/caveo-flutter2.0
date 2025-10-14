import 'dart:io';

import 'package:flutter/material.dart';

import '../../tokens.dart';

enum FileInputType { document, image, any }

class FileInput extends StatelessWidget {
  final bool isSelected;
  final String fileName;
  final Function() onTap;
  final Function()? onClear;
  final File? selectedFile;
  final String? placeholder;

  const FileInput({
    Key? key,
    required this.isSelected,
    required this.fileName,
    required this.onTap,
    this.onClear,
    this.selectedFile,
    this.placeholder,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
        decoration: BoxDecoration(
          color: isSelected ? Colors.white : const Color(0xFFF0F5FF),
          borderRadius: BorderRadius.circular(16),
          border: isSelected
              ? Border.all(color: Tokens.colors.neutral.s300)
              : Border.all(color: Tokens.colors.brand.s300),
        ),
        child: isSelected
            ? Row(
                children: [
                  SizedBox(
                    width: 24,
                    height: 24,
                    child: Icon(
                      Icons.description_outlined,
                      color: Tokens.colors.brand.s500,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      fileName,
                      style: Tokens.typography.paragraph01Medium.copyWith(
                        color: Tokens.colors.neutral.s900,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (onClear != null)
                    InkWell(
                      onTap: onClear,
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        width: 20,
                        height: 20,
                        decoration: BoxDecoration(
                          color: Tokens.colors.neutral.s700,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.close,
                          color: Colors.white,
                          size: 18,
                        ),
                      ),
                    ),
                ],
              )
            : Center(
                child: Text(
                  placeholder ?? 'Selecionar arquivo',
                  style: Tokens.typography.paragraph01Medium.copyWith(
                    color: Tokens.colors.brand.s500,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
      ),
    );
  }
}
