import 'package:flutter/material.dart';

void main() {
  runApp(const PawsApp());
}

class PawsApp extends StatelessWidget {
  const PawsApp({super.key});

  @override
  Widget build(BuildContext context) {
    const Color transBlue = Color(0xFF5BCEFA);
    const Color transPink = Color(0xFFF5A9B8);

    return MaterialApp(
      title: 'PAWS',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: transPink,
          primary: transPink,
          secondary: transBlue,
        ),
        scaffoldBackgroundColor: const Color(0xFF1E1E24),
        useMaterial3: true,
      ),
      home: const MainNavigationScreen(),
    );
  }
}

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const InfoScreen(),
    const CommunityChatScreen(),
    const VoiceVideoScreen(),
    const UpdatesScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    const Color transBlue = Color(0xFF5BCEFA);
    const Color transPink = Color(0xFFF5A9B8);

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset('assets/logo.png', height: 40), 
            const SizedBox(width: 10),
            const Text(
              'PAWS',
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 2),
            ),
          ],
        ),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [transBlue, transPink],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed, 
        backgroundColor: const Color(0xFF15151A), 
        currentIndex: _selectedIndex,
        selectedItemColor: transPink,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.info_outline), label: 'Info'),
          BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), label: 'Chat'),
          BottomNavigationBarItem(icon: Icon(Icons.video_call_outlined), label: 'Voice'),
          BottomNavigationBarItem(icon: Icon(Icons.update), label: 'Updates'),
        ],
      ),
    );
  }
}

// --- TAB 1: INFO ---
class InfoScreen extends StatelessWidget {
  const InfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSectionTitle('About Us'),
          _buildBodyText('A Diverse and Inclusive Community\n\nOur team proudly celebrates diversity and inclusion in everything we do. Founded on the belief that everyone deserves a second chance and a supportive community, Paws in Recovery provides a safe, affirming space for individuals in the 2SLGBTQIA+ community navigating mental health and addiction challenges.\n\nBased in Windsor, Ontario, our locally operated program combines professional, evidence-based approaches with a human touch — kindness, empathy, and respect are at the heart of all we do.'),
          
          _buildSectionTitle('Mission'),
          _buildBodyText('To promote health by assisting in the recovery of individuals affected by substance use and mental health challenges by offering education, counselling, mutual support groups, and designing customized treatment programs that incorporates animal assisted therapy.'),
          
          _buildSectionTitle('Vision'),
          _buildBodyText('To promote health by providing a treatment and recovery facility for individuals affected by substance use and mental health challenges that addresses the unique needs of the 2SLGBTQIA+ Community and to provide medical and social support services at the facility.'),
          
          _buildSectionTitle('Our Approach'),
          _buildBodyText('• Addiction & Mental Health Support\n• Life Skills & Personal Growth\n• Community Engagement\n• Personalized Support\n• Holistic Wellness'),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 16.0, bottom: 8.0),
      child: Text(
        title,
        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFFF5A9B8)),
      ),
    );
  }

  Widget _buildBodyText(String text) {
    return Text(
      text,
      style: const TextStyle(fontSize: 16, color: Colors.white70, height: 1.5),
    );
  }
}

// --- TAB 2: COMMUNITY CHAT WITH REACTIONS ---
class CommunityChatScreen extends StatefulWidget {
  const CommunityChatScreen({super.key});

  @override
  State<CommunityChatScreen> createState() => _CommunityChatScreenState();
}

class _CommunityChatScreenState extends State<CommunityChatScreen> {
  final TextEditingController _textController = TextEditingController();
  
  final List<Map<String, dynamic>> _messages = [
    {
      'user': 'Alex', 
      'text': 'Hey everyone! How is your evening going?',
      'reactions': {'❤️': 2, '👍': 1}
    },
    {
      'user': 'Sam', 
      'text': 'Doing well! Just finished the group session.',
      'reactions': {}
    },
    {
      'user': 'Kim', 
      'text': 'Welcome to PAWS 💙🩷🤍',
      'reactions': {'🎉': 5, '💙': 3}
    },
  ];

  void _sendMessage() {
    if (_textController.text.isNotEmpty) {
      setState(() {
        // Typed the empty map here so Flutter knows what to expect
        _messages.add({
          'user': 'You', 
          'text': _textController.text, 
          'reactions': <String, int>{}
        });
      });
      _textController.clear();
    }
  }

  void _toggleReaction(int messageIndex, String emoji) {
    setState(() {
      // FIXED LINE: Force cast to String, int
      final reactions = (_messages[messageIndex]['reactions'] as Map).cast<String, int>();
      
      if (reactions.containsKey(emoji)) {
        reactions[emoji] = reactions[emoji]! + 1;
      } else {
        reactions[emoji] = 1;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(vertical: 12.0, horizontal: 16.0),
          decoration: const BoxDecoration(
            color: Color(0xFF15151A),
            border: Border(bottom: BorderSide(color: Colors.white12)),
          ),
          child: const Row(
            children: [
              Icon(Icons.public, color: Color(0xFF5BCEFA), size: 20),
              SizedBox(width: 8),
              Text('Community Feed', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
            ],
          ),
        ),
        
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(12.0),
            itemCount: _messages.length,
            itemBuilder: (context, index) {
              final msg = _messages[index];
              final isMe = msg['user'] == 'You';
              
              // FIXED LINE: Force cast to String, int
              final reactions = (msg['reactions'] as Map).cast<String, int>();
              
              return Padding(
                padding: const EdgeInsets.only(bottom: 20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          backgroundColor: isMe ? const Color(0xFFF5A9B8) : const Color(0xFF5BCEFA),
                          child: Text(msg['user']![0], style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                msg['user']!,
                                style: TextStyle(
                                  color: isMe ? const Color(0xFFF5A9B8) : const Color(0xFF5BCEFA),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(msg['text']!, style: const TextStyle(color: Colors.white, fontSize: 15)),
                            ],
                          ),
                        ),
                      ],
                    ),
                    
                    Padding(
                      padding: const EdgeInsets.only(left: 48.0, top: 8.0),
                      child: Wrap(
                        spacing: 8.0,
                        children: [
                          ...reactions.entries.map((entry) {
                            return InkWell(
                              onTap: () => _toggleReaction(index, entry.key),
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF2C2F33),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: Colors.white24),
                                ),
                                child: Text('${entry.key} ${entry.value}', style: const TextStyle(fontSize: 13, color: Colors.white)),
                              ),
                            );
                          }).toList(),
                          
                          PopupMenuButton<String>(
                            icon: const Icon(Icons.add_reaction_outlined, size: 20, color: Colors.grey),
                            onSelected: (emoji) => _toggleReaction(index, emoji),
                            itemBuilder: (context) => [
                              const PopupMenuItem(value: '❤️', child: Text('❤️ Love')),
                              const PopupMenuItem(value: '👍', child: Text('👍 Like')),
                              const PopupMenuItem(value: '😂', child: Text('😂 Funny')),
                              const PopupMenuItem(value: '🎉', child: Text('🎉 Celebrate')),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),

        Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _textController,
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'Share how you feel...',
                    hintStyle: const TextStyle(color: Colors.grey),
                    filled: true,
                    fillColor: const Color(0xFF2C2F33),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 14.0),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(30.0),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  onSubmitted: (_) => _sendMessage(),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                decoration: const BoxDecoration(
                  color: Color(0xFFF5A9B8),
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  icon: const Icon(Icons.send, color: Colors.white, size: 20),
                  onPressed: _sendMessage,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// --- TAB 3: VOICE & VIDEO ---
class VoiceVideoScreen extends StatelessWidget {
  const VoiceVideoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.video_camera_front, size: 80, color: Color(0xFF5BCEFA)),
            const SizedBox(height: 24),
            const Text(
              'Group Video Meetings',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 12),
            const Text(
              'If you cannot attend in person, you can join our virtual support groups here.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey, fontSize: 16),
            ),
            const SizedBox(height: 32),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFF5A9B8),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              ),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Joining virtual room...')),
                );
              },
              icon: const Icon(Icons.videocam),
              label: const Text('Join Active Room', style: TextStyle(fontSize: 18)),
            ),
          ],
        ),
      ),
    );
  }
}

// --- TAB 4: UPDATES ---
class UpdatesScreen extends StatelessWidget {
  const UpdatesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        _buildUpdateCard('Opening Hours', 'PAWS in Recovery is open 6 PM - 9 PM every Wednesday, Thursday, and Friday.'),
        _buildUpdateCard('Group Session', 'Animal assisted therapy group this Friday at 7 PM.'),
        _buildUpdateCard('Reminder', 'Check in with your recovery buddy today!'),
      ],
    );
  }

  Widget _buildUpdateCard(String title, String text) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12.0),
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: const Color(0xFF2C2F33),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFF5BCEFA), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: Color(0xFFF5A9B8), fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 8),
          Text(text, style: const TextStyle(fontSize: 16, color: Colors.white70)),
        ],
      ),
    );
  }
}