import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_markdown_plus/flutter_markdown_plus.dart';
import '../services/decision_service.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final result = Provider.of<DecisionService>(context).currentResult;

    final markdownStyle = MarkdownStyleSheet(
      p: const TextStyle(color: Colors.black87, fontSize: 16, height: 1.5),
      h1: const TextStyle(color: Colors.pink, fontWeight: FontWeight.bold),
      h2: const TextStyle(color: Colors.pinkAccent, fontWeight: FontWeight.bold),
      listBullet: const TextStyle(color: Colors.pinkAccent),
      tableBorder: TableBorder.all(color: Colors.pink.shade100, width: 1),
      tableHead: const TextStyle(fontWeight: FontWeight.bold, color: Colors.pink),
      tableBody: const TextStyle(color: Colors.black87),
      blockSpacing: 12,
    );

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: const Color(0xFFFFF0F5),
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.pink),
            onPressed: () => Navigator.pop(context),
          ),
          title: const Text(
            'Analyze Result',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.pink,
            ),
          ),
          bottom: TabBar(
            indicatorColor: Colors.pinkAccent,
            indicatorSize: TabBarIndicatorSize.label,
            labelColor: Colors.pinkAccent,
            unselectedLabelColor: Colors.pink.withOpacity(0.4),
            labelStyle: const TextStyle(fontWeight: FontWeight.bold),
            tabs: const [
              Tab(text: 'Pros/Cons'),
              Tab(text: 'Compare'),
              Tab(text: 'SWOT'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildMarkdownContainer(result!.prosAndCons, markdownStyle),
            _buildMarkdownContainer(result.comparisonTable, markdownStyle),
            _buildMarkdownContainer(result.swotAnalysis, markdownStyle),
          ],
        ),
      ),
    );
  }

  Widget _buildMarkdownContainer(String data, MarkdownStyleSheet style) {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 10, 20, 30),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.pink.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: Markdown(
          data: data,
          styleSheet: style,
          padding: const EdgeInsets.all(24),
        ),
      ),
    );
  }
}