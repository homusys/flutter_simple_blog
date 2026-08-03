import 'package:flutter/material.dart';

enum _MenuAction { edit, delete }

class ItemActionMenu extends StatelessWidget {
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const ItemActionMenu({
    super.key,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<_MenuAction>(
      icon: Icon(Icons.more_vert_rounded),
      onSelected: (action) {
        switch (action) {
          case _MenuAction.edit:
            onEdit();
            break;
          case _MenuAction.delete:
            onDelete();
            break;
        }
      },
      itemBuilder: (context) => const [
        PopupMenuItem(
          height: 36,
          value: _MenuAction.edit,
          child: ListTile(
            leading: Icon(Icons.edit),
            title: Text('Edit'),
            contentPadding: EdgeInsets.zero,
            dense: true,
          ),
        ),
        PopupMenuItem(
          height: 36,
          value: _MenuAction.delete,
          child: ListTile(
            leading: Icon(Icons.delete),
            title: Text('Delete'),
            contentPadding: EdgeInsets.zero,
            dense: true,
          ),
        ),
      ],
    );
  }
}
