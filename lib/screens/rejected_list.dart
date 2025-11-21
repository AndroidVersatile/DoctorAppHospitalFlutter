import 'package:flutter/material.dart';

// You would define these colors in your theme or a separate file
const Color primaryAppColor = Color(0xFF6200EE); // Placeholder for your Toolbar background
const Color toolbarBgColor = primaryAppColor; // Assuming toolbarbg in XML is the primary color
const Color searchBgColor = Color(0x0D000000); // #0D000000 from XML
const Color dateSearchButtonColor = Color(0xFFFFB12B); // #FFB12B from XML
const Color exportButtonColor = Color(0xFF578942); // Placeholder for dashbg3
const Color noDataTextColor = Color(0xFF578942); // #578942 from XML

class RejectedListingScreen extends StatelessWidget {
  const RejectedListingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Scaffold provides the basic structure for the screen
    return Scaffold(
      backgroundColor: Colors.white, // android:background="@color/white"
      // AppBar replaces the custom toolbar logic
      appBar: AppBar(
        // The title "Rejected Listing"
        title: const Text(
          "Rejected Listing",
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
        backgroundColor: toolbarBgColor, // Custom background
        // The back button icon (img_back)
        leading: IconButton(
          icon: const Icon(Icons.arrow_back), // ic_baseline_arrow_back_24
          onPressed: () {
            // Implement navigation back logic here
          },
          iconSize: 30, // Approximate height/width for 30dp height
          padding: const EdgeInsets.only(left: 20), // layout_marginLeft="20dp"
        ),
        toolbarHeight: kToolbarHeight, // ?attr/actionBarSize
      ),
      // NestedScrollView is the equivalent of androidx.core.widget.NestedScrollView
      body: NestedScrollView(
        headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
          // No flexible space is needed, so we just return an empty list
          return <Widget>[];
        },
        body: Column(
          children: <Widget>[
            // --- Date Filters and Search Button ---
            Padding(
              padding: const EdgeInsets.all(10.0), // layout_margin="10dp"
              child: Row(
                children: <Widget>[
                  // From Date (date1)
                  const Expanded(child: DateCard(hintText: "From Date")),
                  const SizedBox(width: 5), // Added space for visual separation
                  // To Date (date2)
                  const Expanded(child: DateCard(hintText: "To Date")),
                  // Search Button (search)
                  Container(
                    width: 40,
                    height: 40,
                    margin: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: dateSearchButtonColor,
                      borderRadius: BorderRadius.circular(5), // editbg corner radius assumption
                    ),
                    child: const Icon(
                      Icons.search, // ic_baseline_search_24
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                ],
              ),
            ),
            // --- Search View and Export Button ---
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: Row(
                children: <Widget>[
                  // Search View (simpleSearchView)
                  Expanded(
                    child: Container(
                      height: 50, // Approximate height for a search view
                      margin: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: searchBgColor, // backgroundTint="#0D000000"
                        borderRadius: BorderRadius.circular(5), // editbg
                      ),
                      child: const TextField(
                        decoration: InputDecoration(
                          hintText: "Search here", // android:queryHint
                          border: InputBorder.none,
                          prefixIcon: Icon(Icons.search, color: Colors.grey),
                          contentPadding: EdgeInsets.symmetric(vertical: 8),
                        ),
                      ),
                    ),
                  ),
                  // Export Button (ll_export)
                  Container(
                    height: 45,
                    margin: const EdgeInsets.only(top: 5, right: 10, bottom: 5),
                    padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                    decoration: BoxDecoration(
                      color: exportButtonColor, // dashbg3
                      borderRadius: BorderRadius.circular(20), // Approximate shape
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
                ],
              ),
            ),
            // --- RecyclerView (idRVUsers) ---
            // A simple ListView.builder inside the scrollable body of NestedScrollView
            // is the functional equivalent for a RecyclerView with 'nestedScrollingEnabled="false"'
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(5.0),
                child: ListView.builder(
                  // The data source (e.g., a list of rejected listings) would determine this count
                  itemCount: 15, // Example count
                  itemBuilder: (BuildContext context, int index) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4.0),
                      child: ListTile(
                        title: Text("Listing Item ${index + 1}"),
                        subtitle: const Text("Status: Rejected"),
                        trailing: const Icon(Icons.chevron_right),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(5.0),
                          side: const BorderSide(color: Colors.grey, width: 0.5),
                        ),
                        contentPadding: const EdgeInsets.all(8.0),
                      ),
                    );
                  },
                ),
              ),
            ),

            // --- No Data View (nodata) - Hidden by default ---
            // To show this, you'd conditionally display it based on your data state
            // Example of how the 'No Data' layout would look:
            // if (noData)
            // NoDataWidget(),

            // --- ProgressBar (progressBar4) - Hidden by default ---
            // To show this, you'd conditionally display it based on your loading state
            // if (isLoading)
            // Center(child: CircularProgressIndicator()),
          ],
        ),
      ),
    );
  }
}

// Custom widget for the Date input Card to keep the main widget clean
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
          decoration: BoxDecoration(
            color: Colors.white, // Assuming editbg is white/light
            borderRadius: BorderRadius.circular(5),
            border: Border.all(color: Colors.grey.shade300), // Visual border
          ),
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

// Widget for the 'No Data Found' section
class NoDataWidget extends StatelessWidget {
  const NoDataWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          const Icon(
            Icons.inbox_outlined, // Placeholder for ic_nodata
            size: 140,
            color: noDataTextColor,
          ),
          const SizedBox(height: 10),
          Text(
            "No Data Found",
            style: TextStyle(
              color: noDataTextColor,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
