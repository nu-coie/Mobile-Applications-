import 'package:flutter/material.dart';

class DetailsScreen extends StatelessWidget {
  final dynamic movie;
  DetailsScreen({required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff07141e),
      appBar: AppBar(backgroundColor: Color(0xff07141e), title: Text('Movie Details',style: TextStyle(color: Colors.white),)),
      body: SingleChildScrollView(
        child: Column(
          children: [
            movie['backdrop_path'] == null && movie['poster_path'] == null
                ? Container(height: 330, width: double.infinity, color: Colors.white12, child: Icon(Icons.movie, size: 70))
                : Image.network(
              'https://image.tmdb.org/t/p/w780${movie['backdrop_path'] ?? movie['poster_path']}',
              height: 330,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(height: 330, width: double.infinity, color: Colors.white12, child: Icon(Icons.movie, size: 70)),
            ),
            Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                children: [
                  Text(movie['title'], textAlign: TextAlign.center, style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold,color: Colors.white)),
                  SizedBox(height: 12),
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 8,
                    children: [
                      for (dynamic genre in movie['genres'])
                        Chip(label: Text(genre['name'])),
                    ],
                  ),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Column(children: [Icon(Icons.star, color: Colors.lime), SizedBox(height: 6), Text('${movie['vote_average']} / 10')]),
                      Column(children: [Icon(Icons.timer, color: Colors.lime), SizedBox(height: 6), Text(movie['runtime'] == null || movie['runtime'] == 0 ? 'Unknown' : '${movie['runtime']} min')]),
                    ],
                  ),
                  SizedBox(height: 25),
                  Text('Overview', style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold,color: Colors.white)),
                  SizedBox(height: 10),
                  Text(movie['overview'] == null || movie['overview'] == '' ? 'No overview available.' : movie['overview'], textAlign: TextAlign.center, style: TextStyle(color: Colors.white70, height: 1.5)),
                  SizedBox(height: 25),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: Color(0xff82920b), foregroundColor: Colors.white, padding: EdgeInsets.all(15)),
                      onPressed: () { Navigator.pop(context); },
                      child: Text('Back to Movies',style: TextStyle(color: Colors.white),),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}