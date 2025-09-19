import 'dart:io';

class Noodle {
  String name;
  double price;

  Noodle(this.name, this.price);
}

void main() {
  List<Noodle> menu = [
    Noodle('نودلز بالخضار', 3.5),
    Noodle('نودلز بالدجاج', 4.0),
    Noodle('نودلز باللحم', 4.5),
    Noodle('نودلز حار جداً', 3.8),
  ];

  print('🍜 مرحباً بك في مطعم النودلز!');
  print('📋 القائمة:');
  for (int i = 0; i < menu.length; i++) {
    print('${i + 1}. ${menu[i].name} - \$${menu[i].price}');
  }

  stdout.write('\n🔢 اختر رقم النودلز الذي تريده: ');
  int? choice = int.tryParse(stdin.readLineSync()!);

  if (choice == null || choice < 1 || choice > menu.length) {
    print('❌ اختيار غير صالح. حاول مرة أخرى.');
    return;
  }

  Noodle selected = menu[choice - 1];
  stdout.write('🧮 كم عدد الأطباق التي تريد؟ ');
  int? quantity = int.tryParse(stdin.readLineSync()!);

  if (quantity == null || quantity < 1) {
    print('❌ الكمية غير صالحة.');
    return;
  }

  double total = selected.price * quantity;
  print('\n✅ تم تأكيد طلبك: ${quantity} × ${selected.name}');
  print('💰 السعر الإجمالي: \$${total.toStringAsFixed(2)}');
  print('🎉 شكراً لزيارتك مطعم النودلز!');
}