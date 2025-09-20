import 'dart:typed_data';

import 'package:album/pages/folder_page.dart';
import 'package:flutter/material.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:photo_manager_image_provider/photo_manager_image_provider.dart';
import 'package:video_thumbnail/video_thumbnail.dart';

import '../utilities/functions.dart';

class AlbumsPage extends StatefulWidget{
  const AlbumsPage({super.key});

  @override
  State<AlbumsPage> createState() => _AlbumsPageState();
}

class _AlbumsPageState extends State<AlbumsPage> {
  List<Map<String, dynamic>> currentAlbums = [];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _loadGallery();
  }
  @override
  Widget build(BuildContext context) {
    final size = (MediaQuery.of(context).size.width -20)/3;
    print("called");

    return Scaffold(
        appBar: AppBar(
          title: Text("Albums"),
        ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5),
        child: GridView.count(
          childAspectRatio: 0.75,
          mainAxisSpacing: 5,crossAxisSpacing: 5,crossAxisCount: 3, children: currentAlbums.map((folder) {
          return GestureDetector(
            onTap: () {
              print(folder);
              Navigator.of(context).push(MaterialPageRoute(builder: (context) => FolderPage(id: folder["id"], folderName: folder["folderName"],),));
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: size,
                  width: size,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),

                  ),
                  clipBehavior: Clip.antiAliasWithSaveLayer,
                  child: folder["typeImg"]? Image(fit: BoxFit.cover,image: AssetEntityImageProvider( folder["image"][0], isOriginal: false)): buildVideoThumbnail(folder["image"][0]),
                ),
                Text(folder["folderName"], overflow: TextOverflow.ellipsis,softWrap: true,),
                Text(folder["imageCount"].toString(),style: TextStyle(fontSize: 10),),
              ],
            ),
          );
        },).toList(),),
      ),


    );
  }




  Future<void> _loadGallery() async {
    final permitted = await PhotoManager.requestPermissionExtend();
     if(permitted.isAuth){
       List<AssetPathEntity> albums = await PhotoManager.getAssetPathList(
         onlyAll: false,
         type:  RequestType.common,

       );
        if(albums.isNotEmpty){
          for(int i = 0; i< albums.length; i++){
            final img = await albums[i].getAssetListRange(start: 0, end: 1);
            Map<String, dynamic> folder = {};
            folder["folderName"] = albums[i].name;
            folder["id"] = albums[i].id;
            folder["imageCount"] =await albums[i].assetCountAsync;
            folder["typeImg"] = false;
            if(img.isNotEmpty){
              print(img.first.type);
              if(img.first.type == AssetType.image){
                folder["typeImg"] = true;
              }else if(img.first.type == AssetType.video){
                
              }

            }
            folder["image"] = img;

            currentAlbums.add(folder);
          }

          setState(() {

          });
          print(currentAlbums.first);
        }
     }else{
       PhotoManager.openSetting();
     }
  }

}