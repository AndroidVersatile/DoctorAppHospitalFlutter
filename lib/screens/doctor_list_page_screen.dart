import 'package:flutter/material.dart';

// You'll need to define colors and assets similar to your Android project.
// For the icons, I've used standard Flutter icons.
// For custom images/drawables, you'll need to add them to your `assets` folder
// and reference them accordingly (e.g., `Image.asset('assets/toolbarbg.png')`).

class DoctorListPage extends StatelessWidget {
  const DoctorListPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // The closest equivalent to RelativeLayout/FrameLayout being used for
    // stacking elements like the progress bar and no-data view is a Stack.
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // 1. The main content (AppBar, Search, RecyclerView)
          Column(
            children: [
              // --- Custom AppBar/Toolbar Section ---
              // Replicating the custom toolbar structure within the AppBar
              _buildCustomAppBar(context),

              // --- Scrollable Content Section (NestedScrollView equivalent) ---
              Expanded(
                child: SingleChildScrollView(
                  // nestedScrollingEnabled is often handled implicitly or
                  // with special widgets like NestedScrollView in Flutter.
                  // Here, a regular SingleChildScrollView suffices for the inner content.
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 3.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // --- Search and Export Button Row ---
                        _buildSearchAndExportRow(),

                        // --- RecyclerView Equivalent (ListView/Column with children) ---
                        // Since this RecyclerView had nestedScrollingEnabled=false
                        // and was inside a NestedScrollView, a simple Column/ListView.builder
                        // or a hardcoded list of items (for demonstration) is used.
                        _buildDoctorList(),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),

          // 2. 'No Data Found' Overlay (RelativeLayout with visibility="gone")
          // You would control the visibility of this widget programmatically.
          const NoDataView(isVisible: false),

          // 3. Progress Bar Overlay (RelativeLayout with gravity="center" and visibility="gone")
          const LoadingView(isVisible: false),
        ],
      ),
    );
  }

  // Helper method to build the custom AppBar
  Widget _buildCustomAppBar(BuildContext context) {
    // The Android code used a Toolbar and then overlaid a custom LinearLayout
    // with a background drawable. In Flutter, we use an AppBar with a custom title widget.
    return AppBar(
      automaticallyImplyLeading: false, // Prevents default back button
      backgroundColor: Colors.transparent, // Making AppBar background transparent
      toolbarHeight: kToolbarHeight,
      flexibleSpace: Container(
        // The background color/drawable for the toolbar
        // Replace with your actual asset if needed
        decoration: const BoxDecoration(
          color: Colors.blue, // Placeholder for @drawable/toolbarbg
          // image: DecorationImage(image: AssetImage('assets/toolbarbg.png'), fit: BoxFit.fill),
        ),
        child: Padding(
          padding: const EdgeInsets.only(top: 10), // Adjust if needed
          child: Row(
            children: [
              // Back Button (ImageView)
              InkWell(
                onTap: () {
                  // Handle back action, e.g., Navigator.pop(context);
                },
                child: const Padding(
                  padding: EdgeInsets.only(left: 20.0, right: 20.0),
                  child: Icon(
                    Icons.arrow_back,
                    color: Colors.white,
                    size: 30, // Adjusted size to fit the toolbar height better
                  ),
                ),
              ),
              // Title TextView
              const Text(
                "Doctor List",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              // Spacer for the rest of the toolbar
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }

  // Helper method for the Search and Export row
  Widget _buildSearchAndExportRow() {
    return Padding(
      padding: const EdgeInsets.only(left: 7.0, right: 3.0, top: 10.0, bottom: 5.0),
      child: Row(
        children: [
          // SearchView Equivalent
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(7.0),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 5.0),
                decoration: BoxDecoration(
                  color: const Color(0x0D000000), // BackgroundTint #0D000000
                  borderRadius: BorderRadius.circular(5.0), // Placeholder for @drawable/editbg
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    hintText: "Search here",
                    border: InputBorder.none,
                    icon: Icon(Icons.search, color: Colors.grey),
                    contentPadding: EdgeInsets.symmetric(vertical: 0),
                  ),
                ),
              ),
            ),
          ),
          // Export Button Layout
          Visibility(
            visible: true, // visibility="visible"
            child: Padding(
              padding: const EdgeInsets.only(right: 10.0),
              child: Container(
                height: 45,
                padding: const EdgeInsets.fromLTRB(10, 2, 2, 2),
                decoration: BoxDecoration(
                  color: const Color(0xFF578942), // Placeholder for @drawable/dashbg3 color
                  borderRadius: BorderRadius.circular(5.0),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Icon
                    Container(
                      width: 25,
                      height: 25,
                      alignment: Alignment.center,
                      child: const Icon(
                        Icons.cloud_upload_outlined, // ic_baseline_cloud_upload_24
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                    // Text
                    const Padding(
                      padding: EdgeInsets.only(left: 3.0, right: 5.0),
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
          ),
        ],
      ),
    );
  }

  // Helper method for the Doctor List (RecyclerView)
  Widget _buildDoctorList() {
    // Using ListView.builder for efficiency, similar to RecyclerView
    // To match the Android layout structure, it must be inside a Container/SizedBox
    // with a defined height, or use an `itemCount` in ListView/Column.
    return ListView.builder(
      shrinkWrap: true, // Important when nested in SingleChildScrollView
      physics: const NeverScrollableScrollPhysics(), // nestedScrollingEnabled="false"
      itemCount: 15, // Example item count
      itemBuilder: (context, index) {
        // Replace this with your actual Doctor List Item Widget
        return Card(
          elevation: 2,
          margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
          child: ListTile(
            leading: const CircleAvatar(child: Text('Dr')),
            title: Text('Doctor Name ${index + 1}'),
            subtitle: const Text('Specialization'),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              // Handle item click
            },
          ),
        );
      },
    );
  }
}

// Widget for the 'No Data Found' section
class NoDataView extends StatelessWidget {
  final bool isVisible;
  const NoDataView({required this.isVisible, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: isVisible,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.not_interested,
              size: 140,
              color: Colors.grey,
            ),
            const SizedBox(height: 10),
            const Text(
              "No Data Found",
              style: TextStyle(
                color: Color(0xFF578942), // #578942
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class LoadingView extends StatelessWidget {
  final bool isVisible;
  const LoadingView({required this.isVisible, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: isVisible,
      child: Container(
        color: Colors.black.withOpacity(0.1), // Optional: a slight overlay
        alignment: Alignment.center,
        child: const CircularProgressIndicator(),
      ),
    );
  }
}
