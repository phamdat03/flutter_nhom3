import 'package:flutter/material.dart';

class MyPlace extends StatelessWidget {
  const MyPlace({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: myBody());
  }

  Widget myBody() {
    return Column(children: [block1(), block2(), block3(), block4()]);
  }

  Widget block1() {
    var src =
        "https://images.unsplash.com/photo-1559586616-361e18714958?q=80&w=1074&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D";
    return Image.network(src);
  }

  Widget block2() {
    var namePlace = "Hoang mạc Sahara";
    var addressPlace = "Châu Phi";
    var votePlace = "41";
    return Padding(
      padding: const EdgeInsets.all(30),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                namePlace,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 30),
              ),
              Text(addressPlace),
            ],
          ),
          Row(
            children: [
              Icon(Icons.star, color: Colors.red),
              Text(votePlace),
            ],
          ),
        ],
      ),
    );
  }

  Widget block3() {
    var color = Colors.blue;
    return Padding(
      padding: const EdgeInsets.only(bottom: 30),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Column(
            children: [
              Icon(Icons.call, color: color),
              Text("Call", style: TextStyle(color: color)),
            ],
          ),
          Column(
            children: [
              Icon(Icons.directions, color: color),
              Text("Route", style: TextStyle(color: color)),
            ],
          ),
          Column(
            children: [
              Icon(Icons.share, color: color),
              Text("Share", style: TextStyle(color: color)),
            ],
          ),
        ],
      ),
    );
  }

  Widget block4() {
    var data =
        "Hoang mạc Sahara là sa mạc lớn nhất thế giới, nằm ở khu vực Bắc Phi và trải dài qua nhiều quốc gia như Algeria, Libya, Ai Cập, Sudan, Chad, Niger, Mali, Mauritania, Morocco và Tunisia. Với diện tích khoảng 9,2 triệu km², Sahara gần bằng diện tích của cả nước Mỹ hoặc Trung Quốc.";
    return Padding(
      padding: const EdgeInsets.only(right: 30, left: 30),
      child: Text(data),
    );
  }
}
