import 'package:flutter/material.dart';
import '../../services/location_service.dart';
import '../../models/theater_model.dart';
import '../../widgets/cinema_card.dart';
import '../auth/signin_screen.dart';

class TheaterScreen extends StatefulWidget {
  @override
  _TheaterScreenState createState() => _TheaterScreenState();
}

class _TheaterScreenState extends State<TheaterScreen> {
  String _currentCity = "Loading...";
  List<String> _cities = ["Jakarta", "Bandung", "Surabaya", "Bali", "Medan"];
  String _selectedCity = "Jakarta";
  List<Theater> _theaters = [];

  @override
  void initState() {
    super.initState();
    _initializeData();
  }

  void _initializeData() async {
    String city = await LocationService.getCurrentCity();
    setState(() {
      _currentCity = city;
      _selectedCity = city;
    });
    _loadTheaters();
  }

  void _loadTheaters() {
    List<Theater> dummyTheaters = [
      Theater(
        name: "CGV Grand Indonesia",
        address: "Jl. M.H. Thamrin No.1, $_selectedCity",
        movies: ["Avengers: Endgame", "Spider-Man: No Way Home", "The Batman"],
      ),
      Theater(
        name: "XXI Plaza Senayan",
        address: "Jl. Asia Afrika No.8, $_selectedCity",
        movies: ["Dune: Part Two", "John Wick 4", "Fast X"],
      ),
      Theater(
        name: "Cinema 21 Central Park",
        address: "Jl. Letjen S. Parman No.28, $_selectedCity",
        movies: ["Oppenheimer", "Barbie", "Mission Impossible 7"],
      ),
      Theater(
        name: "IMAX Pondok Indah",
        address: "Jl. Metro Pondok Indah, $_selectedCity",
        movies: ["Interstellar", "Avatar 2", "Black Panther 2"],
      ),
    ];

    setState(() {
      _theaters = dummyTheaters;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Color(0xFF1565C0), // Biru tua
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new,
            color: Color(0xFFFFD700), // Kuning keemasan
            size: 24,
          ),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => SignInScreen()),
            );
          },
        ),
        title: Text(
          'CINEMA FINDER',
          style: TextStyle(
            color: Color(0xFFFFD700), // Kuning keemasan
            fontSize: 20,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
        centerTitle: true,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Location Picker Section
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(16),
            color: Colors.white,
            child: Row(
              children: [
                Icon(
                  Icons.location_pin,
                  color: Colors.red,
                  size: 24,
                ),
                SizedBox(width: 12),
                Expanded(
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: _selectedCity,
                      isExpanded: true,
                      icon: Icon(
                        Icons.arrow_drop_down_circle,
                        color: Color(0xFF1565C0),
                      ),
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                      items: _cities.map((String city) {
                        return DropdownMenuItem<String>(
                          value: city,
                          child: Text(city),
                        );
                      }).toList(),
                      onChanged: (String? newValue) {
                        setState(() {
                          _selectedCity = newValue!;
                          _loadTheaters();
                        });
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          // Current Location Info
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            color: Colors.blue[50],
            child: Row(
              children: [
                Icon(
                  Icons.gps_fixed,
                  color: Colors.blue,
                  size: 16,
                ),
                SizedBox(width: 8),
                Text(
                  'Your location: $_currentCity',
                  style: TextStyle(
                    color: Colors.blue[700],
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          
          SizedBox(height: 8),
          
          // Theater List
          Expanded(
            child: _theaters.isEmpty
                ? Center(
                    child: CircularProgressIndicator(
                      color: Color(0xFF1565C0),
                    ),
                  )
                : ListView.builder(
                    itemCount: _theaters.length,
                    itemBuilder: (context, index) {
                      final theater = _theaters[index];
                      return CinemaCard(theater: theater);
                    },
                  ),
          ),
        ],
      ),
    );
  }
}