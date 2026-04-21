import 'dart:async';

import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:logger/logger.dart';
import 'package:provider/provider.dart';
import 'package:yandex_mapkit/yandex_mapkit.dart';

import 'colors.dart';
import 'info_card.dart';
import 'landmark.dart';
import 'landmarks.dart';
import 'location_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  YandexMapController? mapController;
  Position? currentPosition;
  Landmark? selectedLandmark;
  final List<MapObject> mapObjects = [];
  final Logger logger = Logger();
  StreamSubscription<Position>? _locationSub;

  final Point samarqandCenter = const Point(
    latitude: 39.6565,
    longitude: 66.9927,
  );

  @override
  void initState() {
    super.initState();
    _addMarkers();      // MARKERLAR DARHOL QO‘SHILADI
    _initializeMap();   // location alohida ishlaydi
  }

  Future<void> _initializeMap() async {
    final locationService = Provider.of<LocationService>(context, listen: false);

    try {
      currentPosition = await locationService.getCurrentLocation().timeout(
        const Duration(seconds: 8),
      );
      if (mounted) setState(() {});
    } catch (e) {
      logger.e('getCurrentLocation error: $e');
      // location bo'lmasa ham map ishlayveradi
    }

    _locationSub = locationService.getLocationStream().listen(
          (Position position) {
        if (!mounted) return;
        setState(() => currentPosition = position);
        _checkProximity(position);
      },
      onError: (e) => logger.e('Location stream error: $e'),
    );
  }
  void _addMarkers() {
    mapObjects.clear();

    for (final landmark in LandmarksData.landmarks) {
      mapObjects.add(
        PlacemarkMapObject(
          mapId: MapObjectId(landmark.id),
          point: Point(
            latitude: landmark.latitude,
            longitude: landmark.longitude,
          ),
          isDraggable: false,
          opacity: 1.0,
          zIndex: 100,
          consumeTapEvents: true,
          icon: PlacemarkIcon.single(
            PlacemarkIconStyle(
              image: BitmapDescriptor.fromAssetImage('assets/img.png'),
              scale: 0.25,
            ),
          ),
          onTap: (mapObject, point) {
            logger.i('MARKER tapped: ${landmark.id}');
            _showLandmarkInfo(landmark);
          },
        ),
      );
    }

    setState(() {});
    logger.i('Markers count: ${mapObjects.length}');
  }
  void _showLandmarkInfo(Landmark landmark) {
    setState(() => selectedLandmark = landmark);
    _showBottomSheet(landmark);
  }

  void _showBottomSheet(Landmark landmark) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => InfoCard(landmark: landmark),
    );
  }

  void _checkProximity(Position position) {
    final locationService = Provider.of<LocationService>(context, listen: false);

    for (final landmark in LandmarksData.landmarks) {
      final distance = locationService.calculateDistance(
        position.latitude,
        position.longitude,
        landmark.latitude,
        landmark.longitude,
      );

      if (distance < 100 && selectedLandmark?.id != landmark.id) {
        _showProximityAlert(landmark);
        break;
      }
    }
  }

  void _showProximityAlert(Landmark landmark) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${landmark.nameUz} yaqin! Tap qilish uchun markerga bosing.'),
        duration: const Duration(seconds: 5),
        action: SnackBarAction(
          label: "Ko'rish",
          onPressed: () => _showLandmarkInfo(landmark),
        ),
      ),
    );
  }

  Future<void> _moveToUserOrCenter() async {
    if (mapController == null) return;

    final target = currentPosition == null
        ? samarqandCenter
        : Point(
      latitude: currentPosition!.latitude,
      longitude: currentPosition!.longitude,
    );

    await mapController!.moveCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(target: target, zoom: 14),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("AR Turistik Yo'riqnoma"),
        centerTitle: true,
        elevation: 0,
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: YandexMap(
        onMapCreated: (controller) async {
          mapController = controller;
          await mapController!.moveCamera(
            CameraUpdate.newCameraPosition(
              CameraPosition(target: samarqandCenter, zoom: 13),
            ),
          );
          logger.i('Map created and centered');
        },
        onMapTap: (point) {
          logger.i('Map tapped at: ${point.latitude}, ${point.longitude}');
        },
        mapObjects: mapObjects,
        zoomGesturesEnabled: true,
        scrollGesturesEnabled: true,
        rotateGesturesEnabled: true,
        tiltGesturesEnabled: true,
        nightModeEnabled: false,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _moveToUserOrCenter,
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.my_location),
      ),
    );
  }

  @override
  void dispose() {
    _locationSub?.cancel();
    mapController?.dispose();
    super.dispose();
  }
}