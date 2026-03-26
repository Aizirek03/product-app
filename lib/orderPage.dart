import 'package:flutter/material.dart';
import 'package:productapp/%20%20orderSuccessPage.dart';

class OrderPage extends StatelessWidget {
  final String productTitle;

  OrderPage({required this.productTitle});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Заказ и оплата')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Ваш заказ: ',
              style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 8),
            Text(productTitle),
            SizedBox(height: 24),
            Text(
              'Спососбы оплаты',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            ListTile(
              leading: Icon(Icons.credit_card),
              title: Text('Банковская карта'),
            ),

            ListTile(
              leading: Icon(Icons.account_balance_wallet),
              title: Text('Электронный кошелек'),
            ),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
              Navigator.pushReplacement(
              context,
              MaterialPageRoute(
             builder: (_) => OrderSuccessPage(
             productTitle: productTitle,
             ),
           ),
          );
        },
                child: Text('Оплатить'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
