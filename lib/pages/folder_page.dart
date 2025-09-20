import 'package:album/pages/image_view.dart';
import 'package:album/utilities/functions.dart';
import 'package:flutter/material.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:photo_manager_image_provider/photo_manager_image_provider.dart';

class FolderPage extends StatefulWidget{
  final String folderName;
  final String id;
  const FolderPage({super.key, required this.id, required this.folderName});

  @override
  State<FolderPage> createState() => _FolderPageState();
}

class _FolderPageState extends State<FolderPage> {
  List<AssetEntity> currentFolder = [];
  @override
  void initState() {
    super.initState();
    _initialization();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.folderName),
      ),
      body: GridView.count(crossAxisCount: 4, mainAxisSpacing: 5, crossAxisSpacing: 5, children: currentFolder.map((element) {
        return GestureDetector(
          onTap: () {
            print(element);
            if(element.type == AssetType.image){
              Navigator.of(context).push(MaterialPageRoute(builder: (context) => ImageView(image: element),));
            }
          },
          child: element.type == AssetType.image ? Image(fit: BoxFit.cover,image: AssetEntityImageProvider( element, isOriginal: false)): buildVideoThumbnail(element),
        );
      },).toList(),),
    );
  }
  Future<void> _initialization() async {
    currentFolder = await getAlbumById(widget.id);
    print(currentFolder);
    setState(() {

    });
  }
  Future<List<AssetEntity>> getAlbumById(String id) async {
    AssetPathEntity? album = await AssetPathEntity.fromId(id);

    if (album != null) {
      final List<AssetEntity> assets = await album.getAssetListRange(
        start: 0,
        end: 50, // how many images to load
      );

      return assets;
    } else {
      return [];
    }


  }

}