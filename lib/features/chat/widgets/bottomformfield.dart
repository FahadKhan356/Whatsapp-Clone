import 'dart:io';

import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:whatsapp_clone_responsive/commons/provider/Messagereplay.dart';
import 'package:whatsapp_clone_responsive/commons/utils/Enums/MessageEnum.dart';
import 'package:whatsapp_clone_responsive/commons/utils/showSnackbar.dart';
import 'package:whatsapp_clone_responsive/commons/utils/utils.dart';
import 'package:whatsapp_clone_responsive/features/chat/controller/chatController.dart';
import 'package:whatsapp_clone_responsive/features/chat/widgets/MessageReplayPreview.dart';
import 'package:whatsapp_clone_responsive/widgets/colors_.dart';

class Bottomformfield extends ConsumerStatefulWidget {
  final String recieverUid;
  Bottomformfield({
    required this.recieverUid,
    super.key,
  });

  @override
  ConsumerState<Bottomformfield> createState() => _BottomformfieldState();
}

class _BottomformfieldState extends ConsumerState<Bottomformfield> {
  TextEditingController messageController = TextEditingController();
  FlutterSoundRecorder? _soundRecorder;
  bool isShowSendButton = false;
  bool isRecordingInit = false;
  bool isRecording = false;
  bool showEmojiContainer = false;
  FocusNode focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _soundRecorder = FlutterSoundRecorder();
    initRecorder();
  }

  @override
  void dispose() {
    messageController.dispose();
    _soundRecorder?.closeRecorder();
    isRecordingInit = false;
    super.dispose();
  }

  Future<void> initRecorder() async {
    final status = await Permission.microphone.request();
    if (status != PermissionStatus.granted) {
      throw RecordingPermissionException('Microphone permission not granted');
    }
    await _soundRecorder!.openRecorder();
    setState(() {
      isRecordingInit = true;
    });
  }

  void sendTextMessage() async {
    if (isShowSendButton) {
      ref.read(chatControllerProvider).sendTextMessage(
          context, messageController.text.trim(), widget.recieverUid);
      messageController.text = '';
    } else {
      if (!isRecordingInit) {
        print('Recorder is not initialized');
        return;
      }

      final tempDir = await getTemporaryDirectory();
      var path = '${tempDir.path}/flutter_sound.aac';

      if (isRecording) {
        await stopRecording(path);
      } else {
        await startRecording(path);
      }
    }
  }

  Future<void> startRecording(String path) async {
    try {
      await _soundRecorder!.startRecorder(toFile: path);
      setState(
        () => isRecording = true,
      );
      print('recording is true');
    } catch (e) {
      print('Error starting recorder: $e');
    }
  }

  Future<void> stopRecording(String path) async {
    try {
      await _soundRecorder!.stopRecorder();
      setState(() => isRecording = false);
      sendMessageFile(File(path), MessageEnum.audio);
      print('recording is false');
    } catch (e) {
      print('Error stopping recorder: $e');
    }
  }

  void sendMessageFile(File file, MessageEnum messageEnum) {
    ref
        .read(chatControllerProvider)
        .sendFileMessage(widget.recieverUid, file, messageEnum);
  }

  void pickImage() async {
    var imagePath = await pickImageFromGallerymob(context);
    if (imagePath != null) {
      sendMessageFile(File(imagePath.path), MessageEnum.image);
    }
  }

  void pickVideoFile() async {
    var video = await pickVideo(context);
    if (video != null) {
      sendMessageFile(File(video.path), MessageEnum.video);
    }
  }

  void sendGifMessage() async {
    final gif = await pickGif(context);
    if (gif != null) {
      ref.read(chatControllerProvider).sendGifMessage(
          context, widget.recieverUid, gif.url, MessageEnum.gif);
    } else {
      showsnackbar(context: context, content: 'No GIF was selected');
    }
  }

  @override
  Widget build(BuildContext context) {
    var messageReplay = ref.watch(messageReplayProvider);
    bool isShowMessageReplay = messageReplay != null;
    return SingleChildScrollView(
      child: Column(
        children: [
          isShowMessageReplay
              ? Container(
                  height: 200,
                  child: SingleChildScrollView(child: MessageReplayPreview()),
                )
              : const SizedBox(),
          Row(
            children: [
              IconButton(
                onPressed: () {
                  setState(() {
                    showEmojiContainer = !showEmojiContainer;
                    if (showEmojiContainer) {
                      focusNode.unfocus();
                    } else {
                      focusNode.requestFocus();
                    }
                  });
                },
                icon: const Icon(Icons.emoji_emotions_outlined,
                    color: Colors.grey),
              ),
              IconButton(
                onPressed: sendGifMessage,
                icon: const Icon(Icons.gif, color: Colors.grey),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextFormField(
                    focusNode: focusNode,
                    controller: messageController,
                    style: const TextStyle(color: Colors.white),
                    onChanged: (value) {
                      setState(() {
                        isShowSendButton = value.isNotEmpty;
                      });
                    },
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: searchBarColor,
                      hintText: "Type a message",
                      hintStyle: const TextStyle(color: Colors.white),
                      border: OutlineInputBorder(
                        borderSide: BorderSide.none,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      contentPadding: const EdgeInsets.only(top: 10, left: 10),
                      suffixIcon: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            onPressed: pickImage,
                            icon: const Icon(Icons.camera_alt,
                                color: Colors.grey),
                          ),
                          IconButton(
                            onPressed: pickVideoFile,
                            icon: const Icon(Icons.attach_file,
                                color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              InkWell(
                onTap: sendTextMessage,
                child: CircleAvatar(
                  backgroundColor: tabColor,
                  child: Icon(
                    isShowSendButton
                        ? Icons.send
                        : isRecording
                            ? Icons.close
                            : Icons.mic,
                    color: Colors.white,
                    size: 30,
                  ),
                ),
              ),
            ],
          ),
          showEmojiContainer
              ? SizedBox(
                  height: 200,
                  child: EmojiPicker(
                    onEmojiSelected: (category, emoji) {
                      messageController.text += emoji.emoji;
                      setState(() {
                        if (!isShowSendButton) {
                          isShowSendButton = true;
                        }
                      });
                    },
                  ),
                )
              : const SizedBox(),
        ],
      ),
    );
  }
}
