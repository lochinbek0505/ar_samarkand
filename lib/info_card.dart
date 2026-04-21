import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart'; // Yangi
import 'package:url_launcher/url_launcher.dart'; // Yangi

import 'TTSService.dart';
import 'colors.dart';
import 'landmark.dart';

class InfoCard extends StatefulWidget {
  final Landmark landmark;

  const InfoCard({Key? key, required this.landmark}) : super(key: key);

  @override
  State<InfoCard> createState() => _InfoCardState();
}

class _InfoCardState extends State<InfoCard> {
  bool isPlaying = false;
  String selectedLanguage = 'uz';
  late YoutubePlayerController _youtubeController;

  @override
  void initState() {
    super.initState();
    // YouTube ID ni linkdan ajratib olish
    final videoId = YoutubePlayer.convertUrlToId(widget.landmark.image) ?? '';
    _youtubeController = YoutubePlayerController(
      initialVideoId: videoId,
      flags: const YoutubePlayerFlags(
        autoPlay: false,
        mute: false,
        disableDragSeek: false,
        loop: false,
        isLive: false,
        forceHD: false,
      ),
    );
  }

  @override
  void dispose() {
    _youtubeController.dispose();
    super.dispose();
  }

  // Xaritada yo'nalish chizish funksiyasi
  Future<void> _launchNavigation() async {
    // Google Maps uchun universal URL (latitude va longitude orqali)
    // Bu URL foydalanuvchining joriy nuqtasidan (origin) ko'rsatilgan manzilgacha (destination)
    // yo'nalishni avtomatik chizib beradi.
    final String googleMapsUrl =
        "https://www.google.com/maps/dir/?api=1&destination=${widget.landmark.latitude},${widget.landmark.longitude}&travelmode=driving";

    // Apple Maps uchun (iOS foydalanuvchilari uchun muqobil variant, agar xohlasangiz)
    final String appleMapsUrl =
        "https://maps.apple.com/?daddr=${widget.landmark.latitude},${widget.landmark.longitude}";

    try {
      if (await canLaunchUrl(Uri.parse(googleMapsUrl))) {
        await launchUrl(
          Uri.parse(googleMapsUrl),
          mode: LaunchMode.externalApplication, // Ilovani tashqi (Google Maps) ilovada ochadi
        );
      } else if (await canLaunchUrl(Uri.parse(appleMapsUrl))) {
        // Agar Google Maps bo'lmasa Apple Maps-ni tekshiradi
        await launchUrl(
          Uri.parse(appleMapsUrl),
          mode: LaunchMode.externalApplication,
        );
      } else {
        throw 'Xaritani ochish imkoniyati mavjud emas';
      }
    } catch (e) {
      debugPrint(e.toString());
      // Agar xatolik bo'lsa Snackbar ko'rsatish
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Xarita ilovasi topilmadi')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.7, // Videoni hisobiga bir oz kattartirildi
      minChildSize: 0.4,
      maxChildSize: 0.95,
      builder: (context, scrollController) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: ListView(
            controller: scrollController,
            padding: const EdgeInsets.all(16),
            children: [
              Center(
                child: Container(
                  width: 40, height: 4,
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),

              // --- YOUTUBE PLAYER SECTION ---
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: // InfoCard ichidagi ListView ning bir qismi
                YoutubePlayerBuilder(
                  player: YoutubePlayer(
                    controller: _youtubeController,
                    showVideoProgressIndicator: true,
                  ),
                  builder: (context, player) {
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: player,
                    );
                  },
                ),
              ),

              const SizedBox(height: 16),

              Text(
                widget.landmark.getName(selectedLanguage),
                style: const TextStyle(
                  fontSize: 24,
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),

              Row(
                children: [
                  Chip(
                    label: Text(widget.landmark.category),
                    backgroundColor: AppColors.primary.withOpacity(0.2),
                  ),
                  const Spacer(),
                  const Icon(Icons.star, color: Colors.amber, size: 20),
                  const SizedBox(width: 4),
                  Text(
                    widget.landmark.rating.toString(),
                    style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
                  ),
                ],
              ),

              const SizedBox(height: 12),
              Row(
                children: [
                  _buildLanguageButton('uz', 'O‘zbek'),
                  _buildLanguageButton('en', 'English'),
                  _buildLanguageButton('ru', 'Русский'),
                ],
              ),

              const SizedBox(height: 16),
              Text(
                widget.landmark.getDescription(selectedLanguage),
                style: const TextStyle(fontSize: 15, height: 1.6, color: Colors.black87),
              ),

              const SizedBox(height: 24),

              // --- ACTION BUTTONS ---
              Row(
                children: [
                  // Ovozli eshitish tugmasi
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: _speakDescription,
                      icon: Icon(isPlaying ? Icons.stop : Icons.volume_up, color: Colors.white),
                      label: Text(isPlaying ? 'To‘xtat' : 'Eshit'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  // Yo'nalish chizish tugmasi
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: _launchNavigation,
                      icon: const Icon(Icons.directions, color: Colors.white),
                      label: const Text('Yo‘nalish'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green[700],
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  Widget _buildLanguageButton(String code, String label) {
    bool isSelected = selectedLanguage == code;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selectedLanguage = code),
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary : Colors.grey[100],
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: isSelected ? AppColors.primary : Colors.grey[300]!),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.black87,
              fontWeight: FontWeight.bold,
              fontSize: 13,
            ),
          ),
        ),
      ),
    );
  }

  void _speakDescription() async {
    final ttsService = Provider.of<TTSService>(context, listen: false);
    if (isPlaying) {
      await ttsService.stop();
      setState(() => isPlaying = false);
    } else {
      setState(() => isPlaying = true);
      await ttsService.speak(
        widget.landmark.getDescription(selectedLanguage),
        languageCode: selectedLanguage,
      );
      // TTS tugagach isPlayingni false qilish mantiqini TTSService ichida yoki completion handler orqali qilish kerak
    }
  }
}