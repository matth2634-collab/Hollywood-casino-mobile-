import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../config/app_theme.dart';

class ContestsListScreen extends StatefulWidget {
  const ContestsListScreen({Key? key}) : super(key: key);

  @override
  State<ContestsListScreen> createState() => _ContestsListScreenState();
}

class _ContestsListScreenState extends State<ContestsListScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightBg,
      appBar: AppBar(
        title: const Text('Contests'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(text: 'Featured'),
            Tab(text: 'Cash Games'),
            Tab(text: 'Tournaments'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _FeaturedContests(),
          _CashGamesTab(),
          _TournamentsTab(),
        ],
      ),
    );
  }
}

class _FeaturedContests extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: 5,
      itemBuilder: (context, index) => _ContestTile(
        title: 'Showdown Slate',
        subtitle: 'KC vs SF - 8:20 PM ET',
        entryFee: 27,
        entries: 15432,
        maxEntries: 50000,
        prizePool: '\$347.5K',
        onTap: () => context.go('/contests/detail'),
      ),
    );
  }
}

class _CashGamesTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: 8,
      itemBuilder: (context, index) => _ContestTile(
        title: '3-Max Cash Game',
        subtitle: 'Double Up - Win \$${54 + (index * 5)}',
        entryFee: 27 + (index * 5),
        entries: 1234 + (index * 100),
        maxEntries: 5000,
        prizePool: '\$${150 + (index * 20)}K',
        onTap: () => context.go('/contests/detail'),
      ),
    );
  }
}

class _TournamentsTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: 3,
      itemBuilder: (context, index) => _ContestTile(
        title: 'Millionaire Maker',
        subtitle: 'Win up to \$1,000,000',
        entryFee: 27,
        entries: 45123 + (index * 1000),
        maxEntries: 100000,
        prizePool: '\$${2.7 + (index * 0.5)}M',
        onTap: () => context.go('/contests/detail'),
      ),
    );
  }
}

class _ContestTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final double entryFee;
  final int entries;
  final int maxEntries;
  final String prizePool;
  final VoidCallback onTap;

  const _ContestTile({
    required this.title,
    required this.subtitle,
    required this.entryFee,
    required this.entries,
    required this.maxEntries,
    required this.prizePool,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final fillPercent = (entries / maxEntries) * 100;
    final isFull = fillPercent >= 90;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: Theme.of(context)
                              .textTheme
                              .bodyLarge
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          subtitle,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        prizePool,
                        style: TextStyle(
                          color: AppTheme.secondary,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const Text(
                        'Prize Pool',
                        style: TextStyle(fontSize: 11, color: Colors.grey),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: fillPercent / 100,
                  minHeight: 6,
                  backgroundColor: Colors.grey[300],
                  valueColor: AlwaysStoppedAnimation(
                    isFull ? Colors.red : AppTheme.primary,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Text(
                        '\$$entryFee',
                        style: TextStyle(
                          color: AppTheme.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Text(
                        '$entries / $maxEntries Entries',
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                    ],
                  ),
                  if (!isFull)
                    ElevatedButton(
                      onPressed: onTap,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.primary,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                      ),
                      child: const Text(
                        'Enter',
                        style: TextStyle(fontSize: 12),
                      ),
                    )
                  else
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.grey[300],
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: const Text(
                        'Full',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
