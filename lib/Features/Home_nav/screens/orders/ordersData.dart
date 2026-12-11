
class OrdersData {
  static final List<Map<String, dynamic>> orders = [
    {
      'id': '#GR-1024',
      'date': '10 Dec 2026',
      'status': 'On the way',
      'total': 245.0,
      'items': [
        {
          'name': 'Red Apple',
          'quantity': 2,
          'price': 30,
          'image': 'assets/images/apple.png',
        },
        {
          'name': 'Banana',
          'quantity': 3,
          'price': 15,
          'image': 'assets/images/banana.png',
        },
        {
          'name': 'Orange',
          'quantity': 2,
          'price': 20,
          'image': 'assets/images/orange.png',
        },
      ],
    },
    {
      'id': '#GR-1023',
      'date': '08 Dec 2026',
      'status': 'Delivered',
      'total': 150.0,
      'items': [
        {
          'name': 'Avocado',
          'quantity': 2,
          'price': 50,
          'image': 'assets/images/avocado.png',
        },
        {
          'name': 'Salmon',
          'quantity': 1,
          'price': 50,
          'image': 'assets/images/salmon.png',
        },
      ],
    },
    {
      'id': '#GR-1022',
      'date': '05 Dec 2026',
      'status': 'Cancelled',
      'total': 90.0,
      'items': [
        {
          'name': 'Banana',
          'quantity': 3,
          'price': 30,
          'image': 'assets/images/banana.png',
        },
      ],
    },
  ];
}
