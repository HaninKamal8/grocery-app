
import 'package:flutter/material.dart';
import 'package:projectt/Helpers/AppColors.dart';

String orderValue(dynamic data) => data?.toString() ?? '';

class OrderProductRow extends StatelessWidget {
  final dynamic item;
  final Color orange;
  final Color brown;

  const OrderProductRow({
    super.key,
    required this.item,
    required this.orange,
    required this.brown,
  });

  Widget productImage(String path, {double size = 55}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Image.asset(
        path,
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            width: size,
            height: size,
            color: orange.withOpacity(0.08),
            child: Icon(
              Icons.shopping_basket_outlined,
              color: orange,
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final product = item is Map ? item : {};
    final image = orderValue(product['image']);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          productImage(image),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  orderValue(product['name']),
                  style: TextStyle(
                    color: brown,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  'Qty: ${orderValue(product['quantity'])}',
                  style: TextStyle(
                    color: AppColors.darkBrownColor,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),

          Text(
            '${orderValue(product['price'])} EGP',
            style: TextStyle(
              color: brown,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

void showOrderDetails(
    BuildContext context,
    Map<String, dynamic> order,
    Color orange,
    Color brown,
    ) {
  final List items = order['items'] is List
      ? order['items'] as List
      : [];

  showModalBottomSheet(
    context: context,
    backgroundColor: AppColors.whiteColor,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(25),
      ),
    ),
    builder: (context) {
      return Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 45,
                height: 5,
                decoration: BoxDecoration(
                  color: AppColors.lightBorderColor,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),

            const SizedBox(height: 20),

            Text(
              'Order Details',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: brown,
              ),
            ),

            const SizedBox(height: 12),

            Text(
              'Order ${orderValue(order['id'])}',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 5),

            Text(
              orderValue(order['date']),
              style: TextStyle(
                color: AppColors.darkBrownColor,
              ),
            ),

            const SizedBox(height: 15),
            const Divider(),

            ...items.map(
                  (item) => OrderProductRow(
                item: item,
                orange: orange,
                brown: brown,
              ),
            ),

            const Divider(),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Total',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text(
                  '${orderValue(order['total'])} EGP',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: orange,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),
          ],
        ),
      );
    },
  );
}
