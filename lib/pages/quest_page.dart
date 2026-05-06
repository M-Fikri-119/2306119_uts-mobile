import 'package:adventurer_guild/models/quest_item.dart';
import 'package:adventurer_guild/widgets/chip_widget.dart';
import 'package:adventurer_guild/widgets/header_widget.dart';
import 'package:adventurer_guild/widgets/quest_widget.dart';
import 'package:flutter/material.dart';

final List<QuestItem> _initialQuestData = [
  QuestItem(
    id: '1',
    title: 'A Golden Opportunity',
    rank: 'A',
    reward: '120 Gold',
    description: 'Fight the guy from nowhere.',
    imageUrl: 'https://images.unsplash.com/photo-1618230323178-87b11b4b38ff?auto=format&fit=crop&w=1200&q=80',
    complete: true,
  ),
  QuestItem(
    id: '2',
    title: 'Find Kazuma Kiryu',
    rank: 'C',
    reward: '80 Gold',
    description: 'Search the old Man the name is Kazuma Kiryu.',
    imageUrl: 'https://images.unsplash.com/photo-1516979187457-637abb4f9353?auto=format&fit=crop&w=1200&q=80',
    complete: false,
  ),
  QuestItem(
    id: '3',
    title: 'One Mans trash',
    rank: 'SSS',
    reward: '500 Gold',
    description: ' Travel along the west end of Misaki St. and you will see a giant mountain of trash.',
    imageUrl: 'https://images.unsplash.com/photo-1510051644827-4a9432798d00?auto=format&fit=crop&w=1200&q=80',
    complete: false,
  ),
  QuestItem(
    id: '4',
    title: 'Who is That Sujimon?',
    rank: 'F',
    reward: '20 Gold',
    description: 'This one is found as part of the story, as you travel towards Otohime Land. It gives you access to the Sujidex.',
    imageUrl: 'https://images.unsplash.com/photo-1501004318641-b39e6451bec6?auto=format&fit=crop&w=1200&q=80',
    complete: false,
  ),
  QuestItem(
    id: '5',
    title: 'A Trip to Pound Town',
    rank: 'E',
    reward: '50 Gold',
    description: 'This substory is found as part of the story, on your return trip to Otohime Land after visiting Sunlight Castle.',
    imageUrl: 'https://images.unsplash.com/photo-1527799820373-952c1c6376f5?auto=format&fit=crop&w=1200&q=80',
    complete: false,
  ),
  QuestItem(
    id: '6',
    title: 'How To Be a Part-time Hero',
    rank: 'F',
    reward: '15 Gold',
    description: 'This substory is unavoidable as part of the story, and you complete it as your first objective in the chapter. It gives you access to Part-time Hero.',
    imageUrl: 'https://images.unsplash.com/photo-1520690395973-95a1ae0129cb?auto=format&fit=crop&w=1200&q=80',
    complete: false,
  ),
];

class QuestPage extends StatefulWidget {
  final String name;
  final int level;
  final String role;
  final String rank;

  const QuestPage({
    super.key,
    required this.name,
    required this.level,
    required this.rank,
    required this.role,
  });

  @override
  State<QuestPage> createState() => _QuestPageState();
}

class _QuestPageState extends State<QuestPage> {
  late List<QuestItem> quests;

  @override
  void initState() {
    super.initState();
    quests = _initialQuestData.map((quest) => quest.copyWith()).toList();
  }

  Future<void> _openQuestDetail(QuestItem quest) async {
    final updated = await Navigator.pushNamed(context, "/detail", arguments: quest) as QuestItem?;
    if (updated != null) {
      setState(() {
        final index = quests.indexWhere((item) => item.id == updated.id);
        if (index != -1) {
          quests[index] = updated;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorSheme = Theme.of(context).colorScheme;
    return Container(
      decoration: BoxDecoration(
        image: DecorationImage(
          image: NetworkImage('https://images.unsplash.com/photo-1518709268805-4e9042af2176?auto=format&fit=crop&w=1200&q=80'), // Fantasy forest background
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(
            Colors.black.withOpacity(0.4),
            BlendMode.darken,
          ),
        ),
      ),
      child: Column(
        children: [
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [colorSheme.primary.withOpacity(0.9), colorSheme.secondary.withOpacity(0.8)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(32),
                bottomRight: Radius.circular(32),
              ),
            ),
            padding: const EdgeInsets.fromLTRB(20, 28, 20, 24),
            child: Column(
              children: [
                HeaderWidget(name: widget.name, level: widget.level, role: widget.role, rank: widget.rank),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    ChipWidget(
                      color: Color(0xFFEE6B6B),
                      icon: Icons.favorite,
                      label: "HP: ",
                      value: 80,
                    ),
                    ChipWidget(
                      color: Color(0xFF5F9DF7),
                      icon: Icons.shield,
                      label: "Shield: ",
                      value: 100,
                    ),
                    ChipWidget(
                      color: Color(0xFFF2A74A),
                      icon: Icons.local_fire_department,
                      label: "Damage: ",
                      value: 170,
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Today's Quest",
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                    Text(
                      "${quests.where((quest) => !quest.complete).length} Open",
                      style: TextStyle(fontSize: 14, color: Colors.white.withOpacity(0.9)),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
              child: ListView.separated(
                itemCount: quests.length,
                separatorBuilder: (_, __) => const SizedBox(height: 14),
                itemBuilder: (context, index) {
                  final quest = quests[index];
                  return QuestWidget(
                    complete: quest.complete,
                    rank: quest.rank,
                    title: quest.title,
                    onTap: () => _openQuestDetail(quest),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
