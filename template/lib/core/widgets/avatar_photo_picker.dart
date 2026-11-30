import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../constants/app_config.dart';
import '../constants/app_sizes.dart';
import '../theme/app_colors.dart';
import '../theme/app_text.dart';
import '../utils/context_extensions.dart';
import '../constants/app_icons.dart';
import '../widgets/app_icon.dart';

/// Asks camera or gallery, then returns the chosen photo, resized.
/// Null when the user cancels.
abstract final class AvatarPhotoPicker {
  static final ImagePicker _picker = ImagePicker();

  static Future<Uint8List?> pick(BuildContext context) async {
    final source = await _askSource(context);
    if (source == null) return null;

    final file = await _picker.pickImage(
      source: source,
      maxWidth: AppConfig.avatarMaxWidth,
      maxHeight: AppConfig.avatarMaxWidth,
      imageQuality: AppConfig.avatarQuality,
      preferredCameraDevice: CameraDevice.front,
    );
    return file?.readAsBytes();
  }

  static Future<ImageSource?> _askSource(BuildContext context) {
    final l10n = context.l10n;
    final c = context.colors;
    return showModalBottomSheet<ImageSource>(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(bottom: AppSizes.md),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSizes.xl),
                child: Text(l10n.changePhoto, style: context.text.title),
              ),
              const SizedBox(height: AppSizes.sm),
              ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: AppSizes.xl),
                leading: AppIcon(AppIcons.camera, color: c.brandInk),
                title: Text(l10n.takePhoto),
                onTap: () => Navigator.pop(sheetContext, ImageSource.camera),
              ),
              ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: AppSizes.xl),
                leading: AppIcon(AppIcons.gallery, color: c.brandInk),
                title: Text(l10n.chooseFromGallery),
                onTap: () => Navigator.pop(sheetContext, ImageSource.gallery),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
