import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_image_picker/core/extensions/context_extension.dart';
import 'package:flutter_bloc_image_picker/features/presentation/bloc/image_picker_bloc.dart';
import 'package:flutter_bloc_image_picker/features/presentation/widgets/molecule/select_image_source.dart';

class ImagePreview extends StatelessWidget {
  final String filePath;
  const ImagePreview({required this.filePath, super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      key: const ValueKey('image'),
      onTap: () => context.bottomSheet(child: const SelectSourceImagePicker()),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minWidth: 100, minHeight: 100),
        child: Stack(
          children: [
            Image.file(File(filePath)),
            Positioned(
              top: 8,
              right: 8,
              child: CircleAvatar(
                backgroundColor: Colors.red.shade100,
                child: IconButton(
                  key: const ValueKey('delete_image'),
                  icon: Icon(Icons.delete, color: Colors.red.shade300),
                  onPressed: () => context.read<ImagePickerBloc>().add(const ClearImageEvent()),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
