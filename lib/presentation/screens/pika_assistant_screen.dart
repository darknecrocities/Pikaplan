import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../../theme/pika_colors.dart';
import '../../providers/trip_provider.dart';
import '../../ai/local_llm_service.dart';
import '../../ai/rag_service.dart';
import '../../data/city_repository.dart';
import '../widgets/glass_card.dart';

class PikaAssistantScreen extends ConsumerStatefulWidget {
  const PikaAssistantScreen({super.key});

  @override
  ConsumerState<PikaAssistantScreen> createState() => _PikaAssistantScreenState();
}

class _PikaAssistantScreenState extends ConsumerState<PikaAssistantScreen> {
  final _llmService = LocalLLMService();
  final _inputController = TextEditingController();
  final List<Map<String, String>> _messages = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _initAI();
  }

  void _initAI() async {
    await _llmService.initialize();
    _startConversation();
  }

  void _startConversation() async {
    final trip = ref.read(tripProvider);
    if (trip.city == null) {
      _addMessage('assistant', 'Hello! Tell me about your trip to get some financial advice.');
      return;
    }

    _addMessage('assistant', 'Scanning your trip to ${trip.city!.city}... 🐾');
    
    setState(() => _isLoading = true);
    final response = await _llmService.generateReasoning(
      country: trip.city!.country,
      budget: trip.budget,
      days: trip.days,
      style: trip.style,
      survivalScore: trip.survivalScore,
    );
    setState(() => _isLoading = false);
    
    _addMessage('assistant', response);
  }

  void _addMessage(String sender, String text) {
    setState(() {
      _messages.add({'sender': sender, 'text': text});
    });
  }

  void _handleSubmitted(String text) async {
    if (text.trim().isEmpty) return;
    final userMsg = text.trim();
    _addMessage('user', userMsg);
    _inputController.clear();

    final trip = ref.read(tripProvider);
    final ragService = RAGService();
    final cityRepo = CityRepository();
    
    // Strategic Auto-Detection: Try to find city in message
    if (userMsg.length > 3) {
      final detectedCities = await cityRepo.searchCities(userMsg);
      if (detectedCities.isNotEmpty && trip.city == null) {
        ref.read(tripProvider.notifier).updateCity(detectedCities.first);
        _addMessage('assistant', 'Tactical Insight: Target geography identified as ${detectedCities.first.city}. Data scan active. 🐾');
      }
    }

    setState(() => _isLoading = true);
    
    // 1. RAG Step: Retrieve context from local CSV/SQLite
    final contextData = await ragService.retrieveContext(userMsg, trip.city);

    // 2. Generation Step: Reason with Llama 3.2
    final response = await _llmService.generateReasoning(
      country: trip.city?.country ?? 'Unknown',
      budget: trip.budget,
      days: trip.days,
      style: trip.style,
      survivalScore: trip.survivalScore,
      context: contextData,
    );
    setState(() => _isLoading = false);
    _addMessage('assistant', response);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: PikaColors.lightOrange,
      appBar: AppBar(
        title: Row(
          children: [
            CircleAvatar(
              backgroundColor: PikaColors.lightOrange,
              child: ClipOval(
                child: Image.asset(
                  'assets/images/logo/pika_app_logo_noBG.png',
                  width: 30,
                  height: 30,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            const SizedBox(width: 10),
            const Text('Pika AI Advisor'),
          ],
        ),
        backgroundColor: Colors.transparent,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                bool isUser = msg['sender'] == 'user';
                return Align(
                  alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
                    child: GlassCard(
                      padding: const EdgeInsets.all(12),
                      opacity: isUser ? 0.2 : 0.05,
                      borderRadius: BorderRadius.only(
                        topLeft: const Radius.circular(20),
                        topRight: const Radius.circular(20),
                        bottomLeft: Radius.circular(isUser ? 20 : 0),
                        bottomRight: Radius.circular(isUser ? 0 : 20),
                      ),
                      child: Text(msg['text']!, style: const TextStyle(fontSize: 15, color: PikaColors.textMain)),
                    ),
                  ),
                ).animate().fadeIn(duration: 300.ms).slideX(begin: isUser ? 0.2 : -0.2, end: 0);
              },
            ),
          ),
          if (_isLoading)
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: CircularProgressIndicator(strokeWidth: 2, valueColor: AlwaysStoppedAnimation(PikaColors.primary)),
            ),
          _buildInputArea(),
        ],
      ),
    );
  }

  Widget _buildInputArea() {
    return Container(
      padding: const EdgeInsets.all(15),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _inputController,
              onSubmitted: _handleSubmitted,
              style: const TextStyle(color: PikaColors.textMain),
              decoration: InputDecoration(
                hintText: 'Ask Pika about your budget...',
                hintStyle: TextStyle(color: PikaColors.textDim),
                filled: true,
                fillColor: PikaColors.primary.withOpacity(0.05),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(25), borderSide: BorderSide.none),
              ),
            ),
          ),
          const SizedBox(width: 10),
          FloatingActionButton(
            mini: true,
            backgroundColor: PikaColors.primary,
            onPressed: () => _handleSubmitted(_inputController.text),
            child: const Icon(Icons.send, color: Colors.white),
          ),
        ],
      ),
    );
  }
}
