import 'package:flutter/material.dart';
import 'package:frontend/res/widgets/cards/home_card_widget.dart'
    show HomeCardWidget;
import 'package:frontend/screens/home/home_provider.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<HomeProvider>(context);
    // final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        title: const Text("Today's Tasks"),
        leading: Icon(Icons.menu),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child:
            provider.isLoading
                ? Center(child: CircularProgressIndicator())
                : Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        HomeCardWidget(label: "Total", data: 12),
                        HomeCardWidget(label: "Completed", data: 8),
                        HomeCardWidget(label: "Pending", data: 4),
                      ],
                    ),
                  ],
                ),
      ),
    );
  }
}
