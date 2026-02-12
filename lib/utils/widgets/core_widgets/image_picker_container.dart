import 'dart:io';

import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:muebly/exports.dart';

enum ImagePickerMode { idCard, selfie }

class ImagePickerContainer extends StatefulWidget {
  const ImagePickerContainer({
    required this.placeholderSvgPath,
    required this.mode,
    super.key,
    this.size = 120,
    this.allowGallery = true,
    this.allowCamera = true,
    this.onImagePicked,
    this.shape = BoxShape.rectangle,
    this.fit = BoxFit.fill,
    this.backgroundColor,
    this.text,
  });

  final String placeholderSvgPath;
  final double size;
  final bool allowGallery;
  final bool allowCamera;
  final void Function(XFile?)? onImagePicked;
  final BoxShape shape;
  final BoxFit fit;
  final Color? backgroundColor;
  final String? text;
  final ImagePickerMode mode;

  @override
  State<ImagePickerContainer> createState() => _ImagePickerContainerState();
}

class _ImagePickerContainerState extends State<ImagePickerContainer> {
  CroppedFile? _croppedImage;
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage() async {
    final options = <_ImageSourceOption>[];
    if (widget.allowCamera) {
      options.add(_ImageSourceOption('Camera', ImageSource.camera));
    }
    if (widget.allowGallery) {
      options.add(_ImageSourceOption('Gallery', ImageSource.gallery));
    }

    ImageSource? source;
    if (options.length == 1) {
      source = options.first.source;
    } else {
      source = await showModalBottomSheet<ImageSource>(
        context: context,
        builder: (context) => SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: options
                .map(
                  (option) => ListTile(
                    leading: Icon(
                      option.label == 'Camera'
                          ? Icons.camera_alt
                          : Icons.photo_library,
                    ),
                    title: Text(option.label),
                    onTap: () => Navigator.of(context).pop(option.source),
                  ),
                )
                .toList(),
          ),
        ),
      );
    }
    if (source != null) {
      final image = await _picker.pickImage(source: source);
      if (image != null) {
        // Crop the image based on mode
        final cropped = await ImageCropper().cropImage(
          sourcePath: image.path,
          aspectRatio: widget.mode == ImagePickerMode.selfie
              ? const CropAspectRatio(ratioX: 1, ratioY: 1)
              : const CropAspectRatio(
                  ratioX: 3,
                  ratioY: 2,
                ), // any aspect ratio for idCard
          uiSettings: [
            AndroidUiSettings(
              toolbarColor: Colors.blue,
              toolbarTitle: 'Crop Image',
              hideBottomControls: false,
              initAspectRatio: widget.mode == ImagePickerMode.selfie
                  ? CropAspectRatioPreset.square
                  : CropAspectRatioPreset.ratio3x2,
              aspectRatioPresets: [
                CropAspectRatioPreset.square,
                CropAspectRatioPreset.ratio4x3,
                CropAspectRatioPreset.ratio16x9,
                CropAspectRatioPreset.ratio3x2,
              ],
            ),
            IOSUiSettings(
              title: 'Crop Image',
              aspectRatioLockEnabled: widget.mode == ImagePickerMode.selfie,
            ),
          ],
        );
        if (cropped != null) {
          setState(() {
            _croppedImage = cropped;
          });
          if (widget.onImagePicked != null) {
            widget.onImagePicked!(XFile(cropped.path));
          }
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _pickImage,
      child: Container(
        width: widget.size,
        height: widget.size,
        decoration: BoxDecoration(
          color: widget.backgroundColor ?? Colors.grey,
          shape: widget.shape,
          borderRadius: const BorderRadius.all(Radius.circular(24)),
          border: Border.all(
            color: Colors.grey,
          ),
        ),
        child: _croppedImage == null
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      widget.placeholderSvgPath,
                    ),
                    if (widget.text != null) ...[
                      const SizedBox(height: 8),
                      Text(
                        widget.text!,
                        style: context.b2.copyWith(
                          color: Colors.grey,
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ],
                ),
              )
            : ClipRRect(
                borderRadius: widget.shape == BoxShape.circle
                    ? BorderRadius.circular(widget.size / 2)
                    : BorderRadius.circular(12),
                child: Image.file(
                  File(_croppedImage!.path),
                  width: widget.size,
                  height: widget.size,
                  fit: widget.fit,
                ),
              ),
      ),
    );
  }
}

class _ImageSourceOption {
  _ImageSourceOption(this.label, this.source);

  final String label;
  final ImageSource source;
}
