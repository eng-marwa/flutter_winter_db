import 'package:flutter/material.dart';
import 'package:flutter_winter_db/common_widgets/app_text_field.dart';
import 'package:flutter_winter_db/constants/constants.dart';
import 'package:flutter_winter_db/db/crud.dart';
import 'package:flutter_winter_db/model/note.dart';
import 'package:flutter_winter_db/resources/app_button_styles.dart';
import 'package:flutter_winter_db/utils/date_time_manager.dart';
import 'package:flutter_winter_db/utils/enums/snackbar_type.dart';
import 'package:flutter_winter_db/utils/extensions/context_extension.dart';
import 'package:flutter_winter_db/utils/validation_util.dart';

class NoteForm extends StatefulWidget {
  const NoteForm({super.key});

  @override
  State<NoteForm> createState() => _NoteFormState();
}

class _NoteFormState extends State<NoteForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _textController = TextEditingController();
  int checkIndex = 0;

  @override
  void dispose() {
    _titleController.dispose();
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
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
          SizedBox(
            height: 50,
            child: ListView.separated(
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              itemCount: Constants.colors.length,
              itemBuilder: (context, index) => GestureDetector(
                onTap: () {
                  setState(() {
                    checkIndex = index;
                  });
                },
                child: Container(
                  width: 50,
                  color: Constants.colors[index],
                  child: checkIndex == index ? Icon(Icons.check) : null,
                ),
              ),
              separatorBuilder: (context, index) => SizedBox(width: 4),
            ),
          ),
          SizedBox(height: 30),
          ElevatedButton(
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                Note note = Note(
                  title: _titleController.text,
                  text: _textController.text,
                  date: DateTimeManager.currentDateTime(),
                  color: Constants.colors[checkIndex].value.toString(),
                );
                _addNewNote(note);
              }
            },
            style: AppButtonStyles.primaryButtonStyle,
            child: Text('Save Note'),
          ),
        ],
      ),
    );
  }

  Future<void> _addNewNote(Note note) async {
    int row = await Crud.instance.insertNote(note);
    if (row > 0) {
      //notify user
      if (!context.mounted) return;
      context.showSnackBar(
        'Note added successfully',
        type: SnackBarType.success,
      );
      //clear fields
      clearFields();
    }
  }

  void clearFields() {
    _titleController.clear();
    _textController.clear();
  }
}
