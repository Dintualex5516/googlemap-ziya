import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';


void main(){
  runApp(const CurrentLocationFinder() );

}

class CurrentLocationFinder extends StatelessWidget {
  const CurrentLocationFinder({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'location ',
      theme: ThemeData(
        primarySwatch: Colors.purple
      ),
      home: MappScreen(),
    );
  }
}
class MappScreen extends StatefulWidget {
  const MappScreen({super.key});

  @override
  State<MappScreen> createState() => _MappScreenState();
}

class _MappScreenState extends State<MappScreen> {

  late GoogleMapController _controller;
  final Location _location=Location();
  LatLng? _currentPosition;

  @override
  void initState() {
  
    super.initState();
     _getLocation();
  }
  Future<void> _getLocation()async
  {
    var serviceEnabled =await _location.serviceEnabled();
    if(!serviceEnabled)
    {
      serviceEnabled=await _location.requestService();
      if(!serviceEnabled){ return;}
     
    }
  
  var permissionGranted= await  _location.hasPermission();
  if(permissionGranted==PermissionStatus.denied)
  {
     permissionGranted= await _location.requestPermission();
     if(permissionGranted != PermissionStatus.granted){
      return;
     }
    }

    var locationData= await _location.getLocation();
    setState(() {
      _currentPosition=LatLng(locationData.latitude!, locationData.longitude!);

    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar:AppBar(title: Text('My Location'),),
    body:  _currentPosition==null? const Center (child : CircularProgressIndicator()):
    GoogleMap(initialCameraPosition: CameraPosition(target: _currentPosition!,
    zoom:19,
    ),
    onMapCreated: (GoogleMapController controller){
      _controller =controller;
    },
    myLocationButtonEnabled: true,
    myLocationEnabled: true,
    ),
    
    
    
    
    
    );
  }
}