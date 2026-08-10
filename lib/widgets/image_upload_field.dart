import 'package:flutter/material.dart';
import 'package:flutter_simple_blog/viewmodels/post_editor_viewmodel.dart';
import 'package:provider/provider.dart';

class ImageUploadField extends StatelessWidget {
  const ImageUploadField({super.key});

  Widget showImagesToUpload(BuildContext context, PostEditorViewModel vm) {
    if (!vm.hasImagesToUpload) {
      return SizedBox.shrink();
    }

    return SizedBox(
      height: 80,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            for (final file in vm.imagesToUpload!)
              Padding(
                padding: const EdgeInsets.all(4.0),
                child: Stack(
                  children: [
                    Image.memory(file.bytes!, width: 80, height: 80),
                    Positioned(
                      right: 0,
                      top: 0,
                      child: IconButton(
                        iconSize: 16,
                        onPressed: () => vm.removeImage(file),
                        icon: Icon(Icons.close),
                        padding: EdgeInsets.all(6),
                        constraints: BoxConstraints(),
                        style: IconButton.styleFrom(
                          backgroundColor: Colors.red,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<PostEditorViewModel>(
      builder: (context, viewModel, child) => Column(
        children: [
          showImagesToUpload(context, viewModel),
          TextButton(
            onPressed: () {
              viewModel.selectImages();
            },
            child: Text("Upload images"),
          ),
        ],
      ),
    );
  }
}
