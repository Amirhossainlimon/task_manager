import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:project_app/app.dart'; // নিশ্চিত করুন আপনার মূল অ্যাপ উইজেটটি যে ফাইলে আছে সেটি ইমপোর্ট করা

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    // আপনার প্রধান অ্যাপ উইজেটের নাম যদি TaskManagerApp হয়, তবে সেটি এখানে দিন
    // ধরুন আপনার অ্যাপ উইজেটের নাম TaskManagerApp
    await tester.pumpWidget(const TaskManagerApp());

    // যেহেতু এটি একটি ডিফল্ট টেস্ট, আপনি চাইলে এটি ডিলিটও করে দিতে পারেন
    // যদি আপনি কাস্টম টেস্টিং না করেন।
  });
}