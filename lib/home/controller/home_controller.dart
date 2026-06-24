import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../modal/service_modal.dart';
import '../../auth/widgets/login.dart';

class HomeController extends GetxController{
  String username = '';
  String mobile = '';

  RxList<String> favourite = <String>[].obs;

  List<Service> services = [
    Service(
      id: 1,
      title: "Book Appointment",
      description: "when you book appointment you have need to go doctor",
    ),
    Service(
      id: 2,
      title: "Talk to Doctor",
      description: "when you talk to doctor you pain 100 rupees for call",
    ),
    Service(
      id: 3,
      title: "Health Consultation",
      description: "Health Consultation is free of cost",
    ),
    Service(
      id: 4,
      title: "Medicine Delivery",
      description: "Purchase Medicine Online",
    ),
  ];

  @override
  void onInit() {
    super.onInit();
    loadData();
    loadFavourite();
  }

  Future<void> loadData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
      username = prefs.getString('username') ?? '';
      mobile = prefs.getString('mobile') ?? '';
      update();
  }

  Future<void> logout() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove("isLoggedin");
    Get.offAll(() => Login());
  }

  Future<void> loadFavourite() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
      favourite.value = prefs.getStringList("favourite") ?? [];
      print(prefs.getStringList("favourite"));
  }

  Future<void> toggleFavourite(int id) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String serviceid = id.toString();
      if (favourite.contains(serviceid)) {
        favourite.remove(serviceid);
      } else {
        favourite.add(serviceid);
      }
    await prefs.setStringList("favourite", favourite, );
      update();
  }

}