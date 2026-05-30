import '../models/product.dart';

List<Product> products = [
  // خواتم

  Product(
    id: '1',
    name: 'خاتم ذهبي فراشة',
    image: 'assets/images/ring1.jpg',
    price: 50,
    description: 'خاتم ذهبي فاخر شكل فراشة',
    category: 'Rings',
  ),

  Product(
    id: '2',
    name: 'خاتم ذهبي راقي',
    image: 'assets/images/ring2.jpg',
    price: 45,
    description: 'خاتم ذهبي راقي شكل قلب',
    category: 'Rings',
  ),

  Product(
    id: '3',
    name: 'خاتم أنيق',
    image: 'assets/images/ring3.jpg',
    price: 80,
    description: 'خاتم ذهبي أنيق وفاخر',
    category: 'Rings',
  ),

  Product(
    id: '4',
    name: 'خاتم فاخر',
    image: 'assets/images/ring4.jpg',
    price: 55,
    description: 'تصميم عصري مطلي بالذهب',
    category: 'Rings',
  ),

  Product(
    id: '5',
    name: 'خاتم ملكي',
    image: 'assets/images/ring5.jpg',
    price: 95,
    description: 'تصميم فاخر وعصري',
    category: 'Rings',
  ),

  Product(
    id: '6',
    name: 'خاتم ناعم',
    image: 'assets/images/ring6.jpg',
    price: 40,
    description: 'مناسب لجميع المناسبات',
    category: 'Rings',
  ),

  // ساعات

  Product(
    id: '7',
    name: 'ساعة أنيقة',
    image: 'assets/images/watch1.jpg',
    price: 120,
    description: 'ساعة أنيقة بتصميم راقي',
    category: 'Watches',
  ),

  Product(
    id: '8',
    name: 'ساعة يد نسائية',
    image: 'assets/images/watch2.jpg',
    price: 150,
    description: 'ساعة يد نسائية مربعة',
    category: 'Watches',
  ),

  Product(
    id: '9',
    name: 'ساعة ذهبية راقية',
    image: 'assets/images/watch3.jpg',
    price: 130,
    description: 'تصميم راقي وعصري',
    category: 'Watches',
  ),

  Product(
    id: '10',
    name: 'ساعة عصرية',
    image: 'assets/images/watch4.jpg',
    price: 110,
    description: 'مميزة وأنيقة ومناسبة للمناسبات',
    category: 'Watches',
  ),

  Product(
    id: '11',
    name: 'ساعة نسائية راقية',
    image: 'assets/images/watch5.jpg',
    price: 180,
    description: 'فخامة عالية وشكل مميز',
    category: 'Watches',
  ),

  Product(
    id: '12',
    name: 'ساعة دائرية مميزة',
    image: 'assets/images/watch6.jpg',
    price: 140,
    description: 'ستايل فاخر',
    category: 'Watches',
  ),

  // أساور

  Product(
    id: '13',
    name: 'سوار ذهبي',
    image: 'assets/images/bracelet1.jpg',
    price: 60,
    description: 'سوار فاخر',
    category: 'Bracelets',
  ),

  Product(
    id: '14',
    name: 'سوار ذهبي فاخر',
    image: 'assets/images/bracelet2.jpg',
    price: 55,
    description: 'تصميم أنيق وفاخر',
    category: 'Bracelets',
  ),

  Product(
    id: '15',
    name: 'سوار أنيق',
    image: 'assets/images/bracelet3.jpg',
    price: 85,
    description: 'فخامة استثنائية',
    category: 'Bracelets',
  ),

  Product(
    id: '16',
    name: 'سوار ناعم',
    image: 'assets/images/bracelet4.jpg',
    price: 50,
    description: 'للاستخدام اليومي',
    category: 'Bracelets',
  ),

  Product(
    id: '17',
    name: 'سوار ملكي',
    image: 'assets/images/bracelet5.jpg',
    price: 90,
    description: 'تصميم راقٍ وعصري',
    category: 'Bracelets',
  ),

  Product(
    id: '18',
    name: 'سوار شكل قلب',
    image: 'assets/images/bracelet6.jpg',
    price: 65,
    description: 'إطلالة أنيقة وراقية',
    category: 'Bracelets',
  ),

  // سلاسل

  Product(
    id: '19',
    name: 'سلسلة ذهبية',
    image: 'assets/images/chain1.jpg',
    price: 70,
    description: 'سلسلة فاخرة',
    category: 'Necklaces',
  ),

  Product(
    id: '20',
    name: 'سلسلة بشكل ورد',
    image: 'assets/images/chain2.jpg',
    price: 60,
    description: 'تصميم أنيق وجميل',
    category: 'Necklaces',
  ),

  Product(
    id: '21',
    name: 'سلسلة ناعمة',
    image: 'assets/images/chain3.jpg',
    price: 95,
    description: 'فخامة مطلقة وشكل راقي',
    category: 'Necklaces',
  ),

  Product(
    id: '22',
    name: 'سلسلة عصرية',
    image: 'assets/images/chain4.jpg',
    price: 75,
    description: 'تصميم راقي وجذاب',
    category: 'Necklaces',
  ),

  Product(
    id: '23',
    name: 'سلسلة ملكية',
    image: 'assets/images/chain5.jpg',
    price: 100,
    description: 'إطلالة ملكية',
    category: 'Necklaces',
  ),

  Product(
    id: '24',
    name: 'سلسلة ناعمة',
    image: 'assets/images/chain6.jpg',
    price: 65,
    description: 'سلسلة ناعمة بشكل قلب',
    category: 'Necklaces',
  ),

  // حلق

  Product(
    id: '25',
    name: 'حلق ذهبي',
    image: 'assets/images/earring1.jpg',
    price: 40,
    description: 'حلق أنيق',
    category: 'Earrings',
  ),

  Product(
    id: '26',
    name: 'حلق ملكي فاخر',
    image: 'assets/images/earring2.jpg',
    price: 35,
    description: 'تصميم راقٍ وجذاب',
    category: 'Earrings',
  ),

  Product(
    id: '27',
    name: 'حلق راقية',
    image: 'assets/images/earring3.jpg',
    price: 70,
    description: 'فخامة مميزة',
    category: 'Earrings',
  ),

  Product(
    id: '28',
    name: 'حلق ناعمة',
    image: 'assets/images/earring4.jpg',
    price: 50,
    description: 'إطلالة ناعمة',
    category: 'Earrings',
  ),

  Product(
    id: '29',
    name: 'حلق دائري ناعم',
    image: 'assets/images/earring5.jpg',
    price: 75,
    description: 'تصميم فاخر وأنيق',
    category: 'Earrings',
  ),

  Product(
    id: '30',
    name: 'حلق عصري',
    image: 'assets/images/earring6.jpg',
    price: 45,
    description: 'مناسب لكل الأوقات',
    category: 'Earrings',
  ),
];
