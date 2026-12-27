import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class YoutubeButton extends StatelessWidget {
  final String url;

  const YoutubeButton({super.key, required this.url});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ElevatedButton.icon(
          icon: const Icon(Icons.play_circle_outline),
          label: const Text('Watch on YouTube'),
          onPressed: () => _openVideo(context),
        ),
        const SizedBox(height: 8),
        Text(url, style: const TextStyle(color: Colors.grey)),
      ],
    );
  }


  Future<void> _openVideo(BuildContext context) async {
    bool isOpened = false;
    try {
      isOpened = await launchUrl(
        Uri.parse(url),
        mode: LaunchMode.externalApplication,
      );
    } catch (e) {
      isOpened = false;
    }

    if (!isOpened && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open the video')),
      );
    }
  }
}
