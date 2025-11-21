import 'package:flutter/material.dart';

class PatientHistoryScreen extends StatefulWidget {
  const PatientHistoryScreen({super.key});

  @override
  State<PatientHistoryScreen> createState() => _PatientHistoryScreenState();
}

class _PatientHistoryScreenState extends State<PatientHistoryScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Column(
            children: [
              // ===== AppBar Section =====
              Container(
                width: double.infinity,
                child: AppBar(
                  toolbarHeight: kToolbarHeight,
                  automaticallyImplyLeading: false,
                  backgroundColor: Colors.transparent,
                  elevation: 0,
                  flexibleSpace: Container(
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage('assets/toolbarbg.png'),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: Row(
                      children: [
                        const SizedBox(width: 20),
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: const Icon(
                            Icons.arrow_back,
                            color: Colors.white,
                            size: 30,
                          ),
                        ),
                        const SizedBox(width: 20),
                        const Expanded(
                          child: Center(
                            child: Text(
                              "Patient History",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // ===== Main Scroll Area =====
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      // SearchView + Export Button (Hidden by default)
                      Visibility(
                        visible: false,
                        child: Row(
                          children: [
                            Expanded(
                              child: Container(
                                margin: const EdgeInsets.all(5),
                                padding: const EdgeInsets.all(5),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  color: Colors.black12.withOpacity(0.05),
                                ),
                                child: const TextField(
                                  decoration: InputDecoration(
                                    hintText: "Search here",
                                    border: InputBorder.none,
                                    prefixIcon: Icon(Icons.search),
                                  ),
                                ),
                              ),
                            ),
                            Visibility(
                              visible: false,
                              child: Container(
                                margin: const EdgeInsets.all(5),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  image: DecorationImage(
                                    image:
                                    AssetImage('assets/dashbg3.png'),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                child: Row(
                                  children: const [
                                    Icon(
                                      Icons.cloud_upload,
                                      color: Colors.white,
                                    ),
                                    SizedBox(width: 3),
                                    Text(
                                      "Export",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 14,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      // RecyclerView Equivalent
                      Container(
                        margin: const EdgeInsets.only(top: 10),
                        padding: const EdgeInsets.symmetric(horizontal: 3),
                        child: ListView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap: true,
                          itemCount: 10, // sample items
                          itemBuilder: (context, index) {
                            return Card(
                              margin:
                              const EdgeInsets.symmetric(vertical: 5),
                              child: ListTile(
                                title: Text("Item ${index + 1}"),
                                subtitle: const Text("Patient data..."),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          // ===== No Data Layout =====
          Visibility(
            visible: false, // show when no data
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Image(
                    image: AssetImage('assets/ic_nodata.png'),
                    height: 140,
                    fit: BoxFit.contain,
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
          ),

          // ===== Progress Bar =====
          const Center(
            child: Visibility(
              visible: false, // show when loading
              child: CircularProgressIndicator(),
            ),
          ),
        ],
      ),
    );
  }
}
