import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:myapp/dashboard/screens/home/channel.dart';

class ChannelService {
  Future<List<Channel>> getChannels() async {
    final String response = await rootBundle.loadString('lib/data/in.json');
    final data = await json.decode(response) as List;
    return data.map((e) => Channel.fromJson(e)).toList();
  }
}
