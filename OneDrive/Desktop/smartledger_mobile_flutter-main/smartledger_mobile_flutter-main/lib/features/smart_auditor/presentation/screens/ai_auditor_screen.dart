import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:smartledger_ai_flutter/core/theme/app_colors.dart';
import '../../data/datasources/smart_auditor_data_source.dart';
import '../../data/models/smart_auditor_message_model.dart';
import '../providers/smart_auditor_provider.dart';
import '../widgets/typing_indicator.dart';

class AiAuditorScreen extends StatelessWidget {
  const AiAuditorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _AiAuditorView();
  }
}

class _AiAuditorView extends StatefulWidget {
  const _AiAuditorView();

  @override
  State<_AiAuditorView> createState() => _AiAuditorViewState();
}

class _AiAuditorViewState extends State<_AiAuditorView> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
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
    return Column(
      children: [
        _buildHeader(),
        Expanded(
          child: Consumer<SmartAuditorProvider>(
            builder: (context, provider, child) {
              // Auto-scroll on new message
              if (provider.isTyping || provider.messages.isNotEmpty) {
                _scrollToBottom();
              }
              
              return SingleChildScrollView(
                controller: _scrollController,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ...provider.messages.map((msg) {
                      switch (msg.type) {
                        case 'welcome':
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                               _buildAiMessage(message: msg.message!, isWelcome: true),
                               const SizedBox(height: 16),
                               _buildQuickAccessSection(context),
                               const SizedBox(height: 30),
                            ],
                          );
                        case 'user':
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 20),
                            child: _buildUserMessage(msg.message!),
                          );
                        case 'ai_response':
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 20),
                            child: _buildAiResponse(
                              headline: msg.headline!,
                              highlight: msg.highlight!,
                              body: msg.body!,
                            ),
                          );
                         case 'ai_message':
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 20),
                            child: _buildAiMessage(message: msg.message!),
                          );
                        default:
                          return const SizedBox.shrink();
                      }
                    }),
                    if (provider.isTyping)
                       _buildTypingIndicator(),
                    
                    const SizedBox(height: 20),
                  ],
                ),
              );
            },
          ),
        ),
        _buildInputArea(context),
      ],
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              const Icon(Icons.auto_awesome_outlined, size: 28, color: AppColors.darkGrey), 
              const SizedBox(width: 8),
              Text(
                'AI Auditor',
                style: GoogleFonts.poppins(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: AppColors.darkGrey,
                ),
              ),
              const Icon(Icons.chevron_right, color: AppColors.darkGrey),
            ],
          ),
          const Icon(Icons.settings_outlined, color: AppColors.grey),
        ],
      ),
    );
  }

  Widget _buildAiMessage({required String message, bool isWelcome = false}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildAvatar(isAi: true),
        const SizedBox(width: 12),
        Flexible(
          child: Column(
             crossAxisAlignment: CrossAxisAlignment.start,
             children: [
               Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFE8EAF6), 
                  borderRadius: BorderRadius.circular(12).copyWith(topLeft: const Radius.circular(0)),
                ),
                child: Text(
                  message,
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    color: AppColors.black,
                    height: 1.4,
                  ),
                ),
              ),
             ]
          ),
        ),
      ],
    );
  }

  Widget _buildQuickAccessSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 48.0), 
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Quick Access →",
            style: GoogleFonts.poppins(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: AppColors.darkGrey,
            ),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _buildChip(context, "Top Spend"),
              _buildChip(context, "New Invoices"),
              _buildChip(context, "New Clients this month"),
              _buildChip(context, "Top Spending Category"),
              _buildChip(context, "New Vendors this month"),
              _buildChip(context, "Show me the Invoices that have not been paid yet"),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildChip(BuildContext context, String label) {
    return GestureDetector(
      onTap: () {
        context.read<SmartAuditorProvider>().sendMessage(label);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: const Color(0xFFE8EAF6).withOpacity(0.5),
          border: Border.all(color: const Color(0xFF9FA8DA)),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 12,
            color: const Color(0xFF3949AB), 
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildUserMessage(String message) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Flexible(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.darkBlue,
              borderRadius: BorderRadius.circular(12).copyWith(bottomRight: const Radius.circular(0)),
            ),
            child: Text(
              message,
              style: GoogleFonts.poppins(
                fontSize: 13,
                color: Colors.white,
              ),
            ),
          ),
        ),
         const SizedBox(width: 12),
        _buildAvatar(isAi: false),
      ],
    );
  }

  Widget _buildAiResponse({required String headline, required String highlight, required String body}) {
     return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildAvatar(isAi: true),
        const SizedBox(width: 12),
        Flexible(
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFE8EAF6), 
                borderRadius: BorderRadius.circular(12).copyWith(topLeft: const Radius.circular(0)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RichText(
                    text: TextSpan(
                      style: GoogleFonts.poppins(fontSize: 14, color: Colors.black, height: 1.4),
                      children: [
                        TextSpan(text: headline, style: const TextStyle(fontWeight: FontWeight.w600)),
                      ]
                    ),
                  ),
                   const SizedBox(height: 8),
                   Text(
                     highlight,
                     style: GoogleFonts.poppins(
                       fontSize: 20,
                       fontWeight: FontWeight.bold,
                       color: const Color(0xFFD81B60), 
                     ),
                   ),
                   const SizedBox(height: 8),
                   Text(
                     body,
                     style: GoogleFonts.poppins(
                       fontSize: 13,
                       color: const Color(0xFFD81B60), 
                       height: 1.4,
                     ),
                   ),
                ],
              ),
            ),
        ),
      ],
     );
  }

  Widget _buildTypingIndicator() {
     return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildAvatar(isAi: true),
         const SizedBox(width: 12),
         Container(
           padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: const Color(0xFFE8EAF6),
              borderRadius: BorderRadius.circular(12).copyWith(topLeft: const Radius.circular(0)),
            ),
            child: const TypingIndicatorDots(),
         ),
      ],
     );
  }

  Widget _buildAvatar({required bool isAi}) {
    return Column(
      children: [
        Stack(
          children: [
            Container(
              width: 36, height: 36,
              decoration: BoxDecoration(
                color: const Color(0xFFE8EAF6),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
                boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
              ),
              child: Padding(
                padding: const EdgeInsets.all(5.0),
                child: Image.asset(
                  'img/ai_auditor_profile.png',
                  fit: BoxFit.contain,
                ),
              ),
            ),
            // Status dot for BOTH AI and User
            Positioned(
              right: 0,
              bottom: 0,
              child: Container(
                width: 10, height: 10,
                decoration: BoxDecoration(
                  color: Colors.green, // Active status green dot
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 1.5),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          isAi ? "AI Auditor" : "You", 
          style: GoogleFonts.poppins(fontSize: 9, color: Colors.black)
        ),
      ],
    );
  }

  Widget _buildInputArea(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFEEEEEE))),
      ),
      child: Container(
        padding: const EdgeInsets.only(left: 12, right: 8, top: 4, bottom: 4),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(5),
        ),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: _controller,
                onSubmitted: (val) {
                  context.read<SmartAuditorProvider>().sendMessage(val);
                  _controller.clear();
                },
                style: GoogleFonts.poppins(fontSize: 13, color: Colors.black),
                decoration: InputDecoration(
                  hintText: "Ask me a question.",
                  hintStyle: GoogleFonts.poppins(color: Colors.black87, fontSize: 13),
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  filled: false,
                  contentPadding: EdgeInsets.zero,
                  isDense: true,
                ),
              ),
            ),
            const SizedBox(width: 8),
            GestureDetector(
              onTap: () {
                context.read<SmartAuditorProvider>().sendMessage(_controller.text);
                _controller.clear();
              },
              child: Container(
                width: 28, height: 28,
                decoration: const BoxDecoration(
                  color: AppColors.orange,
                  shape: BoxShape.circle,
                ),
                child: Transform.rotate(
                  angle: -0.5,
                  child: const Center(
                    child: Padding(
                      padding: EdgeInsets.only(left: 3, bottom: 3),
                      child: Icon(Icons.send_outlined, color: Colors.white, size: 16),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
