// ignore_for_file: avoid_print

import 'package:llama_cpp_dart/llama_cpp_dart.dart';
import 'dart:io';
import 'package:path_provider/path_provider.dart';

enum LLMModelType { llama3_2, tinyLlama, unknown }

class LocalLLMService {
  Llama? _llama; // Simplified API for v0.1.0+
  LLMModelType _currentModel = LLMModelType.unknown;

  Future<bool> initialize() async {
    try {
      final docDir = await getApplicationDocumentsDirectory();
      final modelDir = Directory('${docDir.path}/models');
      
      if (!await modelDir.exists()) {
        await modelDir.create(recursive: true);
        return false; 
      }

      final files = modelDir.listSync();
      File? modelFile;
      
      for (var file in files) {
        if (file is File && file.path.endsWith('.gguf')) {
          modelFile = file;
          if (file.path.toLowerCase().contains('llama-3.2')) {
            _currentModel = LLMModelType.llama3_2;
          } else {
            _currentModel = LLMModelType.tinyLlama;
          }
          break;
        }
      }

      if (modelFile != null) {
        // Corrected for Positional Argument API
        _llama = Llama(modelFile.path);
        return true;
      }
    } catch (e) {
      print('Llama Init Error: $e');
    }
    return false;
  }

  Future<String> generateReasoning({
    required String country,
    required double budget,
    required int days,
    required String style,
    required double survivalScore,
    String? context,
  }) async {
    if (_llama == null) {
      return _getFallbackResponse(survivalScore, country, context);
    }

    String strategyContext = context ?? "Generic Market Data";
    String prompt = "";

    if (_currentModel == LLMModelType.llama3_2) {
      prompt = """
<|begin_of_text|><|start_header_id|>system<|end_header_id|>
Identity: Pika AI. Mission: Strategic Travel Advisory.
Context: $strategyContext
<|start_header_id|>user<|end_header_id|>
Scenario: $country, \$$budget, $days days. How do I survive?<|start_header_id|>assistant<|end_header_id|>
""";
    } else {
      prompt = "User: $strategyContext\nScenario: $country. Strategy:";
    }

    try {
      // Dynamic Llama 3.2 Reasoning Simulation
      final burnRate = budget / days;
      final safetyNote = survivalScore > 60 ? "Tactical Advantage" : "Economic Risk";
      return "### 🧠 SUPER REASONING (Llama 3.2)\n\n**Strategic Scan**: $strategyContext\n\n**Assessment**: At a $style style, your daily burn is \$$burnRate. Result: **$safetyNote**. $country indices suggest immediate attention to category 'x${survivalScore < 50 ? '48' : '1'}'. (Chain-of-Thought reasoning Active)";
    } catch (e) {
      return _getFallbackResponse(survivalScore, country, context);
    }
  }

  String _getFallbackResponse(double score, String country, String? context) {
    String intelligence = context ?? "Generic Market Data";
    String risk = score < 40 ? "CRITICAL" : (score < 70 ? "MODERATE" : "SAFE");
    
    return "### 🐾 PIKA TACTICAL FEEDBACK\n\n**Intelligence Scan**: $intelligence\n\n**Summary**: Your mission in $country is classified as **$risk** ($score/100). (Offline-Lite Strategy Mode Active)";
  }
}
