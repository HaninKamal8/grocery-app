

import 'package:flutter/material.dart';
import 'package:projectt/Helpers/AppButton.dart';
import 'package:projectt/Helpers/AppOutlinedButton.dart';

import 'ordersData.dart';
import 'ordersWidgets.dart';
import 'package:projectt/Helpers/AppColors.dart';




class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> {
  final Color orange = AppColors.primaryColor;
  final Color brown = AppColors.darkBrownColor;

  String selectedFilter = 'All';

  final List<Map<String, dynamic>> orders = OrdersData.orders;

  List<Map<String, dynamic>> get filteredOrders {
    if (selectedFilter == 'All') return orders;

    return orders.where((order) {
      final status = orderValue(order['status']);

      if (selectedFilter == 'Processing') {
        return status == 'On the way' ||
            status == 'Processing';
      }

      return status == selectedFilter;
    }).toList();
  }

  Color statusColor(String status) {
    if (status == 'Delivered') return AppColors.deliveredColor;
    if (status == 'Cancelled') return AppColors.deleteColor;
    return orange;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.whiteColor,

      appBar: AppBar(
        backgroundColor: AppColors.whiteColor,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'My Orders',
          style: TextStyle(
            color: orange,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 20),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: orange.withOpacity(0.09),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.receipt_long,
                    color: orange,
                    size: 35,
                  ),

                  const SizedBox(width: 15),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${orders.length} Orders',
                        style: TextStyle(
                          color: brown,
                          fontSize: 19,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 4),

                      Text(
                        'View and track your orders',
                        style: TextStyle(
                          color: brown.withOpacity(0.7),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          SizedBox(
            height: 45,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
              ),
              children: [
                'All',
                'Processing',
                'Delivered',
                'Cancelled',
              ].map((filter) {
                final isSelected = selectedFilter == filter;

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedFilter = filter;
                    });
                  },
                  child: Container(
                    margin: const EdgeInsets.only(right: 10),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                    ),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: isSelected ? orange : AppColors.whiteColor,
                      borderRadius: BorderRadius.circular(25),
                      border: Border.all(
                        color: isSelected
                            ? orange
                            : AppColors.lightBorderColor,
                      ),
                    ),
                    child: Text(
                      filter,
                      style: TextStyle(
                        color: isSelected ? AppColors.whiteColor : brown,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),

          const SizedBox(height: 15),

          Expanded(
            child: filteredOrders.isEmpty
                ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.receipt_long_outlined,
                    size: 65,
                    color: AppColors.mediumGreyColor,
                  ),

                  const SizedBox(height: 12),

                  Text(
                    'No orders found',
                    style: TextStyle(
                      color: brown,
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            )
                : ListView.builder(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 5,
              ),
              itemCount: filteredOrders.length,
              itemBuilder: (context, index) {
                final order = filteredOrders[index];

                final List items = order['items'] is List
                    ? order['items'] as List
                    : [];

                final status = orderValue(order['status']);

                return Container(
                  margin: const EdgeInsets.only(bottom: 18),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.whiteColor,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: AppColors.softGreyColor,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.shadowColor,
                        blurRadius: 10,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            orderValue(order['id']),
                            style: TextStyle(
                              color: brown,
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: statusColor(status)
                                  .withOpacity(0.12),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              status,
                              style: TextStyle(
                                color: statusColor(status),
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 8),

                      Text(
                        orderValue(order['date']),
                        style: TextStyle(
                          color: AppColors.darkBrownColor,
                          fontSize: 13,
                        ),
                      ),

                      const SizedBox(height: 12),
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
                        mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Total Amount',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          Text(
                            '${orderValue(order['total'])} EGP',
                            style: TextStyle(
                              color: orange,
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 15),

                      Row(
                        children: [
                          Expanded(
                            child: AppOutlinedButton(
                              text: 'View Details',
                              onPressed: () {
                                showOrderDetails(
                                  context,
                                  order,
                                  orange,
                                  brown,
                                );
                              },
                            ),
                          ),

                          const SizedBox(width: 10),

                          Expanded(
                            child: AppButton(
                              text: status == 'Delivered'
                                  ? 'Buy Again'
                                  : status == 'Cancelled'
                                  ? 'Order Again'
                                  : 'Track Order',
                              onPressed: () {},
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
