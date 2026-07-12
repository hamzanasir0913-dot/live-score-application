import 'package:flutter/material.dart';
import 'dart:async';
import 'cricbuzz_api.dart';
import 'scorecard_page.dart';

class MatchesPage extends StatefulWidget {
  const MatchesPage({super.key});

  @override
  State<MatchesPage> createState() => _MatchesPageState();
}

class _MatchesPageState extends State<MatchesPage> {
  List<dynamic> _matches = [];
  bool _isLoading = false;
  bool _useStaticData = true;
  DateTime? _lastUpdated;
  Timer? _refreshTimer;

  @override
  void initState() {
    super.initState();
    _loadMatches();
    _startAutoRefresh();
  }

  @override
  void dispose() {
    _refreshTimer?.cancel();
    super.dispose();
  }

  void _startAutoRefresh() {
    // Auto refresh every 30 seconds
    _refreshTimer = Timer.periodic(const Duration(seconds: 30), (timer) {
      if (mounted && !_isLoading) {
        _loadMatches(silent: true);
      }
    });
  }

  Future<void> _loadMatches({bool silent = false}) async {
    if (!silent) {
      setState(() {
        _isLoading = true;
      });
    }

    try {
      final matches = await CricbuzzAPI.getAllMatches();
      if (matches.isNotEmpty) {
        setState(() {
          _matches = matches;
          _useStaticData = false;
          _isLoading = false;
          _lastUpdated = DateTime.now();
        });
      } else {
        setState(() {
          _useStaticData = true;
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _useStaticData = true;
        _isLoading = false;
      });
    }
  }

  String _getTimeAgo(DateTime dateTime) {
    final difference = DateTime.now().difference(dateTime);
    if (difference.inSeconds < 10) {
      return 'Just now';
    } else if (difference.inSeconds < 60) {
      return '${difference.inSeconds}s ago';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes} min ago';
    } else {
      return '${difference.inHours} hr ago';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.white.withValues(alpha: 0.2),
                Colors.white.withValues(alpha: 0.1)
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white.withValues(alpha: 0.3), width: 2),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Icon(Icons.sports_cricket, color: Colors.white, size: 24),
              SizedBox(width: 10),
              Text(
                'MATCHES',
                style: TextStyle(
                  fontWeight: FontWeight.w900,
                  fontSize: 20,
                  color: Colors.white,
                  letterSpacing: 2.0,
                ),
              ),
            ],
          ),
        ),
        centerTitle: true,
        backgroundColor: Theme.of(context).primaryColor,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh, color: Colors.white),
            onPressed: () => _loadMatches(),
            tooltip: 'Refresh',
          ),
        ],
      ),
      backgroundColor: Colors.grey.shade50,
      body: Column(
        children: [
          // Status Bar with Auto-refresh indicator
          if (_lastUpdated != null || _useStaticData)
            Container(
              color:
                  _useStaticData ? Colors.orange.shade50 : Colors.green.shade50,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Row(
                children: [
                  Icon(
                    _useStaticData
                        ? Icons.info_outline
                        : Icons.check_circle_outline,
                    size: 16,
                    color: _useStaticData
                        ? Colors.orange.shade700
                        : Colors.green.shade700,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      _useStaticData
                          ? 'Showing sample matches (API unavailable)'
                          : 'Live from Cricbuzz • Updated ${_getTimeAgo(_lastUpdated!)} • Auto-refresh ON',
                      style: TextStyle(
                        fontSize: 11,
                        color: _useStaticData
                            ? Colors.orange.shade700
                            : Colors.green.shade700,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  if (!_useStaticData && !_isLoading)
                    Icon(
                      Icons.autorenew,
                      size: 14,
                      color: Colors.green.shade700,
                    ),
                ],
              ),
            ),

          Expanded(
            child: _isLoading
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircularProgressIndicator(color: Colors.green),
                        SizedBox(height: 16),
                        Text('Loading matches from Cricbuzz...'),
                      ],
                    ),
                  )
                : RefreshIndicator(
                    onRefresh: () => _loadMatches(),
                    child: SingleChildScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 8),
                            if (_useStaticData)
                              ..._buildStaticMatches()
                            else
                              ..._matches.map((match) => Padding(
                                    padding: const EdgeInsets.only(bottom: 12),
                                    child: _buildCricbuzzMatchCard(match),
                                  )),
                            const SizedBox(height: 30),
                          ],
                        ),
                      ),
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildStaticMatches() {
    return [
      _buildStaticMatchCard(
        league: 'BBL',
        leagueColor: Colors.blue,
        team1: 'Perth Scorchers',
        team2: 'Adelaide Strikers',
        team1Short: 'PER',
        team2Short: 'ADS',
        team1Score: '168/7',
        team2Score: '162/8',
        team1Overs: '(20)',
        team2Overs: '(20)',
        status: 'Perth won by 6 runs',
        statusColor: Colors.green,
        venue: 'Perth Stadium',
      ),
      const SizedBox(height: 12),
      _buildStaticMatchCard(
        league: 'BPL',
        leagueColor: Colors.orange,
        team1: 'Khulna Tigers',
        team2: 'Fortune Barishal',
        team1Short: 'KHU',
        team2Short: 'FBA',
        team1Score: '145/9',
        team2Score: '148/4',
        team1Overs: '(20)',
        team2Overs: '(18.3)',
        status: 'Barishal won by 6 wkts',
        statusColor: Colors.green,
        venue: 'Shere Bangla Stadium',
      ),
    ];
  }

  Widget _buildStaticMatchCard({
    required String league,
    required Color leagueColor,
    required String team1,
    required String team2,
    required String team1Short,
    required String team2Short,
    required String team1Score,
    required String team2Score,
    required String team1Overs,
    required String team2Overs,
    required String status,
    required Color statusColor,
    required String venue,
  }) {
    final bool hasScore = team1Score.isNotEmpty;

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
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: leagueColor.withValues(alpha: 0.1),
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
                    color: leagueColor,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Text(league,
                    style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: leagueColor)),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                          color: Colors.grey.shade100, shape: BoxShape.circle),
                      child: Center(
                        child: Text(team1Short,
                            style: const TextStyle(
                                fontSize: 11, fontWeight: FontWeight.bold)),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                        child: Text(team1,
                            style: const TextStyle(
                                fontSize: 15, fontWeight: FontWeight.w600))),
                    if (hasScore)
                      Text('$team1Score $team1Overs',
                          style: const TextStyle(
                              fontSize: 14, fontWeight: FontWeight.bold)),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                          color: Colors.grey.shade100, shape: BoxShape.circle),
                      child: Center(
                        child: Text(team2Short,
                            style: const TextStyle(
                                fontSize: 11, fontWeight: FontWeight.bold)),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                        child: Text(team2,
                            style: const TextStyle(
                                fontSize: 15, fontWeight: FontWeight.w600))),
                    if (hasScore)
                      Text('$team2Score $team2Overs',
                          style: const TextStyle(
                              fontSize: 14, fontWeight: FontWeight.bold)),
                  ],
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(status,
                          style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: statusColor)),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          Icon(Icons.location_on,
                              size: 12, color: Colors.grey.shade600),
                          const SizedBox(width: 4),
                          Expanded(
                              child: Text(venue,
                                  style: TextStyle(
                                      fontSize: 11,
                                      color: Colors.grey.shade600))),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCricbuzzMatchCard(dynamic match) {
    final matchInfo = match['matchInfo'];
    if (matchInfo == null) return const SizedBox();

    final int matchId = matchInfo['matchId'] ?? 0;
    final String matchFormat = matchInfo['matchFormat'] ?? 'Unknown';
    final String state = matchInfo['state'] ?? 'Unknown';
    final String status = matchInfo['status'] ?? '';

    final team1 = matchInfo['team1'];
    final team2 = matchInfo['team2'];

    if (team1 == null || team2 == null) return const SizedBox();

    final String team1Name = team1['teamName'] ?? 'Team 1';
    final String team2Name = team2['teamName'] ?? 'Team 2';
    final String team1Short = team1['teamSName'] ?? 'T1';
    final String team2Short = team2['teamSName'] ?? 'T2';

    final String venue = matchInfo['venueInfo']?['ground'] ?? 'Unknown Venue';

    // Get scores
    final matchScore = match['matchScore'];
    String team1Score = '';
    String team2Score = '';

    if (matchScore != null && matchScore['team1Score'] != null) {
      final t1Score = matchScore['team1Score'];
      if (t1Score['inngs1'] != null) {
        final runs = t1Score['inngs1']['runs'] ?? 0;
        final wickets = t1Score['inngs1']['wickets'] ?? 0;
        final overs = t1Score['inngs1']['overs'] ?? 0;
        team1Score = '$runs/$wickets ($overs)';
      }
    }

    if (matchScore != null && matchScore['team2Score'] != null) {
      final t2Score = matchScore['team2Score'];
      if (t2Score['inngs1'] != null) {
        final runs = t2Score['inngs1']['runs'] ?? 0;
        final wickets = t2Score['inngs1']['wickets'] ?? 0;
        final overs = t2Score['inngs1']['overs'] ?? 0;
        team2Score = '$runs/$wickets ($overs)';
      }
    }

    // Determine colors
    Color leagueColor = Colors.green;
    if (matchFormat.toLowerCase().contains('t20')) {
      leagueColor = Colors.purple;
    } else if (matchFormat.toLowerCase().contains('odi')) {
      leagueColor = Colors.blue;
    } else if (matchFormat.toLowerCase().contains('test')) {
      leagueColor = Colors.red;
    }

    Color statusColor = Colors.grey;
    bool isLive = false;
    if (state.toLowerCase() == 'complete') {
      statusColor = Colors.green;
    } else if (state.toLowerCase() == 'live' ||
        state.toLowerCase() == 'in progress') {
      statusColor = Colors.red;
      isLive = true;
    }

    return GestureDetector(
      onTap: () {
        // Only allow scorecard for live or completed matches
        if (state.toLowerCase() == 'complete' ||
            state.toLowerCase() == 'live' ||
            state.toLowerCase() == 'in progress') {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ScorecardPage(
                matchId: matchId,
                team1Name: team1Name,
                team2Name: team2Name,
                matchFormat: matchFormat,
                team1Score: team1Score,
                team2Score: team2Score,
                matchStatus: status,
              ),
            ),
          );
        } else {
          // Show message for upcoming matches
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Row(
                children: const [
                  Icon(Icons.info_outline, color: Colors.white),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                        'Scorecard only available for live or completed matches'),
                  ),
                ],
              ),
              backgroundColor: Colors.orange,
              duration: const Duration(seconds: 3),
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: (state.toLowerCase() == 'complete' ||
                    state.toLowerCase() == 'live' ||
                    state.toLowerCase() == 'in progress')
                ? Colors.green.shade200
                : Colors.grey.shade200,
            width: (state.toLowerCase() == 'complete' ||
                    state.toLowerCase() == 'live' ||
                    state.toLowerCase() == 'in progress')
                ? 2
                : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withValues(alpha: 0.08),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: leagueColor.withValues(alpha: 0.1),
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
                        color: leagueColor, shape: BoxShape.circle),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    matchFormat.toUpperCase(),
                    style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: leagueColor),
                  ),
                  const Spacer(),
                  if (isLive)
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Row(
                        children: const [
                          Icon(Icons.circle, size: 6, color: Colors.white),
                          SizedBox(width: 4),
                          Text(
                            'LIVE',
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                            color: Colors.grey.shade100,
                            shape: BoxShape.circle),
                        child: Center(
                          child: Text(team1Short,
                              style: const TextStyle(
                                  fontSize: 11, fontWeight: FontWeight.bold)),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                          child: Text(team1Name,
                              style: const TextStyle(
                                  fontSize: 15, fontWeight: FontWeight.w600))),
                      if (team1Score.isNotEmpty)
                        Text(team1Score,
                            style: const TextStyle(
                                fontSize: 14, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                            color: Colors.grey.shade100,
                            shape: BoxShape.circle),
                        child: Center(
                          child: Text(team2Short,
                              style: const TextStyle(
                                  fontSize: 11, fontWeight: FontWeight.bold)),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                          child: Text(team2Name,
                              style: const TextStyle(
                                  fontSize: 15, fontWeight: FontWeight.w600))),
                      if (team2Score.isNotEmpty)
                        Text(team2Score,
                            style: const TextStyle(
                                fontSize: 14, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: statusColor.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          status.isNotEmpty ? status : state,
                          style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: statusColor == Colors.grey
                                  ? Colors.black87
                                  : statusColor),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(Icons.location_on,
                                size: 12, color: Colors.grey.shade600),
                            const SizedBox(width: 4),
                            Expanded(
                                child: Text(venue,
                                    style: TextStyle(
                                        fontSize: 11,
                                        color: Colors.grey.shade600))),
                          ],
                        ),
                        if (state.toLowerCase() == 'complete' ||
                            state.toLowerCase() == 'live' ||
                            state.toLowerCase() == 'in progress') ...[
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Icon(Icons.arrow_forward_ios,
                                  size: 10, color: Colors.green.shade700),
                              const SizedBox(width: 4),
                              Text(
                                'Tap to view scorecard',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Colors.green.shade700,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
