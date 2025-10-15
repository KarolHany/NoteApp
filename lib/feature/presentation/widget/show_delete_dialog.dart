import 'package:flutter/material.dart';
import 'package:noteapp/feature/presentation/widget/show_snak_bar.dart';

@override
void showDeleteDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: Row(
          children: const [
            Icon(Icons.warning, color: Colors.orange),
            SizedBox(width: 8),
            Text("تأكيد الحذف"),
          ],
        ),
        content: const Text(
          "هل أنت متأكد من حذف هذه الملاحظة؟\n"
          "لا يمكن التراجع عن هذا الإجراء.",
          textAlign: TextAlign.right,
        ),
        actionsAlignment: MainAxisAlignment.spaceBetween,
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text("إلغاء", style: TextStyle(color: Colors.purple)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              Navigator.pop(context);
              showSnackBarMessage(
                context,
                "تم حذف الملاحظة",
                backgroundColor: Colors.green,
              );
            },
            child: const Text("حذف"),
          ),
        ],
      );
    },
  );
}
