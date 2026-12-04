import 'package:flutter/material.dart';
import 'package:untitled2/core/helpers/order_item.dart';

/// Flutter code sample for [TabBar].

void main() => runApp(const Orders());

class Orders extends StatelessWidget {
  const Orders({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: TabBarExample());
  }
}

class TabBarExample extends StatelessWidget {
  const TabBarExample({super.key});
  static const List<String> orderNumber = ['Order #345' , 'Order #346' , 'Order #347'];
  static const List<String> orderStatus = ['Delivered' , 'Cancelled' , 'Delivered'];
  static const List<int> stausColor = [0xff00ff00 , 0xffff0000 , 0xff00ff00];
  static const List<String> orderDate = ['October 26, 2014','October 14, 2016','July 26, 2017'];
  static const List<String> orderPrice = [r'$700' , r'$452' ,r'$281'];




  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      initialIndex: 1,
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Orders', style: TextStyle(fontSize: 24 , fontWeight: FontWeight.bold , color: Color(0xffFF5E00)),),
          centerTitle: true,
          bottom: const TabBar(
            indicatorColor: Color(0xffFF5E00),
            unselectedLabelColor: Color(0xff6D3805),
            labelColor: Color(0xffFF5E00),


            tabs: <Widget>[
              Tab(text: 'Ongoing', ),
              Tab(text: 'History',),
              
            ],
          ),
        ),
        body:  TabBarView(
          children: <Widget>[
            Center(child: Text("No Items")),
            ListView.builder(
                itemCount: orderNumber.length ,
                itemBuilder: (context, index) => OrderItem(orderDate: orderDate[index], orderNumber: orderNumber[index], orderPrice: orderPrice[index], orderStatus: orderStatus[index], statusColor: stausColor[index]),
            )


          ],
        ),
      ),
    );
  }
}