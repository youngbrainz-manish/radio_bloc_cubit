import 'package:flutter/material.dart';
import 'package:myapp/dashboard/screens/home/channel.dart';
import 'package:myapp/dashboard/screens/home/channel_service.dart';
import 'package:myapp/widgets/gradient_scaffold.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ChannelService _channelService = ChannelService();
  late Future<List<Channel>> _channels;

  @override
  void initState() {
    super.initState();
    _channels = _channelService.getChannels();
  }

  @override
  Widget build(BuildContext context) {
    return GradientScaffold(
      appBar: AppBar(title: const Text('Home'),),
      body: FutureBuilder<List<Channel>>(
        future: _channels,
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return ListView.builder(
              padding: const EdgeInsets.only(top: 100, left: 8, right: 8),
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                Channel channel = snapshot.data![index];
                return Card(
                  color: Colors.white.withOpacity(0.8),
                  child: ListTile(
                    leading: Image.network(
                      channel.favicon,
                      width: 40,
                      height: 40,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(
                          Icons.broken_image,
                          size: 40,
                        );
                      },
                    ),
                    title: Text(
                      channel.name,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text('${channel.language} - ${channel.country}'),
                    trailing: Text('${channel.votes} votes'),
                  ),
                );
              },
            );
          } else if (snapshot.hasError) {
            return Center(
              child: Text(
                '${snapshot.error}',
                style: const TextStyle(color: Colors.white),
              ),
            );
          }

          return const Center(
            child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          );
        },
      ),
    );
  }
}
