import 'package:flutter/material.dart';
import 'package:flutter_folder_base_template/extension/build_helper_extension.dart';
import 'package:flutter_folder_base_template/helpers/alert_dialog.dart';
import 'package:flutter_folder_base_template/model/todo_model.dart';
import 'package:flutter_folder_base_template/screen/home/components/home_listview.dart';
import 'package:flutter_folder_base_template/screen/home/home_state/home_page_state.dart';
import 'package:flutter_folder_base_template/screen/home/widget/appbar_action_button.dart';
import 'package:flutter_folder_base_template/screen/home/widget/custom_search_delegate.dart';
import 'package:flutter_folder_base_template/utils/app_text_string.dart';
import 'package:flutter_datetime_picker_plus/flutter_datetime_picker_plus.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends homePageState {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppTextString.instance.appbarTitle),
        actions: [
          AppbarActionButton(
            onPress: () {
              _showSearchPage();
            },
            icons: Icons.search,
          ),
          AppbarActionButton(
            onPress: () {
              _showModalAddTask();
            },
            icons: Icons.add,
          ),
        ],
      ),
      body: mainlist.isNotEmpty
          ? HomeListview(
              liste: mainlist,
              onDelete: (data) {
                setState(() {
                  removeMainListitems(data);
                });
              },
            )
          : const Center(child: Text("Listeniz boş")),
    );
  }

  Future<void> _showModalAddTask() async {
    final taskName = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) => _AddTaskSheet(sheetContext: sheetContext),
    );

    if (!mounted || taskName == null) return;

    final trimmed = taskName.trim();
    if (trimmed.length < 3) {
      emptyAddTaskFieldsWarning(
        context,
        'Hata',
        'Görev adı en az 3 karakter olmalı',
      );
      return;
    }

    DatePicker.showTimePicker(
      context,
      showSecondsColumn: false,
      onConfirm: (time) {
        if (!mounted) return;
        setState(() {
          addMainListItem(
            TodoModel.created(todoName: trimmed, createdAt: time),
          );
          emptyAddTaskFieldsWarning(
            context,
            'Başarılı',
            'Tebrikler Yeni Görev Eklediniz',
          );
        });
      },
    );
  }

  Future<void> _showSearchPage() async {
    await showSearch(
      context: context,
      delegate: CustomSearchDelegate(
        onDelete: (data) => removeMainListitems(data),
        allTaskList: mainlist,
      ),
    );
    if (!mounted) return;
    setState(() {});
  }
}

class _AddTaskSheet extends StatefulWidget {
  const _AddTaskSheet({required this.sheetContext});

  final BuildContext sheetContext;

  @override
  State<_AddTaskSheet> createState() => _AddTaskSheetState();
}

class _AddTaskSheetState extends State<_AddTaskSheet> {
  String? _errorText;

  void _submit(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) {
      setState(() => _errorText = 'Görev adı boş bırakılamaz');
      return;
    }
    Navigator.pop(widget.sheetContext, trimmed);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: context.md.size.width,
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 12,
        bottom: context.md.viewInsets.bottom + 12,
      ),
      child: TextField(
        autofocus: true,
        textInputAction: TextInputAction.done,
        onChanged: (_) {
          if (_errorText != null) {
            setState(() => _errorText = null);
          }
        },
        onSubmitted: _submit,
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: AppTextString.instance.addTaskTextViewHint,
          errorText: _errorText,
        ),
      ),
    );
  }
}
