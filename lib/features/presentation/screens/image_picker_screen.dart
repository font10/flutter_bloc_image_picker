import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_image_picker/core/extensions/context_extension.dart';
import 'package:flutter_bloc_image_picker/core/extensions/text_extension.dart';
import 'package:flutter_bloc_image_picker/features/presentation/bloc/image_picker_bloc.dart';
import 'package:flutter_bloc_image_picker/features/presentation/widgets/molecule/select_an_image.dart';
import 'package:flutter_bloc_image_picker/features/presentation/widgets/molecule/select_image_source.dart';

class ImagePickerScreen extends StatelessWidget {
  const ImagePickerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(TextExtension.name, style: const TextStyle(color: Colors.white, fontSize: 16)),
        backgroundColor: Colors.grey.shade900,
        centerTitle: true,
      ),
      body: BlocBuilder<ImagePickerBloc, ImagePickerState>(
        builder: (context, state) {
          return Center(
            child: state.file == null
                ? const SelectAnImage(key: ValueKey('noimage'))
                : GestureDetector(
                    key: const ValueKey('image'),
                    onTap: () => context.bottomSheet(child: const SelectSourceImagePicker()),
                    child: Stack(
                      children: [
                        Image.file(File(state.file!.path)),
                        Positioned(
                          top: 8,
                          right: 8,
                          child: CircleAvatar(
                            backgroundColor: Colors.red.shade100,
                            child: IconButton(
                              icon: Icon(Icons.delete, color: Colors.red.shade300),
                              onPressed: () => context.read<ImagePickerBloc>().add(const ClearImageEvent()),
                            ),
                          ),
                        )
                      ],
                    )),
          );
        },
      ),
    );
  }
}
