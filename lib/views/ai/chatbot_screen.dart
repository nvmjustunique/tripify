import 'package:flutter/material.dart';

class ChatbotScreen extends StatefulWidget {
  const ChatbotScreen({super.key});

  @override
  State<ChatbotScreen> createState() => _ChatbotScreenState();
}

class _ChatbotScreenState extends State<ChatbotScreen> {
  String _selectedLanguage = 'English';
  final ScrollController _scrollController = ScrollController();

  final List<Map<String, String>> _messages = [
    {
      'role': 'bot',
      'text':
          'Hey! 👋 I\'m your Mumbai Explorer assistant.\nAsk me anything about the city!',
      'hi':
          'नमस्ते! 👋 मैं आपका मुंबई एक्सप्लोरर सहायक हूँ।\nशहर के बारे में कुछ भी पूछें!',
      'mr':
          'नमस्कार! 👋 मी तुमचा मुंबई एक्सप्लोरर सहायक आहे.\nशहराबद्दल काहीही विचारा!',
    },
  ];

  final Map<String, List<Map<String, String>>> _suggestions = {
    'English': [
      {
        'q': 'Best places under ₹500? 🎯',
        'a':
            '✅ Budget-friendly Mumbai:\n• Gateway of India — free entry\n• Marine Drive walk — free\n• CSMVS Museum — ₹20 entry for students\n• Sanjay Gandhi National Park — ₹64 entry\n• Haji Ali Dargah — free',
      },
      {
        'q': 'Romantic spots in Mumbai? 💑',
        'a':
            '💕 Romantic spots:\n• Marine Drive at sunset\n• Bandra Bandstand\n• Worli Sea Face\n• Hanging Gardens, Malabar Hill\n• Dinner at Colaba Causeway',
      },
      {
        'q': 'Best cafes in Bandra? ☕',
        'a':
            '☕ Bandra Cafe picks:\n• Subko Coffee — for the best brew\n• Birdsong Cafe — organic & cozy\n• Candies — iconic & quirky\n• Earth Cafe — vegan goodness\n• Poetry by Love and Cheesecake',
      },
      {
        'q': 'Places to visit at night? 🌙',
        'a':
            '🌙 Mumbai at night:\n• Marine Drive (Queen’s Necklace)\n• Carter Road promenade\n• Bademiya, Colaba (late night kebabs)\n• Worli Sea Face\n• Gateway of India (beautifully lit)',
      },
      {
        'q': 'Best street food? 🍽️',
        'a':
            '🔥 Top picks:\n• Aaram Vada Pav near CSMT\n• Badshah Cold Drinks at Crawford Market\n• Bademiya in Colaba\n• Khao Galli, Dadar\n• Mohammed Ali Road',
      },
    ],
    'Hindi': [
      {
        'q': 'मुंबई में सस्ते घूमने की जगह? 🎯',
        'a':
            '✅ कम बजट में मुंबई:\n• गेटवे ऑफ इंडिया — फ्री\n• मरीन ड्राइव — फ्री\n• हाजी अली — फ्री\n• CSMVS म्यूजियम — ₹20 (छात्र)\n• संजय गांधी नेशनल पार्क — ₹64',
      },
      {
        'q': 'मुंबई में बेस्ट स्ट्रीट फूड कहाँ है? 🍽️',
        'a':
            '🔥 स्ट्रीट फूड पिक्स:\n• CSMT के पास आराम वड़ा पाव\n• क्रॉफर्ड मार्केट में बादशाह\n• कोलाबा में बादमिया\n• मोहम्मद अली रोड (रात का खाना)',
      },
      {
        'q': 'रात में घूमने की अच्छी जगह? 🌙',
        'a':
            '🌙 रात में मुंबई:\n• मरीन ड्राइव — बेस्ट व्यू\n• कार्टर रोड, बांद्रा\n• गेटवे ऑफ इंडिया\n• वर्ली सी फेस',
      },
      {
        'q': 'मुंबई में 2 दिन का ट्रिप कैसे प्लान करें?',
        'a':
            '📅 2 दिन का मुंबई प्लान:\n\nदिन 1: शहर का परिचय\n• सुबह: गेटवे ऑफ इंडिया और कोलाबा बाजार\n• दोपहर: मरीन ड्राइव पर लंच और वॉक\n• शाम: हाजी अली दरगाह\n• रात: मोहम्मद अली रोड पर स्ट्रीट फूड\n\nदिन 2: संस्कृति और प्रकृति\n• सुबह: CSMVS म्यूजियम\n• दोपहर: बांद्रा रीक्लेमेशन पर खाना\n• शाम: जुहू बीच पर सूर्यास्त\n• रात: वर्ली सी फेस',
      },
      {
        'q': 'मुंबई में परिवार के साथ घूमने की जगह?',
        'a':
            '👨‍👩‍👧‍👦 परिवार के साथ मुंबई:\n• जुहू बीच — बालक के साथ वॉक\n• हेंगिंग गार्डन — शांत और सुंदर\n• CSMVS म्यूजियम — शैक्षिक\n• एलिफेंटा केव्स — इतिहास सीखें\n• संजय गांधी नेशनल पार्क — प्रकृति का मजा\n• वॉटर किंगडम या स्नो सिटी — बच्चों के लिए',
      },
      {
        'q': 'मुंबई में बारिश में घूमने की जगह?',
        'a':
            '🌧️ बारिश में मुंबई:\n• CSMVS म्यूजियम — इंडोर\n• नेशनल गैलरी ऑफ मॉडर्न आर्ट\n• कॉफी शॉप्स: द स्टर्लिंग, ट्रिवांड्रम\n• मॉल्स: फीनिक्स, इनॉर्बिट\n• हाजी अली दरगाह (जब बारिश कम हो)\n• रेस्टोरेंट्स में लंच या डिनर',
      },
      {
        'q': 'मुंबई में फ्री में घूमने की जगह?',
        'a':
            '🆓 फ्री में मुंबई:\n• मरीन ड्राइव — वॉक और व्यू\n• गेटवे ऑफ इंडिया — फोटो और इतिहास\n• हाजी अली दरगाह — धार्मिक और आर्किटेक्चर\n• जुहू बीच — बीच वॉक\n• बांद्रा बेंडस्टैंड — शाम की वॉक\n• वर्ली सी फेस — सिटी व्यू\n• हेंगिंग गार्डन — प्रकृति',
      },
      {
        'q': 'मुंबई में बेस्ट बीच कौन से हैं?',
        'a':
            '🏖️ मुंबई के टॉप बीच:\n• जुहू बीच — सबसे लोकप्रिय\n• मरीन ड्राइव — सिटी का हृदय\n• वर्सोवा बीच — शांत और सुंदर\n• गोरेगांव बीच — लेस क्राउडेड\n• मड आइलैंड बीच — नेचुरल ब्यूटी\n• मैनोरी बीच — ट्रांसक्विल\n• मार्वे बीच — लोकेल फील',
      },
      {
        'q': 'मुंबई में कपल के लिए जगह?',
        'a':
            '💑 कपल्स के लिए मुंबई:\n• मरीन ड्राइव — रोमांटिक वॉक\n• बांद्रा बेंडस्टैंड — सनसेट\n• वर्ली सी फेस — नाइट व्यू\n• हेंगिंग गार्डन — प्राइवेट\n• जुहू बीच — बीच डिनर\n• कोलाबा कॉज़वे — रेस्टोरेंट्स\n• एलिफेंटा केव्स — डे ट्रिप',
      },
    ],
    'Marathi': [
      {
        'q': 'मुंबईत स्वस्त फिरायला कुठे जावे? 🎯',
        'a':
            '✅ कमी खर्चात मुंबई:\n• गेटवे ऑफ इंडिया — मोफत\n• मरीन ड्राईव्ह — मोफत\n• हाजी अली — मोफत\n• संजय गांधी राष्ट्रीय उद्यान — ₹64',
      },
      {
        'q': 'मुंबईतील चांगले खाण्याचे ठिकाण? 🍽️',
        'a':
            '🔥 खाण्याचे ठिकाणे:\n• आराम वडा पाव (CSMT जवळ)\n• बादशाह लस्सी (क्रॉफर्ड मार्केट)\n• बादमिया (कुलाबा)\n• मोहम्मद अली रोड',
      },
      {
        'q': 'रात्री फिरण्यासाठी चांगली ठिकाणे? 🌙',
        'a':
            '🌙 रात्रीची मुंबई:\n• मरीन ड्राईव्ह — सर्वात सुंदर\n• गेटवे ऑफ इंडिया\n• वर्ली सी फेस\n• कार्टर रोड, वांद्रे',
      },
      {
        'q': 'मुंबईत २ दिवसांचा ट्रिप कसा प्लॅन करावा?',
        'a':
            '📅 २ दिवसांचा मुंबई प्लॅन:\n\nदिवस १: शहर ओळख\n• सकाळ: गेटवे ऑफ इंडिया आणि कोलाबा बाजार\n• दुपार: मरीन ड्राईव्हवर जेवण आणि फिरणे\n• संध्याकाळ: हाजी अली दरगाह\n• रात्र: मोहम्मद अली रोडवर स्ट्रीट फूड\n\nदिवस २: संस्कृती आणि निसर्ग\n• सकाळ: CSMVS संग्रहालय\n• दुपार: बांद्रा रिक्लेमेशनवर जेवण\n• संध्याकाळ: जुहू बीचवर सूर्यास्त\n• रात्र: वर्ली सी फेस',
      },
      {
        'q': 'मुंबईत कुटुंबासोबत फिरायला कुठे जावे?',
        'a':
            '👨‍👩‍👧‍👦 कुटुंबासोबत मुंबई:\n• जुहू बीच — मुलांसोबत फिरणे\n• हँगिंग गार्डन — शांत आणि सुंदर\n• CSMVS संग्रहालय — शैक्षणिक\n• एलिफेंटा गुफा — इतिहास शिका\n• संजय गांधी राष्ट्रीय उद्यान — निसर्गाचा आनंद\n• वॉटर किंगडम किंवा स्नो सिटी — मुलांसाठी',
      },
      {
        'q': 'पावसाळ्यात मुंबईत कुठे फिरायला जावे?',
        'a':
            '🌧️ पावसाळ्यात मुंबई:\n• CSMVS संग्रहालय — इंडोर\n• नॅशनल गॅलरी ऑफ मॉडर्न आर्ट\n• कॉफी शॉप्स: द स्टर्लिंग, त्रिवेंद्रम\n• मॉल्स: फीनिक्स, इनॉर्बिट\n• हाजी अली दरगाह (पाऊस कमी असताना)\n• रेस्टॉरंट्समध्ये जेवण किंवा डिनर',
      },
      {
        'q': 'मुंबईत फ्री फिरण्याची ठिकाणे?',
        'a':
            '🆓 मोफत मुंबई:\n• मरीन ड्राईव्ह — फिरणे आणि दृश्य\n• गेटवे ऑफ इंडिया — फोटो आणि इतिहास\n• हाजी अली दरगाह — धार्मिक आणि वास्तुकला\n• जुहू बीच — बीच फिरणे\n• बांद्रा बेंडस्टैंड — संध्याकाळची फिरणे\n• वर्ली सी फेस — शहर दृश्य\n• हँगिंग गार्डन — निसर्ग',
      },
      {
        'q': 'मुंबईतील सर्वोत्तम बीच कोणते?',
        'a':
            '🏖️ मुंबईचे टॉप बीच:\n• जुहू बीच — सर्वात लोकप्रिय\n• मरीन ड्राईव्ह — शहराचे हृदय\n• वर्सोवा बीच — शांत आणि सुंदर\n• गोरेगांव बीच — कमी गर्दी\n• मड आइलैंड बीच — नैसर्गिक सौंदर्य\n• मैनोरी बीच — शांत\n• मार्वे बीच — स्थानिक वातावरण',
      },
      {
        'q': 'कपलसाठी मुंबईत चांगली ठिकाणे?',
        'a':
            '💑 जोडपांसाठी मुंबई:\n• मरीन ड्राईव्ह — रोमँटिक फिरणे\n• बांद्रा बेंडस्टैंड — सूर्यास्त\n• वर्ली सी फेस — रात्रीचे दृश्य\n• हँगिंग गार्डन — खाजगी\n• जुहू बीच — बीच डिनर\n• कोलाबा कॉझवे — रेस्टॉरंट्स\n• एलिफेंटा गुफा — दिवस प्रवास',
      },
    ],
  };

  void _addMessage(String question, String answer) {
    setState(() {
      _messages.add({'role': 'user', 'text': question});
      _messages.add({'role': 'bot', 'text': answer});
    });
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Theme.of(
                  context,
                ).colorScheme.primary.withValues(alpha: 0.15),
                shape: BoxShape.circle,
              ),
              child: const Text('🏙️', style: TextStyle(fontSize: 18)),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Mumbai Assistant',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onSurface,
                    fontSize: 16,
                  ),
                ),
                Text(
                  'Online • Replies instantly',
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.primary,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) => setState(() => _selectedLanguage = value),
            child: Container(
              margin: const EdgeInsets.only(right: 16),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Theme.of(
                  context,
                ).colorScheme.primary.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.language,
                    size: 16,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    _selectedLanguage == 'Marathi'
                        ? 'मराठी'
                        : _selectedLanguage == 'Hindi'
                        ? 'हिं'
                        : 'EN',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.primary,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            itemBuilder: (_) => [
              const PopupMenuItem(
                value: 'English',
                child: Text('🇬🇧 English'),
              ),
              const PopupMenuItem(value: 'Hindi', child: Text('🇮🇳 हिंदी')),
              const PopupMenuItem(value: 'Marathi', child: Text('🏛️ मराठी')),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages[index];
                final isBot = message['role'] == 'bot';
                String text = message['text'] ?? '';
                if (isBot && index == 0) {
                  if (_selectedLanguage == 'Hindi') text = message['hi']!;
                  if (_selectedLanguage == 'Marathi') text = message['mr']!;
                }

                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    mainAxisAlignment: isBot
                        ? MainAxisAlignment.start
                        : MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      if (isBot) ...[
                        Container(
                          width: 32,
                          height: 32,
                          margin: const EdgeInsets.only(right: 8),
                          decoration: BoxDecoration(
                            color: Theme.of(
                              context,
                            ).colorScheme.primary.withValues(alpha: 0.15),
                            shape: BoxShape.circle,
                          ),
                          child: const Center(
                            child: Text('🏙️', style: TextStyle(fontSize: 14)),
                          ),
                        ),
                      ],
                      Container(
                        constraints: BoxConstraints(
                          maxWidth: MediaQuery.of(context).size.width * 0.72,
                        ),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: isBot
                              ? Theme.of(
                                  context,
                                ).colorScheme.surfaceContainerHigh
                              : Theme.of(context).colorScheme.primary,
                          borderRadius: BorderRadius.only(
                            topLeft: const Radius.circular(20),
                            topRight: const Radius.circular(20),
                            bottomLeft: Radius.circular(isBot ? 4 : 20),
                            bottomRight: Radius.circular(isBot ? 20 : 4),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Theme.of(
                                context,
                              ).colorScheme.onSurface.withValues(alpha: 0.06),
                              blurRadius: 8,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Text(
                          text,
                          style: TextStyle(
                            color: isBot
                                ? Theme.of(context).colorScheme.onSurface
                                : Theme.of(context).colorScheme.onPrimary,
                            fontSize: 14,
                            height: 1.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainerHigh,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(24),
              ),
              boxShadow: [
                BoxShadow(
                  color: Theme.of(
                    context,
                  ).colorScheme.onSurface.withValues(alpha: 0.06),
                  blurRadius: 16,
                  offset: const Offset(0, -4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'QUICK QUESTIONS',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(
                      context,
                    ).colorScheme.onSurface.withValues(alpha: 0.6),
                    fontSize: 11,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: (_suggestions[_selectedLanguage] ?? [])
                      .map(
                        (suggestion) => GestureDetector(
                          onTap: () =>
                              _addMessage(suggestion['q']!, suggestion['a']!),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: Theme.of(
                                context,
                              ).colorScheme.primary.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: Theme.of(
                                  context,
                                ).colorScheme.primary.withValues(alpha: 0.2),
                              ),
                            ),
                            child: Text(
                              suggestion['q']!,
                              style: TextStyle(
                                color: Theme.of(context).colorScheme.primary,
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
