import 'package:flutter/material.dart';
import 'package:flutter_winter_db/common_widgets/app_text_field.dart';
import 'package:flutter_winter_db/db/crud.dart';
import 'package:flutter_winter_db/model/note.dart';
import 'package:flutter_winter_db/utils/date_time_manager.dart';
import 'package:flutter_winter_db/utils/extensions/context_extension.dart';
import 'package:flutter_winter_db/utils/validation_util.dart';

class EditForm extends StatefulWidget {
  const EditForm({super.key, required this.note});

  final Note note;

  @override
  State<EditForm> createState() => _EditFormState();
}

class _EditFormState extends State<EditForm> {
  final GlobalKey<FormState> _editFormKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _textController = TextEditingController();

  @override
  void initState() {
    _titleController.text = widget.note.title;
    _textController.text = widget.note.text;
    super.initState();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _editFormKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AppTextField(
            hint: 'Note Title',
            controller: _titleController,
            validator: (value) => ValidationUtil.validateInput(value!),
          ),
          SizedBox(height: 10),
          AppTextField(
            hint: 'Note Text',
            controller: _textController,
            validator: (value) => ValidationUtil.validateInput(value!),
          ),
          SizedBox(height: 30),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text('Cancel'),
              ),
              SizedBox(height: 10),
              TextButton(
                onPressed: () {
                  if (_editFormKey.currentState!.validate()) {
                    Note note = widget.note.copyWith(
                      title: _titleController.text,
                      text: _textController.text,
                      updatedDate: DateTimeManager.currentDateTime(),
                    );
                    _editNote(context, note);
                    Navigator.pop(context);
                  }
                },
                child: Text('Update'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _editNote(BuildContext context, Note note) async {
    int row = await Crud.instance.updateNote(note);
    if (row > 0) {
      if (!context.mounted) return;
      context.showSnackBar('Note updated successfully');
    }
  }
}
