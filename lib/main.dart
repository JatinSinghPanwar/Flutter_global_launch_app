import 'package:flutter/material.dart';

void main() {
  runApp(GlobalLaunchApp());
}

//////////////////////////////////////////////////
// MAIN APP
//////////////////////////////////////////////////

class GlobalLaunchApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GlobalLaunch',
      theme: ThemeData(primarySwatch: Colors.green),
      home: DashboardScreen(),
    );
  }
}

//////////////////////////////////////////////////
// DASHBOARD SCREEN
//////////////////////////////////////////////////

class DashboardScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.green, Colors.teal],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.public, size: 90, color: Colors.white),
            SizedBox(height: 20),

            Text(
              "🌍 GlobalLaunch",
              style: TextStyle(fontSize: 30, color: Colors.white),
            ),

            SizedBox(height: 10),

            Text(
              "We help companies expand into international markets with legal, marketing, and licensing support.",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white70),
            ),

            SizedBox(height: 40),

            ElevatedButton(
              child: Text("Enter Home"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => HomeScreen()),
                );
              },
            )
          ],
        ),
      ),
    );
  }
}

//////////////////////////////////////////////////
// HOME SCREEN
//////////////////////////////////////////////////

class HomeScreen extends StatelessWidget {

  final List<Map<String, dynamic>> reviews = [
    {"name": "Alice", "rating": 5, "text": "Great service!"},
    {"name": "Bob", "rating": 4, "text": "Very helpful"},
    {"name": "Carol", "rating": 5, "text": "Amazing experience"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home")),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [

            // SERVICES CARD
            buildCard("Services", Icons.build, () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ServicesScreen()),
              );
            }),

            SizedBox(height: 10),

            // REVIEW PAGE
            buildCard("Customer Reviews", Icons.star, () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ReviewScreen()),
              );
            }),

            SizedBox(height: 20),

            Text("Customer Reviews", style: TextStyle(fontSize: 20)),

            SizedBox(height: 10),

            ...reviews.map((r) => Card(
                  child: ListTile(
                    title: Text(r["name"]),
                    subtitle: Text(r["text"]),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: List.generate(
                        r["rating"],
                        (_) => Icon(Icons.star, color: Colors.orange),
                      ),
                    ),
                  ),
                ))
          ],
        ),
      ),
    );
  }

  Widget buildCard(String text, IconData icon, VoidCallback onTap) {
    return Card(
      elevation: 5,
      child: ListTile(
        leading: Icon(icon),
        title: Text(text),
        onTap: onTap,
      ),
    );
  }
}

//////////////////////////////////////////////////
// SERVICES SCREEN
//////////////////////////////////////////////////

class ServicesScreen extends StatefulWidget {
  @override
  _ServicesScreenState createState() => _ServicesScreenState();
}

class _ServicesScreenState extends State<ServicesScreen> {

  String selectedCountry = "USA";

  final Map<String, List<String>> countryFeatures = {
    "USA": ["Trade License", "Tax Consultation", "Marketing"],
    "UK": ["Business Setup", "Bank Account", "Advertisement"],
    "Germany": ["Import License", "Legal Support"],
    "Australia": ["Business Registration", "Tax Advice"],
    "India": ["FSSAI License", "Brand Promotion"]
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Services")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [

            DropdownButton<String>(
              value: selectedCountry,
              isExpanded: true,
              items: countryFeatures.keys.map((country) {
                return DropdownMenuItem(
                  value: country,
                  child: Text(country),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedCountry = value!;
                });
              },
            ),

            SizedBox(height: 20),

            Text("Services in $selectedCountry",
                style: TextStyle(fontSize: 18)),

            SizedBox(height: 10),

            ...countryFeatures[selectedCountry]!.map((feature) =>
                Card(
                  child: ListTile(
                    leading: Icon(Icons.check_circle, color: Colors.green),
                    title: Text(feature),
                  ),
                ))
          ],
        ),
      ),
    );
  }
}

//////////////////////////////////////////////////
// REVIEW SCREEN
//////////////////////////////////////////////////

class ReviewScreen extends StatefulWidget {
  @override
  _ReviewScreenState createState() => _ReviewScreenState();
}

class _ReviewScreenState extends State<ReviewScreen> {

  List<Map<String, dynamic>> reviews = [];
  double rating = 0;
  TextEditingController controller = TextEditingController();

  void submitReview() {
    if (controller.text.isNotEmpty) {
      setState(() {
        reviews.add({
          "text": controller.text,
          "rating": rating,
        });
        controller.clear();
        rating = 0;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Customer Reviews")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [

            Text("Give Rating"),

            Slider(
              value: rating,
              min: 0,
              max: 5,
              divisions: 5,
              label: rating.toString(),
              onChanged: (value) {
                setState(() {
                  rating = value;
                });
              },
            ),

            TextField(
              controller: controller,
              decoration: InputDecoration(hintText: "Write review"),
            ),

            SizedBox(height: 10),

            ElevatedButton(
              onPressed: submitReview,
              child: Text("Submit"),
            ),

            SizedBox(height: 10),

            Expanded(
              child: ListView(
                children: reviews.map((r) {
                  return Card(
                    child: ListTile(
                      title: Text(r["text"]),
                      trailing: Text("⭐ ${r["rating"]}"),
                    ),
                  );
                }).toList(),
              ),
            )
          ],
        ),
      ),
    );
  }
}