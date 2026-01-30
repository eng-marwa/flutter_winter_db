import 'package:flutter/material.dart';
import 'package:flutter_winter_db/db/crud.dart';
import 'package:flutter_winter_db/model/note.dart';
import 'package:flutter_winter_db/resources/app_colors.dart';
import 'package:flutter_winter_db/utils/date_time_manager.dart';
import 'package:flutter_winter_db/utils/extensions/context_extension.dart';
import 'package:flutter_winter_db/widgets/edit_form.dart';
import 'package:flutter_winter_db/widgets/empty_view.dart';

class NotesView extends StatelessWidget {
  const NotesView({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<Note>>(
      valueListenable: Crud.instance.notesNotifier,
      builder: (context, notes, child) => notes.isEmpty
          ? EmptyView()
          : ListView.separated(separatorBuilder: (context, index) => SizedBox(height: 5,),
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: notes.length,
              itemBuilder: (context, index) => Dismissible(
                direction: DismissDirection.startToEnd,
                onDismissed: (direction) =>
                    direction == DismissDirection.startToEnd
                    ? Crud.instance.deleteNote(notes[index].id!)
                    : null,
                background: Container(
                  decoration: BoxDecoration(
                    color: AppColors.redColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(Icons.delete, color: Colors.white),
                ),
                key: UniqueKey(),
                child: ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  tileColor: Color(int.parse(notes[index].color!)),
                  onTap: () => _showEditDialog(context, notes[index]),
                  leading: Container(
                    height: 10,
                    width: 10,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.teal,
                    ),
                  ),
                  title: Text(notes[index].title),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(notes[index].text),
                      SizedBox(height: 4),
                      Text(DateTimeManager.formatDateTime(notes[index].date)),
                    ],
                  ),
                ),
              ),
            ),
    );
  }

  void _showEditDialog(BuildContext context, Note note) {
    context.showAppDialog(
      title: 'Edit Note',
      content: EditForm(note: note),
    );
  }
}
