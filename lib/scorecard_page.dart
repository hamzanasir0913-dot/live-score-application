import 'package:flutter/material.dart';
import 'cricbuzz_api.dart';

class ScorecardPage extends StatefulWidget {
  final int matchId;
  final String team1Name;
  final String team2Name;
  final String matchFormat;
  final String? team1Score;
  final String? team2Score;
  final String? matchStatus;

  const ScorecardPage({
    super.key,
    required this.matchId,
    required this.team1Name,
    required this.team2Name,
    required this.matchFormat,
    this.team1Score,
    this.team2Score,
    this.matchStatus,
  });

  @override
  State<ScorecardPage> createState() => _ScorecardPageState();
}

class _ScorecardPageState extends State<ScorecardPage> {
  bool _isLoading = true;
  Map<String, dynamic>? _scorecard;
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    _loadScorecard();
  }

  Future<void> _loadScorecard() async {
    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });

    try {
      print('Fetching scorecard for matchId: ${widget.matchId}');
      final scorecard = await CricbuzzAPI.getScorecard(widget.matchId);
      print('Scorecard response: $scorecard');

      setState(() {
        _scorecard = scorecard;
        _isLoading = false;
      });
    } catch (e) {
      print('Error loading scorecard: $e');
      setState(() {
        _errorMessage = 'Failed to load scorecard: ${e.toString()}';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'SCORECARD',
          style: TextStyle(
            fontWeight: FontWeight.w900,
            letterSpacing: 2.0,
          ),
        ),
        centerTitle: true,
        backgroundColor: Theme.of(context).primaryColor,
        elevation: 0,
      ),
      backgroundColor: Colors.grey.shade50,
      body: _isLoading
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(color: Colors.green),
                  SizedBox(height: 16),
                  Text('Loading scorecard...'),
                ],
              ),
            )
          : _errorMessage.isNotEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.error_outline,
                          size: 60, color: Colors.red),
                      const SizedBox(height: 16),
                      Text(_errorMessage),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: _loadScorecard,
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                )
              : _scorecard == null
                  ? const Center(child: Text('No scorecard available'))
                  : RefreshIndicator(
                      onRefresh: _loadScorecard,
                      child: SingleChildScrollView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        child: Column(
                          children: [
                            _buildMatchHeader(),
                            _buildScorecardsContent(),
                          ],
                        ),
                      ),
                    ),
    );
  }

  Widget _buildMatchHeader() {
    Color formatColor = Colors.green;
    if (widget.matchFormat.toLowerCase().contains('t20')) {
      formatColor = Colors.purple;
    } else if (widget.matchFormat.toLowerCase().contains('odi')) {
      formatColor = Colors.blue;
    } else if (widget.matchFormat.toLowerCase().contains('test')) {
      formatColor = Colors.red;
    }

    return Container(
      color: formatColor.withValues(alpha: 0.1),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Text(
            widget.matchFormat.toUpperCase(),
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: formatColor,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '${widget.team1Name} vs ${widget.team2Name}',
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildScorecardsContent() {
    if (_scorecard == null) {
      // Show basic match info from matches page
      if (widget.team1Score != null && widget.team2Score != null) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withValues(alpha: 0.1),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    const Text(
                      'Match Summary',
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Expanded(
                          child: Column(
                            children: [
                              Text(
                                widget.team1Name,
                                style: const TextStyle(
                                    fontSize: 14, fontWeight: FontWeight.w600),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                widget.team1Score!,
                                style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.blue),
                              ),
                            ],
                          ),
                        ),
                        const Text(
                          'vs',
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: Colors.grey),
                        ),
                        Expanded(
                          child: Column(
                            children: [
                              Text(
                                widget.team2Name,
                                style: const TextStyle(
                                    fontSize: 14, fontWeight: FontWeight.w600),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                widget.team2Score!,
                                style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.blue),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    if (widget.matchStatus != null) ...[
                      const SizedBox(height: 20),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.green.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          widget.matchStatus!,
                          style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: Colors.green),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 30),
              Icon(Icons.info_outline, size: 50, color: Colors.orange.shade300),
              const SizedBox(height: 16),
              const Text(
                'Detailed scorecard not available',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                'Ball-by-ball details are not available for this match.\n'
                'This could be because:\n'
                '• Match data is limited\n'
                '• Detailed stats not yet published\n'
                '• API restrictions',
                style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: _loadScorecard,
                icon: const Icon(Icons.refresh),
                label: const Text('Try Again'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
        );
      }

      // No data at all
      return Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.info_outline, size: 60, color: Colors.orange.shade400),
              const SizedBox(height: 16),
              const Text(
                'No scorecard available',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                'This could be because:\n'
                '• Match hasn\'t started yet\n'
                '• Match is upcoming\n'
                '• Scorecard data not available from API',
                style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: _loadScorecard,
                icon: const Icon(Icons.refresh),
                label: const Text('Try Again'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (_scorecard!['scoreCard'] == null || _scorecard!['scoreCard'].isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.pending_outlined,
                  size: 60, color: Colors.blue.shade400),
              const SizedBox(height: 16),
              const Text(
                'Match scorecard not ready',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                'The match may be scheduled or not started yet.\n'
                'Please check back when the match is live or completed.',
                style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }

    List<dynamic> innings = _scorecard!['scoreCard'] ?? [];

    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        children: innings.map<Widget>((inning) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: _buildInningCard(inning),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildInningCard(dynamic inning) {
    final batTeamDetails = inning['batTeamDetails'];

    if (batTeamDetails == null) return const SizedBox();

    final String teamName = batTeamDetails['batTeamName'] ?? 'Team';
    final int runs = batTeamDetails['runs'] ?? 0;
    final int wickets = batTeamDetails['wickets'] ?? 0;
    final double overs = (batTeamDetails['overs'] ?? 0.0).toDouble();

    final List<dynamic> batsmen =
        inning['batTeamDetails']?['batsmenData'] ?? [];
    final List<dynamic> bowlers =
        inning['bowlTeamDetails']?['bowlersData'] ?? [];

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
          // Inning Header
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.blue.withValues(alpha: 0.1),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  teamName,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
                Text(
                  '$runs/$wickets ($overs)',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
              ],
            ),
          ),

          // Batting Table
          if (batsmen.isNotEmpty) ...[
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'BATTING',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: Colors.black54,
                  letterSpacing: 1.5,
                ),
              ),
            ),
            _buildBattingTable(batsmen),
          ],

          // Bowling Table
          if (bowlers.isNotEmpty) ...[
            const Padding(
              padding: EdgeInsets.fromLTRB(16, 20, 16, 16),
              child: Text(
                'BOWLING',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: Colors.black54,
                  letterSpacing: 1.5,
                ),
              ),
            ),
            _buildBowlingTable(bowlers),
            const SizedBox(height: 12),
          ],
        ],
      ),
    );
  }

  Widget _buildBattingTable(List<dynamic> batsmen) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        columnSpacing: 20,
        headingRowHeight: 40,
        dataRowHeight: 50,
        headingRowColor: WidgetStateProperty.all(Colors.grey.shade100),
        columns: const [
          DataColumn(
            label: Text('Batsman',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
          ),
          DataColumn(
            label: Text('R',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
          ),
          DataColumn(
            label: Text('B',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
          ),
          DataColumn(
            label: Text('4s',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
          ),
          DataColumn(
            label: Text('6s',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
          ),
          DataColumn(
            label: Text('SR',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
          ),
        ],
        rows: batsmen.map<DataRow>((bat) {
          if (bat is! Map) return const DataRow(cells: []);

          final String name = bat['batName'] ?? 'Unknown';
          final int runs = bat['runs'] ?? 0;
          final int balls = bat['balls'] ?? 0;
          final int fours = bat['fours'] ?? 0;
          final int sixes = bat['sixes'] ?? 0;
          final double sr = bat['strikeRate']?.toDouble() ?? 0.0;
          final String outDesc = bat['outDesc'] ?? '';

          return DataRow(
            cells: [
              DataCell(
                SizedBox(
                  width: 140,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        name,
                        style: const TextStyle(
                            fontSize: 13, fontWeight: FontWeight.w600),
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (outDesc.isNotEmpty)
                        Text(
                          outDesc,
                          style: TextStyle(
                              fontSize: 10, color: Colors.grey.shade600),
                          overflow: TextOverflow.ellipsis,
                        ),
                    ],
                  ),
                ),
              ),
              DataCell(Text(runs.toString(),
                  style: const TextStyle(fontWeight: FontWeight.bold))),
              DataCell(Text(balls.toString())),
              DataCell(Text(fours.toString())),
              DataCell(Text(sixes.toString())),
              DataCell(Text(sr.toStringAsFixed(1))),
            ],
          );
        }).toList(),
      ),
    );
  }

  Widget _buildBowlingTable(List<dynamic> bowlers) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: DataTable(
        columnSpacing: 20,
        headingRowHeight: 40,
        dataRowHeight: 50,
        headingRowColor: WidgetStateProperty.all(Colors.grey.shade100),
        columns: const [
          DataColumn(
            label: Text('Bowler',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
          ),
          DataColumn(
            label: Text('O',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
          ),
          DataColumn(
            label: Text('M',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
          ),
          DataColumn(
            label: Text('R',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
          ),
          DataColumn(
            label: Text('W',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
          ),
          DataColumn(
            label: Text('Econ',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
          ),
        ],
        rows: bowlers.map<DataRow>((bowl) {
          if (bowl is! Map) return const DataRow(cells: []);

          final String name = bowl['bowlName'] ?? 'Unknown';
          final double overs = bowl['overs']?.toDouble() ?? 0.0;
          final int maidens = bowl['maidens'] ?? 0;
          final int runs = bowl['runs'] ?? 0;
          final int wickets = bowl['wickets'] ?? 0;
          final double economy = bowl['economy']?.toDouble() ?? 0.0;

          return DataRow(
            cells: [
              DataCell(
                SizedBox(
                  width: 140,
                  child: Text(
                    name,
                    style: const TextStyle(
                        fontSize: 13, fontWeight: FontWeight.w600),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
              DataCell(Text(overs.toString())),
              DataCell(Text(maidens.toString())),
              DataCell(Text(runs.toString())),
              DataCell(Text(wickets.toString(),
                  style: const TextStyle(fontWeight: FontWeight.bold))),
              DataCell(Text(economy.toStringAsFixed(2))),
            ],
          );
        }).toList(),
      ),
    );
  }
}
