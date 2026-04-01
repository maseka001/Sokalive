import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

/// Matches screen with a scrollable date-based tab bar.
class Matches extends StatefulWidget {
  const Matches({super.key});

  @override
  State<Matches> createState() => _MatchesState();
}

class _MatchesState extends State<Matches> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late List<String> tabLabels;
  late List<Widget> tabViews;

  final int daysBefore = 7;
  final int daysAfter = 7;
  late final int todayIndex;

  bool _isSearching = false;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _initializeTabs();

    todayIndex = daysBefore;
    _tabController = TabController(
      length: tabLabels.length,
      vsync: this,
      initialIndex: todayIndex,
    );

    _tabController.addListener(() {
      setState(() {});
    });
  }

  void _initializeTabs() {
    final DateTime now = DateTime.now();
    final DateFormat formatter = DateFormat('EEE dd MMM');

    tabLabels = [];
    tabViews = [];

    for (int i = -daysBefore; i <= daysAfter; i++) {
      final date = now.add(Duration(days: i));

      String label;
      if (i == -1) {
        label = "Yesterday";
      } else if (i == 0) {
        label = "Today";
      } else if (i == 1) {
        label = "Tomorrow";
      } else {
        label = formatter.format(date);
      }

      tabLabels.add(label);
    }
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: _isSearching
            ? TextField(
                controller: _searchController,
                autofocus: true,
                decoration: const InputDecoration(
                  hintText: 'Search...',
                  border: InputBorder.none,
                ),
                style: const TextStyle(color: Colors.black),
              )
            : const Text('SokaLive'),
        actions: [
          if (!_isSearching)
            IconButton(
              icon: const Icon(Icons.calendar_today),
              onPressed: () async {
                final DateTime now = DateTime.now();
                final DateTime? picked = await showDatePicker(
                  context: context,
                  initialDate: now,
                  firstDate: now.subtract(const Duration(days: 365)),
                  lastDate: now.add(const Duration(days: 365)),
                );

                if (picked != null) {
                  final int diff = picked.difference(now).inDays;
                  final int tabIndex = daysBefore + diff;

                  if (tabIndex >= 0 && tabIndex < tabLabels.length) {
                    _tabController.animateTo(tabIndex);
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Selected date is out of range')),
                    );
                  }
                }
              },
            ),
          const SizedBox(width: 16),
          IconButton(
            icon: Icon(_isSearching ? Icons.close : Icons.search),
            onPressed: () {
              setState(() {
                _isSearching = !_isSearching;
                if (!_isSearching) {
                  _searchController.clear();
                }
              });
            },
          ),
          const SizedBox(width: 16),
        ],
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          tabs: tabLabels.map((label) => Tab(text: label)).toList(),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: tabLabels.map((label) {
          return _buildMatchDayContent(label);
        }).toList(),
      ),
      floatingActionButton: _tabController.index != todayIndex
          ? FloatingActionButton.extended(
              onPressed: () => _tabController.animateTo(todayIndex),
              label: const Text('TODAY'),
              icon: const Icon(Icons.today),
            )
          : null,
    );
  }

  Widget _buildMatchDayContent(String label) {
    return ListView(
      padding: const EdgeInsets.all(12.0),
      children: [
        const Text(
          'FIFA Club World Cup',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),

        // Group C
        
        _buildMatchCard('Bayern München', '2 - 1', 'Boca Juniors', status: 'FT'),

        _buildMatchCard('LAFC', '0 - 1', 'Espérance', status: 'FT'),

        _buildMatchCard('Inter', '10:00 PM', 'Urawa Red Diamonds'),

        _buildMatchCard('Mamelodi Sundowns FC', '3 - 4', 'Dortmund', status: '90'),

        const SizedBox(height: 20),
        Center(child: TextButton(onPressed: () {}, child: const Text('Hide All'))),
      ],
    );
  }



  Widget _buildMatchCard(String team1, String score, String team2, {String? status}) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6.0),
      child: ListTile(
        leading: status != null
            ? Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: status == '90' ? Colors.green : Colors.white,
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(status, style: const TextStyle(color: Colors.white)),
              )
            : null,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(child: Text(team1, overflow: TextOverflow.ellipsis)),
            Text(score, style: const TextStyle(fontWeight: FontWeight.bold)),
            Flexible(child: Text(team2, textAlign: TextAlign.right, overflow: TextOverflow.ellipsis)),
          ],
        ),
      ),
    );
  }
}
