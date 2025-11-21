import 'package:flutter/material.dart';
const Color primaryAppColor = Color(0xFF6200EE);
const Color toolbarBgColor = primaryAppColor;
const Color searchBgColor = Color(0x0D000000);
const Color dateSearchButtonColor = Color(0xFFFFB12B);
const Color exportButtonColor = Color(0xFF578942);
const Color noDataTextColor = Color(0xFF578942);
class UnavailableDoctorScreen extends StatefulWidget {
  const UnavailableDoctorScreen({super.key});

  @override
  State<UnavailableDoctorScreen> createState() => _UnavailableDoctorScreenState();
}

class _UnavailableDoctorScreenState extends State<UnavailableDoctorScreen> {
  bool isLoading = false;
  bool noDataFound = true;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            title: const Text(
              "UnAvailable Doctor", // Updated Title
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            centerTitle: false,
            backgroundColor: toolbarBgColor,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () {
                Navigator.pop(context);
              },
              iconSize: 30,
              padding: const EdgeInsets.only(left: 20),
            ),
            toolbarHeight: kToolbarHeight,
          ),
          body: Column(
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.all(10.0), // layout_margin="10dp"
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    const Expanded(child: DateCard(hintText: "From Date")),
                    const Expanded(child: DateCard(hintText: "To Date")),
                    GestureDetector(
                      onTap: () {
                        // Implement search logic
                      },
                      child: Container(
                        width: 40,
                        height: 45, // Adjusted to match the DateCard height approximately
                        margin: const EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: dateSearchButtonColor,
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: const Icon(
                          Icons.search, // ic_baseline_search_24
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 10, right: 15, bottom: 5),
                child: Row(
                  children: <Widget>[
                    const Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(left: 5, right: 5),
                        child: SearchWidget(),
                      ),
                    ),
                    // Export Button (ll_export)
                    GestureDetector(
                      onTap: () {
                      },
                      child: Container(
                        height: 45,
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                        decoration: BoxDecoration(
                          color: exportButtonColor, // dashbg3
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            Icon(
                              Icons.cloud_upload, // ic_baseline_cloud_upload_24
                              color: Colors.white,
                              size: 25,
                            ),
                            Padding(
                              padding: EdgeInsets.only(left: 3, right: 5),
                              child: Text(
                                "Export",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: noDataFound
                    ? const NoDataWidget() // Display the No Data screen
                    : Padding(
                  padding: const EdgeInsets.all(10.0), // layout_margin="10dp"
                  child: ListView.builder(
                    itemCount: 15, // Example count
                    itemBuilder: (BuildContext context, int index) {
                      return const ListTile(
                        title: Text("Doctor Name"),
                        subtitle: Text("Unavailable Period"),
                        trailing: Icon(Icons.info_outline),
                      );
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
        if (isLoading)
          const Center(
            child: CircularProgressIndicator(), // progressBar4
          ),
      ],
    );
  }
}
class DateCard extends StatelessWidget {
  final String hintText;
  const DateCard({super.key, required this.hintText});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5, // app:cardElevation="5dp"
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(5), // app:cardCornerRadius="5dp"
      ),
      margin: const EdgeInsets.all(5),
      child: InkWell(
        onTap: () {
          // Date picker logic here
        },
        child: Container(
          padding: const EdgeInsets.all(5),
          // background="@drawable/editbg" is simulated by Card + internal styling
          child: Row(
            children: <Widget>[
              // TextView (e.g., textView8)
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(3.0),
                  child: Text(
                    hintText,
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ),
              ),
              // ImageView (e.g., imageView9)
              const Padding(
                padding: EdgeInsets.only(right: 15), // layout_marginRight="20dp" adjusted
                child: Icon(
                  Icons.calendar_today, // ic_icon_date
                  size: 20,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SearchWidget extends StatelessWidget {
  const SearchWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 45, // Match height of export button
      // backgroundTint="#0D000000"
      decoration: BoxDecoration(
        color: searchBgColor,
        borderRadius: BorderRadius.circular(5),
      ),
      child: const TextField(
        decoration: InputDecoration(
          hintText: "Search here", // android:queryHint
          border: InputBorder.none,
          prefixIcon: Icon(Icons.search, color: Colors.grey),
          contentPadding: EdgeInsets.symmetric(vertical: 8),
        ),
      ),
    );
  }
}

class NoDataWidget extends StatelessWidget {
  const NoDataWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          const Icon(
            Icons.sentiment_dissatisfied,
            size: 150,
            color: Colors.black,
          ),
          const SizedBox(height: 10),
          const Text(
            "No Data Found",
            style: TextStyle(
              color: Colors.black,
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }
}
