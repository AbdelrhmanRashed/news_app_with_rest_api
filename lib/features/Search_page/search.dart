import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mobile/features/Search_page/search_result/search_result.dart';
import 'package:mobile/features/home_cubit.dart';

class Search extends StatelessWidget {
  const Search({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(backgroundColor: Colors.white),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(15.0),
          child: Row(
            children: [
              Expanded(
                child: TextFormField(
                  onFieldSubmitted: (String v) {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) {
                          return SearchResult(query: v);
                        },
                      ),
                    );
                  },
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Color(0xfff3f3f3),
                    suffixIcon: Icon(Icons.clear_rounded),
                    hintStyle: TextStyle(color: Colors.brown),
                    hintText: "Search...",
                    prefixIcon: Icon(
                      Icons.search,
                      color: Color(0xff8A8184),
                      size: 20,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.transparent),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Color(0xff577CD9),
                        width: 2,
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(width: 10),
              Text("Cancel", style: TextStyle(color: Color(0xff0E0AB1))),
            ],
          ),
        ),
      ),
    );
  }
}
