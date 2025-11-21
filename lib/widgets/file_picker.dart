import 'dart:convert';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:my_doctor_app/theme/app_theme.dart';
import 'button.dart';

class ChooseFilePicker extends StatefulWidget {
  final String title;
  final bool isButton;
  final bool isScanner;
  final String? filePath;
  final String type;
  final void Function(Uint8List fileData) onFileSelected;

  const ChooseFilePicker({
    required this.title,
    required this.onFileSelected,
    this.isButton = false,
    this.isScanner = false,
    this.filePath,
    required this.type,
    Key? key,
  }) : super(key: key);

  @override
  State<ChooseFilePicker> createState() => _ChooseFilePickerState();
}

class _ChooseFilePickerState extends State<ChooseFilePicker> {
  String filePath = "";
  bool isLoading = false;

  @override
  void initState() {
    if (widget.filePath != null) filePath = widget.filePath!;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.grey.shade200,
      child: ListTile(
        iconColor: Colors.black,
        trailing: isLoading
            ? const SizedBox(
                width: 12,
                height: 12,
                child: CircularProgressIndicator(),
              )
            : null,
        onTap: showChooseDialog,
        title: Text(filePath.isNotEmpty ? "" : widget.title,
            style: context.textTheme.labelLarge),
        subtitle: filePath.isNotEmpty
            ? Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    filePath.split("/").last,
                    style: context.textTheme.labelLarge,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      CustomTextBtn(
                        onPressed: showChooseDialog,
                        text: "Change",
                      ),
                    ],
                  )
                ],
              )
            : null,
        leading: filePath.isEmpty
            ? const Icon(Icons.upload)
            : const Icon(
                Icons.add_task,
                color: Colors.green,
              ),
      ),
    );
  }
  var result;
  void showChooseDialog() async {
     result = await pickFile();
    if (result != null) widget.onFileSelected(result);
  }

  Future<Uint8List?> pickFile() async {
    Uint8List? fileData;
    if (kIsWeb) {
      FilePickerResult? result = await FilePicker.platform.pickFiles();

      if (result != null) {
        fileData = result.files.first.bytes;
      }
      return fileData;
    }
    var result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowMultiple: false,
      withData: true,
      withReadStream: true,
      allowCompression: true,
      allowedExtensions: ['png', 'jpeg', 'jpg'],
    );

    if (result != null) {
      setState(() {
        isLoading = true;
      });
      filePath = result.files.first.path ?? "";
      fileData = result.files.first.bytes;
      setState(() {
        isLoading = false;
      });
    }

    return fileData;
  }
}
