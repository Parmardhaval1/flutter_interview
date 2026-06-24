import 'package:flutter/material.dart';
import 'package:flutter_interview/modal/service_modal.dart';
import 'package:flutter_interview/service/controller/service_controller.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class ServiceDetails extends StatefulWidget {
  @override
  final Service service;

  ServiceDetails({super.key, required this.service});

  @override
  State<ServiceDetails> createState() => _ServiceDetailsState();
}

class _ServiceDetailsState extends State<ServiceDetails> {

  final ServiceController controller = Get.put(ServiceController());


  @override
  void initState() {
    super.initState();
    controller.loadNote(widget.service.id);
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.blue,title: Text("Service Detail Screen",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 17,color: Colors.white),),
        iconTheme: IconThemeData(color: Colors.white),),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Text(
                widget.service.title,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
              ),
            ),
            const SizedBox(height: 10),
            Text(
              widget.service.description,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 10),
            const Text(
              "My Notes",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold,color: Colors.blue),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: controller.noteController,
              maxLines: 4,
              decoration: InputDecoration(
                hintText: "Write Your Note",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(onPressed: (){controller.saveNote(widget.service.id);}, child: Text("Save Note"))),
          ],
        ),
      ),
    );
  }
}
