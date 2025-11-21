import 'package:flutter/material.dart';

class CompletedListingActivity extends StatefulWidget {
  @override
  _CompletedListingActivityState createState() =>
      _CompletedListingActivityState();
}

class _CompletedListingActivityState extends State<CompletedListingActivity> {
  TextEditingController _fromDateController = TextEditingController();
  TextEditingController _toDateController = TextEditingController();
  TextEditingController _searchController = TextEditingController();

  bool _isLoading = false;
  bool _hasData = true; // Toggle for demo; set based on actual data
  List<String> _items = List.generate(10, (index) => 'Item ${index + 1}'); // Sample data

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          "Completed Listing",
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Color(0xFF0590D1), // Assuming toolbarbg is blue
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                // Date Filters and Search
                Padding(
                  padding: EdgeInsets.all(10),
                  child: Row(
                    children: [
                      // From Date
                      Expanded(
                        child: Card(
                          elevation: 5,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: Container(
                            padding: EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              color: Colors.grey[200], // Assuming editbg
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: TextFormField(
                                    controller: _fromDateController,
                                    decoration: InputDecoration(
                                      hintText: "From Date",
                                      hintStyle: TextStyle(fontSize: 12),
                                      border: InputBorder.none,
                                    ),
                                    readOnly: true,
                                    onTap: () async {
                                      DateTime? pickedDate = await showDatePicker(
                                        context: context,
                                        initialDate: DateTime.now(),
                                        firstDate: DateTime(2000),
                                        lastDate: DateTime(2101),
                                      );
                                      if (pickedDate != null) {
                                        _fromDateController.text =
                                        pickedDate.toString().split(' ')[0];
                                      }
                                    },
                                  ),
                                ),
                                IconButton(
                                  icon: Icon(Icons.calendar_today, size: 20),
                                  onPressed: () async {
                                    DateTime? pickedDate = await showDatePicker(
                                      context: context,
                                      initialDate: DateTime.now(),
                                      firstDate: DateTime(2000),
                                      lastDate: DateTime(2101),
                                    );
                                    if (pickedDate != null) {
                                      _fromDateController.text =
                                      pickedDate.toString().split(' ')[0];
                                    }
                                  },
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 10),
                      // To Date
                      Expanded(
                        child: Card(
                          elevation: 5,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: Container(
                            padding: EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              color: Colors.grey[200],
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: TextFormField(
                                    controller: _toDateController,
                                    decoration: InputDecoration(
                                      hintText: "To Date",
                                      hintStyle: TextStyle(fontSize: 12),
                                      border: InputBorder.none,
                                    ),
                                    readOnly: true,
                                    onTap: () async {
                                      DateTime? pickedDate = await showDatePicker(
                                        context: context,
                                        initialDate: DateTime.now(),
                                        firstDate: DateTime(2000),
                                        lastDate: DateTime(2101),
                                      );
                                      if (pickedDate != null) {
                                        _toDateController.text =
                                        pickedDate.toString().split(' ')[0];
                                      }
                                    },
                                  ),
                                ),
                                IconButton(
                                  icon: Icon(Icons.calendar_today, size: 20),
                                  onPressed: () async {
                                    DateTime? pickedDate = await showDatePicker(
                                      context: context,
                                      initialDate: DateTime.now(),
                                      firstDate: DateTime(2000),
                                      lastDate: DateTime(2101),
                                    );
                                    if (pickedDate != null) {
                                      _toDateController.text =
                                      pickedDate.toString().split(' ')[0];
                                    }
                                  },
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 10),
                      // Search Button
                      Container(
                        width: 40,
                        height: 45,
                        decoration: BoxDecoration(
                          color: Color(0xFFFFB12B), // Yellow
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: IconButton(
                          icon: Icon(Icons.search, color: Colors.white),
                          onPressed: () {
                            // Handle search action
                          },
                        ),
                      ),
                    ],
                  ),
                ),
                // Search View and Export
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10),
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          margin: EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.1), // Semi-transparent black
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: TextField(
                            controller: _searchController,
                            decoration: InputDecoration(
                              hintText: "Search here",
                              prefixIcon: Icon(Icons.search),
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.symmetric(vertical: 10),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 10),
                      // Export Button
                      Container(
                        height: 45,
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        decoration: BoxDecoration(
                          color: Colors.blue, // Assuming dashbg3
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.cloud_upload, color: Colors.white, size: 25),
                            SizedBox(width: 3),
                            Text(
                              "Export",
                              style: TextStyle(color: Colors.white, fontSize: 14),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                // RecyclerView / List
                if (_hasData)
                  ListView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: _items.length,
                    itemBuilder: (context, index) {
                      return Card(
                        margin: EdgeInsets.all(5),
                        child: ListTile(
                          title: Text(_items[index]),
                          onTap: () {
                            // Handle item tap
                          },
                        ),
                      );
                    },
                  )
                else
                // No Data View
                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/ic_nodata.png', // Replace with your asset
                          height: 140,
                        ),
                        SizedBox(height: 10),
                        Text(
                          "No Data Found",
                          style: TextStyle(
                            color: Color(0xFF578942),
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          // Progress Bar
          if (_isLoading)
            Center(
              child: CircularProgressIndicator(),
            ),
        ],
      ),
    );
  }
}