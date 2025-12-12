import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

// --- THEME & CONSTANTS ---
const Color kPrimaryColor = Color(0xFF004D40); // Teal
const Color kAccentColor = Color(0xFFFFA000);  // Amber
const Color kSurfaceColor = Color(0xFFF5F5F5);

void main() {
  runApp(const TravelAppUltimate());
}

class TravelAppUltimate extends StatelessWidget {
  const TravelAppUltimate({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Travel Pakistan Ultra',
      theme: ThemeData(
        useMaterial3: true,
        primaryColor: kPrimaryColor,
        scaffoldBackgroundColor: kSurfaceColor,
        textTheme: GoogleFonts.poppinsTextTheme(),
        colorScheme: ColorScheme.fromSeed(seedColor: kPrimaryColor),
        appBarTheme: const AppBarTheme(backgroundColor: Colors.white, surfaceTintColor: Colors.white),
      ),
      home: const MainContainer(),
    );
  }
}

// --- DATA MODELS ---
class TripEvent {
  final String day;
  final String title;
  final String description;
  final IconData icon;
  TripEvent(this.day, this.title, this.description, this.icon);
}

class Place {
  final String name;
  final String location;
  final String image;
  final String description;
  final List<TripEvent> itinerary;
  Place({required this.name, required this.location, required this.image, required this.description, required this.itinerary});
}

class Hotel {
  final String name;
  final String location;
  final String image;
  final int basePrice;
  final double rating;
  Hotel({required this.name, required this.location, required this.image, required this.basePrice, required this.rating});
}

class Booking {
  final String hotelName;
  final String userName;
  final int rooms;
  final int guests;
  final int totalPrice;
  final DateTime date;
  Booking({required this.hotelName, required this.userName, required this.rooms, required this.guests, required this.totalPrice, required this.date});
}

// --- GLOBAL DATA ---
List<Booking> myBookings = [];

final List<Place> destinations = [
  Place(
    name: "Hunza Valley",
    location: "Gilgit Baltistan",
    // Using a reliable image URL from Unsplash
    image: "https://images.unsplash.com/photo-1566312882338-335550fb607d?q=80&w=800&auto=format&fit=crop",
    description: "Experience the magic of Rakaposhi, Baltit Fort and the serene Attabad Lake.",
    itinerary: [
      TripEvent("Day 1", "Departure to Chilas", "Travel via Hazara Motorway. Night stay at Chilas.", Icons.directions_bus),
      TripEvent("Day 2", "Arrival in Hunza", "Drive on KKH. Check-in at Karimabad.", Icons.hotel),
      TripEvent("Day 3", "Forts Tour", "Visit Altit & Baltit Forts. Sunset at Eagle's Nest.", Icons.camera_alt),
      TripEvent("Day 4", "Attabad & Passu", "Boating at Attabad Lake. Visit Passu Cones.", Icons.directions_boat),
    ],
  ),
  Place(
    name: "Skardu",
    location: "Gilgit Baltistan",
    image: "https://images.unsplash.com/photo-1606985115847-22375c0d4437?q=80&w=800&auto=format&fit=crop",
    description: "Gateway to K2, Shangrila Resort, and the Cold Desert.",
    itinerary: [
      TripEvent("Day 1", "Travel to Skardu", "Long drive or flight. Check-in at hotel.", Icons.flight),
      TripEvent("Day 2", "Shangrila & Kachura", "Visit Lower & Upper Kachura Lakes.", Icons.water),
      TripEvent("Day 3", "Deosai Plains", "Jeep Safari to the 2nd highest plateau.", Icons.nature_people),
      TripEvent("Day 4", "Cold Desert", "Visit Shigar Fort and the Cold Desert.", Icons.landscape),
    ],
  ),
  Place(
    name: "Murree",
    location: "Punjab",
    image: "https://plus.unsplash.com/premium_photo-1697729434067-16463085716a?q=80&w=800&auto=format&fit=crop",
    description: "The Queen of Hills. Perfect for a quick weekend getaway.",
    itinerary: [
      TripEvent("Day 1", "Arrival & Mall Road", "Drive to Murree. Enjoy evening on Mall Road.", Icons.shopping_bag),
      TripEvent("Day 2", "Patriata Trip", "Visit New Murree and enjoy the chair lift.", Icons.cable),
      TripEvent("Day 3", "Kashmir Point", "Morning walk to Kashmir Point before return.", Icons.hiking),
    ],
  ),
];

final List<Hotel> allHotels = [
  Hotel(name: "Serena Inn", location: "Hunza Valley", image: "https://images.unsplash.com/photo-1566073771259-6a8506099945?w=600", basePrice: 18000, rating: 4.8),
  Hotel(name: "Shangrila Resort", location: "Skardu", image: "https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?w=600", basePrice: 25000, rating: 4.9),
  Hotel(name: "PC Bhurban", location: "Murree", image: "https://images.unsplash.com/photo-1542314831-068cd1dbfeeb?w=600", basePrice: 30000, rating: 4.9),
  Hotel(name: "Hard Rock Hotel", location: "Hunza Valley", image: "https://images.unsplash.com/photo-1520250497591-112f2f40a3f4?w=600", basePrice: 12000, rating: 4.5),
];

// --- MAIN NAV CONTAINER ---
class MainContainer extends StatefulWidget {
  const MainContainer({super.key});
  @override
  State<MainContainer> createState() => _MainContainerState();
}

class _MainContainerState extends State<MainContainer> {
  int _idx = 0;
  // Function to switch to Trips tab
  void goToTrips() => setState(() => _idx = 1);

  @override
  Widget build(BuildContext context) {
    final pages = [const HomeScreen(), const MyTripsScreen(), const Center(child: Text("Profile"))];
    return Scaffold(
      body: pages[_idx],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _idx,
        onDestinationSelected: (i) => setState(() => _idx = i),
        backgroundColor: Colors.white,
        elevation: 10,
        indicatorColor: kPrimaryColor.withOpacity(0.1),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.explore_outlined), selectedIcon: Icon(Icons.explore, color: kPrimaryColor), label: "Explore"),
          NavigationDestination(icon: Icon(Icons.airplane_ticket_outlined), selectedIcon: Icon(Icons.airplane_ticket, color: kPrimaryColor), label: "Trips"),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person, color: kPrimaryColor), label: "Profile"),
        ],
      ),
    );
  }
}

// --- HOME SCREEN (Fixed Header & Cards) ---
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // HEADER STACK
          Stack(
            children: [
              // Header Image
              Container(
                height: 300,
                width: double.infinity,
                decoration: const BoxDecoration(
                  image: DecorationImage(
                    image: NetworkImage("https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=800&q=80"),
                    fit: BoxFit.cover,
                  ),
                  borderRadius: BorderRadius.vertical(bottom: Radius.circular(30)),
                ),
              ),
              // Dark Overlay
              Container(
                height: 300,
                decoration: BoxDecoration(
                  gradient: LinearGradient(begin: Alignment.bottomCenter, end: Alignment.topCenter, colors: [Colors.black.withOpacity(0.7), Colors.transparent]),
                  borderRadius: const BorderRadius.vertical(bottom: Radius.circular(30)),
                ),
              ),
              // Content
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 60, 20, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const CircleAvatar(backgroundImage: NetworkImage("https://i.pravatar.cc/150?img=12"), radius: 22),
                        Container(padding: const EdgeInsets.all(8), decoration: const BoxDecoration(color: Colors.white24, shape: BoxShape.circle), child: const Icon(Icons.notifications, color: Colors.white)),
                      ],
                    ),
                    const SizedBox(height: 25),
                    Text("Ready for Adventure?", style: GoogleFonts.poppins(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white)),
                    Text("Discover the north of Pakistan", style: GoogleFonts.poppins(fontSize: 16, color: Colors.white70)),
                    const SizedBox(height: 30),
                    // Search Bar (Fixed Position)
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
                      ),
                      child: const TextField(
                        decoration: InputDecoration(
                          hintText: "Search places...",
                          border: InputBorder.none,
                          icon: Icon(Icons.search, color: Colors.grey),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 25),

          // DESTINATIONS LIST (Fixed with Images)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text("Popular Destinations", style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(height: 15),
          SizedBox(
            height: 220,
            child: ListView.builder(
              padding: const EdgeInsets.only(left: 20),
              scrollDirection: Axis.horizontal,
              itemCount: destinations.length,
              itemBuilder: (context, index) {
                final place = destinations[index];
                return GestureDetector(
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => PlaceDetailScreen(place: place))),
                  child: Container(
                    width: 180,
                    margin: const EdgeInsets.only(right: 15),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      // Image added here
                      image: DecorationImage(image: NetworkImage(place.image), fit: BoxFit.cover),
                      boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 8, offset: const Offset(0, 4))],
                    ),
                    child: Stack(
                      children: [
                        // Gradient for text readability
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            gradient: LinearGradient(begin: Alignment.bottomCenter, end: Alignment.topCenter, colors: [Colors.black.withOpacity(0.8), Colors.transparent]),
                          ),
                        ),
                        Positioned(
                          bottom: 15, left: 15, right: 15,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(place.name, style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                              Text(place.location, style: const TextStyle(color: Colors.white70, fontSize: 12)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 50),
        ],
      ),
    );
  }
}

// --- PLACE DETAIL SCREEN (With Tabs & Error Handling for Image) ---
class PlaceDetailScreen extends StatefulWidget {
  final Place place;
  const PlaceDetailScreen({super.key, required this.place});
  @override
  State<PlaceDetailScreen> createState() => _PlaceDetailScreenState();
}

class _PlaceDetailScreenState extends State<PlaceDetailScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  @override
  void initState() { super.initState(); _tabController = TabController(length: 2, vsync: this); }

  @override
  Widget build(BuildContext context) {
    final relevantHotels = allHotels.where((h) => h.location == widget.place.name).toList();
    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          SliverAppBar(
            expandedHeight: 250,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(widget.place.name, style: const TextStyle(color: Colors.white, shadows: [Shadow(blurRadius: 10, color: Colors.black)])),
              background: Image.network(
                widget.place.image, 
                fit: BoxFit.cover,
                // Error Builder added
                errorBuilder: (context, error, stackTrace) => Container(color: Colors.grey[300], child: const Icon(Icons.broken_image, color: Colors.grey)),
              ),
            ),
          ),
          SliverPersistentHeader(
            delegate: _SliverAppBarDelegate(
              TabBar(
                controller: _tabController,
                labelColor: kPrimaryColor,
                unselectedLabelColor: Colors.grey,
                indicatorColor: kPrimaryColor,
                tabs: const [Tab(text: "Itinerary"), Tab(text: "Hotels")],
              ),
            ),
            pinned: true,
          ),
        ],
        body: TabBarView(
          controller: _tabController,
          children: [
            // TAB 1: ITINERARY
            ListView.separated(
              padding: const EdgeInsets.all(20),
              itemCount: widget.place.itinerary.length,
              separatorBuilder: (context, index) => const SizedBox(height: 20),
              itemBuilder: (context, index) {
                final event = widget.place.itinerary[index];
                return Row(children: [
                  Column(children: [
                    Icon(event.icon, color: kPrimaryColor),
                    if(index != widget.place.itinerary.length -1) Container(height: 40, width: 2, color: Colors.grey[300])
                  ]),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(15),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5)]),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text(event.day, style: const TextStyle(fontWeight: FontWeight.bold, color: kAccentColor)),
                        Text(event.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        Text(event.description, style: const TextStyle(color: Colors.grey, fontSize: 13)),
                      ]),
                    ),
                  )
                ]);
              },
            ),
            // TAB 2: HOTELS
            relevantHotels.isEmpty ? const Center(child: Text("No hotels found.")) :
            ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: relevantHotels.length,
              itemBuilder: (context, index) {
                final hotel = relevantHotels[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(10),
                    leading: ClipRRect(borderRadius: BorderRadius.circular(10), child: Image.network(hotel.image, width: 80, height: 80, fit: BoxFit.cover)),
                    title: Text(hotel.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text("PKR ${hotel.basePrice}/night\n⭐ ${hotel.rating}"),
                    trailing: ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: kPrimaryColor, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => BookingScreen(hotel: hotel))),
                      child: const Text("Book", style: TextStyle(color: Colors.white)),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// --- BOOKING STEP 1: SELECT ROOMS/GUESTS ---
class BookingScreen extends StatefulWidget {
  final Hotel hotel;
  const BookingScreen({super.key, required this.hotel});
  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  DateTime selectedDate = DateTime.now().add(const Duration(days: 1));
  int rooms = 1;
  int guests = 2;

  int get total => widget.hotel.basePrice * rooms;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.hotel.name)),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Date Picker
            ListTile(
              title: const Text("Check-in Date"),
              subtitle: Text(DateFormat('EEE, d MMM yyyy').format(selectedDate), style: const TextStyle(fontWeight: FontWeight.bold, color: kPrimaryColor)),
              trailing: const Icon(Icons.calendar_today),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: BorderSide(color: Colors.grey.shade300)),
              onTap: () async {
                DateTime? d = await showDatePicker(context: context, initialDate: selectedDate, firstDate: DateTime.now(), lastDate: DateTime(2026));
                if (d != null) setState(() => selectedDate = d);
              },
            ),
            const SizedBox(height: 20),
            // Rooms & Guests
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildCounter("Rooms", rooms, (val) => setState(() => rooms = val)),
                _buildCounter("Guests", guests, (val) => setState(() => guests = val)),
              ],
            ),
            const Spacer(),
            // Total & Continue
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text("Total Price"), Text("PKR $total", style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: kPrimaryColor))]),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: kPrimaryColor, padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                  onPressed: () {
                     if (guests > rooms * 2) {
                      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Max 2 guests per room. Please add rooms.")));
                      return;
                    }
                    // Navigate to Booking Form
                    Navigator.push(context, MaterialPageRoute(builder: (context) => BookingFormScreen(hotel: widget.hotel, rooms: rooms, guests: guests, total: total, date: selectedDate)));
                  },
                  child: const Text("Continue", style: TextStyle(color: Colors.white, fontSize: 16)),
                )
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildCounter(String label, int val, Function(int) onChange) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        Container(
          decoration: BoxDecoration(border: Border.all(color: Colors.grey.shade300), borderRadius: BorderRadius.circular(30)),
          child: Row(
            children: [
              IconButton(onPressed: () => val > 1 ? onChange(val - 1) : null, icon: const Icon(Icons.remove)),
              Text("$val", style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              IconButton(onPressed: () => onChange(val + 1), icon: const Icon(Icons.add)),
            ],
          ),
        )
      ],
    );
  }
}

// --- BOOKING STEP 2: FORM & CONFIRM ---
class BookingFormScreen extends StatefulWidget {
  final Hotel hotel;
  final int rooms, guests, total;
  final DateTime date;
  const BookingFormScreen({super.key, required this.hotel, required this.rooms, required this.guests, required this.total, required this.date});

  @override
  State<BookingFormScreen> createState() => _BookingFormScreenState();
}

class _BookingFormScreenState extends State<BookingFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _cnicController = TextEditingController();

  void _submitBooking() {
    if (_formKey.currentState!.validate()) {
      // Save booking
      myBookings.add(Booking(hotelName: widget.hotel.name, userName: _nameController.text, rooms: widget.rooms, guests: widget.guests, totalPrice: widget.total, date: widget.date));
      
      // Show Success & Navigate
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (ctx) => AlertDialog(
          title: const Icon(Icons.check_circle, color: Colors.green, size: 60),
          content: const Text("Booking Confirmed Successfully!", textAlign: TextAlign.center),
          actions: [TextButton(onPressed: () {
            Navigator.pop(ctx); // Close Dialog
             // Navigate back to main container and switch to trips tab
             Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => const MainContainer()), (route) => false);
             // Note: In a real app with state management, you'd switch the tab index here.
             // For simplicity, we are pushing MainContainer which defaults to Home, but data is saved.
          }, child: const Text("Go to Trips"))],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Guest Details")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Booking Summary", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: kPrimaryColor)),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(color: kPrimaryColor.withOpacity(0.05), borderRadius: BorderRadius.circular(12)),
                child: Column(children: [
                  _summaryRow("Hotel", widget.hotel.name),
                  _summaryRow("Date", DateFormat('d MMM yyyy').format(widget.date)),
                  _summaryRow("Rooms", "${widget.rooms}"),
                  const Divider(),
                  _summaryRow("Total To Pay", "PKR ${widget.total}", isBold: true),
                ]),
              ),
              const SizedBox(height: 30),
               Text("Enter Your Details", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: kPrimaryColor)),
               const SizedBox(height: 15),
              _buildTextField(controller: _nameController, label: "Full Name", icon: Icons.person),
              const SizedBox(height: 15),
              _buildTextField(controller: _phoneController, label: "Phone Number", icon: Icons.phone, type: TextInputType.phone),
              const SizedBox(height: 15),
              _buildTextField(controller: _cnicController, label: "CNIC Number", icon: Icons.credit_card, type: TextInputType.number),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: kPrimaryColor, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                  onPressed: _submitBooking,
                  child: const Text("Confirm Booking", style: TextStyle(color: Colors.white, fontSize: 18)),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({required TextEditingController controller, required String label, required IconData icon, TextInputType type = TextInputType.text}) {
    return TextFormField(
      controller: controller,
      keyboardType: type,
      decoration: InputDecoration(labelText: label, prefixIcon: Icon(icon), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
      validator: (value) => value == null || value.isEmpty ? "Please enter $label" : null,
    );
  }

  Widget _summaryRow(String key, String value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(key, style: const TextStyle(color: Colors.grey)), Text(value, style: TextStyle(fontWeight: isBold ? FontWeight.bold : FontWeight.normal, fontSize: isBold ? 16 : 14))]),
    );
  }
}

// --- MY TRIPS SCREEN ---
class MyTripsScreen extends StatelessWidget {
  const MyTripsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Trips"), automaticallyImplyLeading: false),
      body: myBookings.isEmpty ? const Center(child: Text("No upcoming trips.")) :
      ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: myBookings.length,
        itemBuilder: (context, index) {
          final b = myBookings[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 15),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                children: [
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    Text(b.hotelName, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                    Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: Colors.green[100], borderRadius: BorderRadius.circular(8)), child: const Text("Confirmed", style: TextStyle(color: Colors.green, fontSize: 12, fontWeight: FontWeight.bold)))
                  ]),
                  const Divider(height: 25),
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text("Date", style: TextStyle(color: Colors.grey, fontSize: 12)), Text(DateFormat('d MMM').format(b.date), style: const TextStyle(fontWeight: FontWeight.bold))]),
                    Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text("Booked By", style: TextStyle(color: Colors.grey, fontSize: 12)), Text(b.userName, style: const TextStyle(fontWeight: FontWeight.bold))]),
                    Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text("Total", style: TextStyle(color: Colors.grey, fontSize: 12)), Text("PKR ${b.totalPrice}", style: TextStyle(fontWeight: FontWeight.bold, color: kPrimaryColor))]),
                  ]),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

// --- HELPER ---
class _SliverAppBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar _tabBar;
  _SliverAppBarDelegate(this._tabBar);
  @override double get minExtent => _tabBar.preferredSize.height;
  @override double get maxExtent => _tabBar.preferredSize.height;
  @override Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) => Container(color: Colors.white, child: _tabBar);
  @override bool shouldRebuild(_SliverAppBarDelegate oldDelegate) => false;
}