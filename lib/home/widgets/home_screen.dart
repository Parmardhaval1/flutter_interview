import 'package:flutter_interview/home/controller/home_controller.dart';
import 'package:flutter_interview/modal/service_modal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_interview/service/widgets/service_details.dart';
import 'package:get/get.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
  final HomeController controller = Get.put(HomeController());
  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(
      builder: (_) {
        return Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.blue,
            iconTheme: IconThemeData(color: Colors.white),
            title: Text(
              "Home Screen",
              style: TextStyle(
                color: Colors.white,
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
            actions: [
              CircleAvatar(
                child: IconButton(
                  icon: Icon(Icons.logout),
                  onPressed: () {
                    controller.logout();
                  },
                ),
              ),
            ],
          ),
          body: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Column(
                      children: [
                        Text("Username: ${controller.username}"),
                        SizedBox(height: 10),
                        Text("Mobile: ${controller.mobile}"),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: controller.services.length,
                    itemBuilder: (context, index) {
                      Service service = controller.services[index];
                      bool isFav = controller.favourite.contains(
                        service.id.toString(),
                      );

                      return Card(
                        margin: const EdgeInsets.all(10),
                        child: ListTile(
                          title: Text(service.title),
                          subtitle: Text(service.description),
                          trailing: IconButton(
                            icon: Icon(
                              isFav ? Icons.favorite : Icons.favorite_outline,
                              color: Colors.red,
                            ),
                            onPressed: () {
                              controller.toggleFavourite(service.id);
                            },
                          ),
                          onTap: () {
                            Get.to(ServiceDetails(service: service));
                          },
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
