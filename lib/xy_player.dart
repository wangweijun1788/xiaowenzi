import 'package:audioplayers/audioplayers.dart';

class XYAudioPlayer {
  static final XYAudioPlayer _instance = XYAudioPlayer._internal();
  XYAudioPlayer._internal();
  factory XYAudioPlayer() => _instance;

  final List<AudioPlayer> _players = [];

  /// 播放音效（播放结束后自动释放）
  Future<void> play(String filePath) async {
    final player = AudioPlayer();
    _players.add(player);

    // 播放音频
    await player.play(AssetSource(filePath));

    // 播放完成后自动释放
    player.onPlayerComplete.listen((_) {
      player.dispose();
      _players.remove(player);
    });
  }

  /// 停止所有音效
  Future<void> stopAll() async {
    for (var player in _players) {
      await player.stop();
      player.dispose();
    }
    _players.clear();
  }

  /// 释放所有音频资源（在退出应用时调用）
  void disposeAll() {
    for (var player in _players) {
      player.dispose();
    }
    _players.clear();
  }

  /// 统一管理音效文件
  static const Map<String, String> _audioFiles = {
    'zhongjiang': 'audio/zhongjiang.mp3',
  };

  /// 静态方法调用
  static void playAudio(String key) {
    final filePath = _audioFiles[key];
    if (filePath != null) {
      XYAudioPlayer().play(filePath);
    }
  }

  // 中奖声音
  static void playZhongJiangAudio() => playAudio('zhongjiang');
}