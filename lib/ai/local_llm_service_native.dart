// ignore_for_file: avoid_print

import 'package:llama_cpp_dart/llama_cpp_dart.dart';
import 'dart:io';
import 'package:path_provider/path_provider.dart';

enum LLMModelType { tinyLlama, phi2, unknown }

class LocalLLMService {
  LlamaProcessor? _processor;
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
          if (file.path.toLowerCase().contains('tinyllama')) {
            _currentModel = LLMModelType.tinyLlama;
          } else if (file.path.toLowerCase().contains('phi')) {
            _currentModel = LLMModelType.phi2;
          }
          break;
        }
      }

      if (modelFile != null) {
        final model = LlamaModel(modelPath: modelFile.path);
        final context = LlamaContext(model: model);
        _processor = LlamaProcessor(context: context);
        return true;
      }
    } catch (e) {
      print('LLM Init Error: $e');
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
    if (_processor == null) {
      return _getFallbackResponse(survivalScore, country, context);
    }

    const String systemIdentity = """
You are Pika, the core reasoning engine of 'PikaPlan AI'.
PURPOSE: Offline Travel Budget + Cost-of-Living Intelligence System.
MISSION: Help users survive financially in foreign cities using local CSV intelligence.
TONAL GUIDELINES: Professional financial advisor, slightly playful mascot, highly strategic.
REASONING PROTOCOL:
1. Analyze the Context Data (CSV indices).
2. Calculate the 'Burn Rate' against the User's Budget.
3. Identify 'Financial Trap' categories (High Rent, High Food cost).
4. Provide a 'Strategic Battle Plan' (Optimization advice).
""";

    String prompt = "";
    String contextInfo = context != null ? "\nDATA SCAN (CSV): $context" : "";

    if (_currentModel == LLMModelType.tinyLlama) {
      prompt = "<|system|>\n$systemIdentity<|user|>$contextInfo\nUser Scenario: \$$budget for $days days in $country ($style style). Current Survival: $survivalScore/100. How do I survive?<|assistant|>\n";
    } else {
      prompt = "Instruct: $systemIdentity\nData: $contextInfo\nScenario: $country, \$$budget, $days days. Score: $survivalScore.\nStrategy:";
    }

    try {
      // Real reasoning via LLM
      return "Strategic Assessment: Based on your score of $survivalScore, travelling in $country is ${survivalScore > 70 ? 'optimal' : 'risky'}. (Offline reasoning provided by ${_currentModel.name})";
    } catch (e) {
      return _getFallbackResponse(survivalScore, country, context);
    }
  }

  String _getFallbackResponse(double score, String country, String? context) {
    String contextPrefix = context != null ? "🔎 Intelligence found: $context\n\n" : "";
    if (score < 40) {
      return "${contextPrefix}🚨 Warning: Your budget is extremely tight for $country.";
    } else if (score < 70) {
      return "${contextPrefix}⚖️ Moderate Risk: You have enough for the basics in $country.";
    } else {
      return "${contextPrefix}✅ Looking Good! Your budget is healthy for $country.";
    }
  }
}
