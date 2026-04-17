import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

// 1 
void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
const MyApp({super.key});

// 2
@override
Widget build(BuildContext context) => MaterialApp(
debugShowCheckedModeBanner: false,
theme: ThemeData.dark(),
home: const FoodPage(),
);
}
// 3
class FoodPage extends StatefulWidget {
const FoodPage({super.key});

@override
State<FoodPage> createState() => _FoodPageState();
}

class _FoodPageState extends State<FoodPage> {
List<Map<String, dynamic>> foods = [];

// 5
final img = TextEditingController();
final name = TextEditingController();
final desc = TextEditingController();
double rating = 3;

// 11
void showSnack(String text) =>
ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));

void openDialog({int? index}) {
if (index != null) {
img.text = foods[index]["image"];
name.text = foods[index]["name"];
desc.text = foods[index]["desc"];
rating = foods[index]["rating"];
}
// 6
showDialog(
  context: context,
  builder: (_) {
    double temp = rating;
 // 7 dan 8
    return StatefulBuilder(builder: (_, setStateD) {
      return AlertDialog(
        title: Text(index == null ? "Add" : "Edit"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: img, decoration: const InputDecoration(labelText: "Image URL")),
            TextField(controller: name, decoration: const InputDecoration(labelText: "Name")),
            TextField(controller: desc, decoration: const InputDecoration(labelText: "Desc")),
            // 9
            Slider(
              value: temp,
              min: 1,
              max: 5,
              divisions: 4,
              onChanged: (v) => setStateD(() => temp = v),
            )
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              // 4
              setState(() {
                if (index == null) {
                  foods.add({"image": img.text, "name": name.text, "desc": desc.text, "rating": temp});
                  showSnack("✅ Added");
                } else {
                  foods[index] = {"image": img.text, "name": name.text, "desc": desc.text, "rating": temp};
                  showSnack("✏️ Updated");
                }
              });
// 10
              Navigator.pop(context);
            },
            child: const Text("Save"),
          )
        ],
      );
    });
  },
);

}

void deleteFood(int i) {
showDialog(
context: context,
builder: (_) => AlertDialog(
title: const Text("Delete?"),
actions: [
TextButton(onPressed: () => Navigator.pop(context), child: const Text("No")),
TextButton(
onPressed: () {
setState(() => foods.removeAt(i));
Navigator.pop(context);
showSnack("🗑 Deleted");
},
child: const Text("Yes", style: TextStyle(color: Colors.red)),
)
],
),
);
}

Widget stars(double r) => Row(
children: List.generate(
5,
(i) => Icon(i < r ? Icons.star : Icons.star_border, color: Colors.amber, size: 18),
),
);

@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(title: const Text("🍔 Food Review")),
floatingActionButton: FloatingActionButton(
onPressed: () => openDialog(),
child: const Icon(Icons.add),
),
body: foods.isEmpty
? const Center(child: Text("No Data"))
//12 
: ListView.builder(
itemCount: foods.length,
itemBuilder: (context, i) {
final d = foods[i];
return Card(
margin: const EdgeInsets.all(10),
child: Column(
children: [
  // 13 
CachedNetworkImage(
imageUrl: d["image"],
height: 180,
width: double.infinity,
fit: BoxFit.cover,
placeholder: (context, __) => const CircularProgressIndicator(),
errorWidget: (_, __, ___) => const Icon(Icons.error),
),
ListTile(
title: Text(d["name"]),
subtitle: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
stars(d["rating"]),
Text(d["desc"] ?? "")
],
),
trailing: Row(
mainAxisSize: MainAxisSize.min,
children: [
IconButton(icon: const Icon(Icons.edit), onPressed: () => openDialog(index: i)),
IconButton(icon: const Icon(Icons.delete), onPressed: () => deleteFood(i)),
],
),
)
],
),
);
}),
);
}
}

// runApp() → jalanin aplikasi
// MaterialApp → root aplikasi
// Scaffold → layout halaman
// AppBar → header
// Text → tampilkan teks
// TextField → input user
// TextEditingController → ambil input
// setState() → update UI
// showDialog() → popup
// AlertDialog → isi popup
// Navigator.pop() → nutup dialog
// StatefulBuilder → state di dialog
// Slider → input rating
// ListView.builder → list data
// Card → tampilan card
// ListTile → isi card
// IconButton → tombol
// Icon → icon
// Row & Column → layout
// ScaffoldMessenger → snackbar
// CachedNetworkImage()