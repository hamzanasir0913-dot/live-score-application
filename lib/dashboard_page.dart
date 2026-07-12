import 'package:flutter/material.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),

              // ICC Rankings Section
              _buildSectionHeader('ICC Rankings', Icons.emoji_events),
              const SizedBox(height: 12),

              // T20I Team Rankings Card
              _buildRankingsCard(
                title: 'T20I Team Rankings',
                icon: Icons.emoji_events,
                color: Colors.purple,
                teams: [
                  {'rank': '1', 'team': 'India', 'rating': '272'},
                  {'rank': '2', 'team': 'Australia', 'rating': '267'},
                  {'rank': '3', 'team': 'England', 'rating': '265'},
                  {'rank': '4', 'team': 'South Africa', 'rating': '260'},
                  {'rank': '5', 'team': 'West Indies', 'rating': '254'},
                ],
              ),

              const SizedBox(height: 12),

              // ODI Team Rankings Card
              _buildRankingsCard(
                title: 'ODI Team Rankings',
                icon: Icons.sports_cricket,
                color: Colors.blue,
                teams: [
                  {'rank': '1', 'team': 'Australia', 'rating': '116'},
                  {'rank': '2', 'team': 'India', 'rating': '115'},
                  {'rank': '3', 'team': 'South Africa', 'rating': '111'},
                  {'rank': '4', 'team': 'New Zealand', 'rating': '108'},
                  {'rank': '5', 'team': 'Pakistan', 'rating': '104'},
                ],
              ),

              const SizedBox(height: 12),

              // Test Team Rankings Card
              _buildRankingsCard(
                title: 'Test Team Rankings',
                icon: Icons.workspace_premium,
                color: Colors.red,
                teams: [
                  {'rank': '1', 'team': 'Australia', 'rating': '127'},
                  {'rank': '2', 'team': 'India', 'rating': '120'},
                  {'rank': '3', 'team': 'England', 'rating': '111'},
                  {'rank': '4', 'team': 'South Africa', 'rating': '108'},
                  {'rank': '5', 'team': 'New Zealand', 'rating': '102'},
                ],
              ),

              const SizedBox(height: 12),

              // T20I Batting Rankings Card
              _buildRankingsCard(
                title: 'T20I Batting Rankings',
                icon: Icons.sports_baseball,
                color: Colors.orange,
                teams: [
                  {'rank': '1', 'team': 'Suryakumar Yadav', 'rating': '861'},
                  {'rank': '2', 'team': 'Travis Head', 'rating': '846'},
                  {'rank': '3', 'team': 'Phil Salt', 'rating': '789'},
                  {'rank': '4', 'team': 'Babar Azam', 'rating': '777'},
                  {'rank': '5', 'team': 'Mohammad Rizwan', 'rating': '749'},
                ],
              ),

              const SizedBox(height: 12),

              // T20I Bowling Rankings Card
              _buildRankingsCard(
                title: 'T20I Bowling Rankings',
                icon: Icons.sports,
                color: Colors.teal,
                teams: [
                  {'rank': '1', 'team': 'Rashid Khan', 'rating': '729'},
                  {'rank': '2', 'team': 'Wanindu Hasaranga', 'rating': '698'},
                  {'rank': '3', 'team': 'Adil Rashid', 'rating': '680'},
                  {'rank': '4', 'team': 'Josh Hazlewood', 'rating': '652'},
                  {'rank': '5', 'team': 'Akeal Hosein', 'rating': '647'},
                ],
              ),

              const SizedBox(height: 24),

              // Pakistan Cricket News Section
              _buildSectionHeader('Pakistan Cricket News', Icons.newspaper),
              const SizedBox(height: 12),

              // News Card 1
              _buildNewsCard(
                title: 'PSL Completes Historic Decade',
                description:
                    'HBL Pakistan Super League closes 2025 by completing landmark decade! PSL evolved into far more than just a T20 tournament.',
                date: 'Jan 1, 2026',
                icon: Icons.celebration,
                iconColor: Colors.green,
              ),

              const SizedBox(height: 12),

              // News Card 2
              _buildNewsCard(
                title: 'PCB Stadium Upgrades Transform Cricket',
                description:
                    'Gaddafi Stadium Lahore redeveloped with new dressing rooms, LED floodlights, digital screens! Pakistan ready to host major ICC events!',
                date: 'Jan 1, 2026',
                icon: Icons.stadium,
                iconColor: Colors.blue,
              ),

              const SizedBox(height: 12),

              // News Card 3
              _buildNewsCard(
                title: 'Pakistan\'s Packed 2026 Schedule Released',
                description:
                    'Pakistan tours Sri Lanka (Jan 7-11) for 3 T20Is. Hosts Australia at home (Jan 30-Feb 5). T20 World Cup Feb 7-March 8. PAK vs IND on Feb 15!',
                date: 'Jan 1, 2026',
                icon: Icons.calendar_month,
                iconColor: Colors.orange,
              ),

              const SizedBox(height: 12),

              // News Card 4
              _buildNewsCard(
                title: 'Pakistan Women\'s Cricket Charts Success',
                description:
                    'Sadia Iqbal becomes first Pakistani woman at No.1 in ICC T20I bowling rankings! Women team showed maturity & depth in 2025.',
                date: 'Jan 1, 2026',
                icon: Icons.emoji_events,
                iconColor: Colors.purple,
              ),

              const SizedBox(height: 12),

              // News Card 5
              _buildNewsCard(
                title: 'Pakistan Ready for T20 World Cup 2026',
                description:
                    'Babar Azam & Mohammad Rizwan in BBL preparing for World Cup. Pakistan faces India, Netherlands, USA, Namibia in Group A.',
                date: 'Jan 1, 2026',
                icon: Icons.sports_cricket,
                iconColor: Colors.red,
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  static Widget _buildSectionHeader(String title, IconData icon) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.green.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: Colors.green, size: 20),
        ),
        const SizedBox(width: 12),
        Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  static Widget _buildRankingsCard({
    required String title,
    required IconData icon,
    required Color color,
    required List<Map<String, String>> teams,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.1),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ],
            ),
          ),

          // Rankings List
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: teams.map((team) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Row(
                    children: [
                      // Rank Badge
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: color.withValues(alpha: 0.1),
                          shape: BoxShape.circle,
                          border: Border.all(color: color, width: 2),
                        ),
                        child: Center(
                          child: Text(
                            team['rank']!,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: color,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      // Team Name
                      Expanded(
                        child: Text(
                          team['team']!,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                      // Rating
                      Text(
                        team['rating']!,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: color,
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _buildNewsCard({
    required String title,
    required String description,
    required String date,
    required IconData icon,
    required Color iconColor,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: iconColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, color: iconColor, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        date,
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.grey.shade600,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              description,
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey.shade700,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
