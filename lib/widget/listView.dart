import 'package:flutter/material.dart';
import 'package:prak_mobile/model/Wisata.dart';
import 'package:prak_mobile/screen/detailPage.dart';

class BuildListView extends StatelessWidget {
  const BuildListView({super.key});

  @override
  Widget build(BuildContext context) {
    var wisata = Wisata();
    return ListView.builder(
      itemCount: wisata.data.length,
      itemBuilder: (context, index) {
        final item = wisata.data[index];
        return Padding(
          padding: const EdgeInsets.all(12),
          child: Card(
            elevation: 3,
            child: ListTile(
              contentPadding: EdgeInsets.all(10),
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  item['image']!, 
                  width: 80, 
                  height: 80, 
                  fit: BoxFit.cover,
                ),
              ),
              title: Text(
                item['title']!, 
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              subtitle: Text(
                item['description']!,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              trailing: Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailPage(
                      itemTitle: item['title']!,
                      image: item['image']!,
                      desc: item['description']!,
                    ),
                  )
                );
              },
            ),
          ),
        );
      },
    );
  }
}