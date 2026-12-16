import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'details_Screen.dart';

class Home extends StatefulWidget
{
  @override
  _HomeState createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final String apiKey = '62ecde037100123caba778531482ff49';

  List nowShowing = [];
  List popular = [];
  bool loading = true;
  bool openingMovie = false;
  String errorMessage = '';

  Future GetMovies(dynamic type) async {
    http.Response response = await http.get(Uri.parse(
        'https://api.themoviedb.org/3/movie/$type?api_key=$apiKey'));

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      print('API error: ${response.statusCode}');
    }
  }

  @override
  void initState() {
    super.initState();
    LoadMovies();
  }

  Future LoadMovies() async {

    dynamic data1 = await GetMovies('now_playing');
    dynamic data2 = await GetMovies('popular');

    setState(() {
      nowShowing = data1['results'];
      popular = data2['results'];
      loading = false;
    });

  }

  Future OpenMovie(dynamic id) async {
    if (openingMovie) return;
    setState(() { openingMovie = true; });

    dynamic movie = await GetMovies(id);

    setState(() { openingMovie = false; });
    Navigator.push(context,
        MaterialPageRoute(builder: (context) => DetailsScreen(movie: movie)));

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff07141e),
      appBar: AppBar(
        backgroundColor: Color(0xff07141e),
        title: Text('Movie World',style: TextStyle(color: Colors.white),),
      ),
      body: loading || openingMovie
          ? Center(child: CircularProgressIndicator())
          : errorMessage.isNotEmpty
          ? Center(child: Text(errorMessage, textAlign: TextAlign.center))
          : ListView(
        padding: EdgeInsets.all(16),
        children: [

          Text('Welcome back!', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold,color: Colors.white)),
          SizedBox(height: 25),
          Text('Now Showing', style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold,color: Colors.white)),
          SizedBox(height: 12),

          SizedBox(
            height: 244,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: nowShowing.length,
              itemBuilder: (context, index) {
                dynamic movie = nowShowing[index];
                return GestureDetector(
                  onTap: () { OpenMovie(movie['id']); },
                  child: Container(
                    width: 132,
                    margin: EdgeInsets.only(right: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: movie['poster_path'] == null
                              ? Container(width: 132, height: 180, color: Colors.white12, child: Icon(Icons.movie))
                              : Image.network('https://image.tmdb.org/t/p/w500${movie['poster_path']}',
                              width: 132, height: 180, fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) => Container(width: 132, height: 180, color: Colors.white12, child: Icon(Icons.movie))),
                        ),

                        SizedBox(height: 8),
                        Text(movie['title'], maxLines: 1, overflow: TextOverflow.ellipsis,style: TextStyle(color: Colors.white),),
                        SizedBox(height: 5),
                        Text('★ ${movie['vote_average']}', style: TextStyle(color: Colors.lime)),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          SizedBox(height: 15),
          Text('Popular', style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold,color: Colors.white)),
          SizedBox(height: 12),
          ListView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemCount: popular.length,
            itemBuilder: (context, index) {
              dynamic movie = popular[index];
              return GestureDetector(
                onTap: () { OpenMovie(movie['id']); },
                child: Container(
                  margin: EdgeInsets.only(bottom: 15),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: movie['poster_path'] == null
                            ? Container(width: 85, height: 120, color: Colors.white12, child: Icon(Icons.movie))
                            : Image.network('https://image.tmdb.org/t/p/w500${movie['poster_path']}',
                            width: 85, height: 120, fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) => Container(width: 85, height: 120, color: Colors.white12, child: Icon(Icons.movie))),
                      ),
                      SizedBox(width: 15),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(movie['title'], style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold,color: Colors.white)),
                            SizedBox(height: 8),
                            Text('★ ${movie['vote_average']}', style: TextStyle(color: Colors.lime)),
                            SizedBox(height: 8),
                            Text('Release: ${movie['release_date'] ?? 'Unknown'}', style: TextStyle(color: Colors.white70)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

