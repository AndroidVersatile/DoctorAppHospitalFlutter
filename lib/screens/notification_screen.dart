import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/dashProvider.dart';


const Color primaryDark = Color(0xFF1B4F72);
const Color primaryLight = Color(0xFF2F6F95);

class NotificationHistoryScreen extends StatefulWidget {
  const NotificationHistoryScreen({super.key});

  @override
  State<NotificationHistoryScreen> createState() =>
      _NotificationHistoryScreenState();
}

class _NotificationHistoryScreenState extends State<NotificationHistoryScreen> {
  String formatDate(String inputDate) {
    try {
      final date = DateTime.parse(
        inputDate.split("/").reversed.join("-").replaceFirst(" ", "T"),
      );

      String month = [
        "Jan","Feb","Mar","Apr","May","Jun",
        "Jul","Aug","Sep","Oct","Nov","Dec"
      ][date.month - 1];

      String hour = (date.hour % 12 == 0 ? 12 : date.hour % 12).toString();
      String minute = date.minute.toString().padLeft(2, '0');
      String ampm = date.hour >= 12 ? "PM" : "AM";

      return "${date.day} $month ${date.year}, $hour:$minute $ampm";
    } catch (e) {
      return inputDate;
    }
  }

  @override
  void initState() {
    super.initState();
    Provider.of<DashboardProvider>(context, listen: false).fetchNotifications();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        title: const Text("Notifications", style: TextStyle(color: Colors.white)),
        backgroundColor: primaryDark,
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      body: Consumer<DashboardProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.notificationList.isEmpty) {
            return Center(child: Image.asset("assets/no-data.png", height: 200));
          }

          return ListView.builder(
            itemCount: provider.notificationList.length,
            itemBuilder: (context, index) {
              final item = provider.notificationList[index];

              return Column(
                children: [
                  GestureDetector(
                    onTap: () {
                      Provider.of<DashboardProvider>(context, listen: false)
                          .readNotification(item.notificationId.toString());
                    },

                    child: Container(
                      color: item.isRead ? Colors.white : Colors.blue.shade50,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 14),

                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: primaryLight.withOpacity(0.15),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              item.isRead
                                  ? Icons.notifications_none
                                  : Icons.notifications_active,
                              color: item.isRead ? Colors.grey : primaryDark,
                              size: 18,
                            ),
                          ),

                          const SizedBox(width: 14),

                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.title,
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: item.isRead
                                        ? FontWeight.w500
                                        : FontWeight.w700,
                                    color: Colors.black,
                                  ),
                                ),

                                const SizedBox(height: 6),

                                Text(
                                  item.descri,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    color: Colors.black87,
                                  ),
                                ),

                                const SizedBox(height: 8),

                                Text(
                                  formatDate(item.notificationDateTime),
                                  style: const TextStyle(
                                    fontSize: 11,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          PopupMenuButton(
                            onSelected: (value) {
                              if (value == "delete") {
                                Provider.of<DashboardProvider>(context,
                                    listen: false)
                                    .deleteNotification(
                                  item.notificationId.toString(),
                                );
                              }
                            },
                            itemBuilder: (context) => [
                              const PopupMenuItem(
                                value: "delete",
                                child: Text("Delete"),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  Divider(
                    height: 0,
                    thickness: 0.5,
                    color: Colors.grey.shade400,
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}