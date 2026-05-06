import 'package:adventurer_guild/models/quest_item.dart';
import 'package:flutter/material.dart';

class DetailQuestWidget extends StatefulWidget {
  final QuestItem quest;
  const DetailQuestWidget({super.key, required this.quest});

  @override
  State<DetailQuestWidget> createState() => _DetailQuestWidgetState();
}

class _DetailQuestWidgetState extends State<DetailQuestWidget> {
  late bool isTaken;

  @override
  void initState() {
    super.initState();
    isTaken = widget.quest.complete;
  }

  Future<bool> _handlePop() async {
    Navigator.pop(context, widget.quest.copyWith(complete: isTaken));
    return false;
  }

  @override
  Widget build(BuildContext context) {
    final colorSheme = Theme.of(context).colorScheme;
    return WillPopScope(
      onWillPop: _handlePop,
      child: Scaffold(
        backgroundColor: const Color(0xFFF6FDFF),
        appBar: AppBar(
          elevation: 0,
          backgroundColor: colorSheme.primary,
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: colorSheme.onPrimary),
            onPressed: () => _handlePop(),
          ),
          title: Text(
            'Detail Quest',
            style: TextStyle(color: colorSheme.onPrimary),
          ),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(18.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(24),
                      child: Image.network(
                        widget.quest.imageUrl,
                        height: 230,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      bottom: 18,
                      left: 18,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.55),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Text(
                          'Rank ${widget.quest.rank}',
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 22),
                Text(
                  widget.quest.title,
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: colorSheme.primary),
                ),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 26,
                        offset: const Offset(0, 16),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Reward',
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: colorSheme.primary),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        widget.quest.reward,
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Description',
                        style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: colorSheme.primary),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        widget.quest.description,
                        style: TextStyle(fontSize: 15, color: Colors.grey.shade700, height: 1.6),
                      ),
                      const SizedBox(height: 22),
                      ElevatedButton(
                        onPressed: () {
                          setState(() {
                            isTaken = !isTaken;
                          });
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: isTaken ? Colors.green.shade700 : colorSheme.primary,
                          minimumSize: const Size.fromHeight(58),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                        ),
                        child: Text(
                          isTaken ? 'Quest Diambil' : 'Ambil Quest',
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
