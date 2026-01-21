
import 'dart:io';

void main() {
  final file = File(r'd:\smartledger.ai-flutter\lib\screens\dashboard_screen.dart');
  if (!file.existsSync()) {
    print('File not found');
    return;
  }

  final lines = file.readAsLinesSync();
  int startIndex = -1;
  int endIndex = -1;

  for (int i = 0; i < lines.length; i++) {
    if (lines[i].contains('Widget _buildOverviewTab() {')) {
      startIndex = i;
    }
    if (lines[i].contains('Widget _buildMetricCard({')) {
      endIndex = i;
      break; 
    }
  }

  if (startIndex != -1 && endIndex != -1) {
    print('Found range: $startIndex to $endIndex');

    final newMethod = '''
  Widget _buildOverviewTab() {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth > 1000) {
          return _buildDesktopLayout();
        } else {
          return _buildMobileLayout(constraints);
        }
      },
    );
  }
''';

    final List<String> newContent = [];
    newContent.addAll(lines.sublist(0, startIndex));
    newContent.add(newMethod);
    newContent.addAll(lines.sublist(endIndex));

    String finalText = newContent.join('\n');

    // Update _buildCardContainer signature
    finalText = finalText.replaceAll(
      'Widget _buildCardContainer({required Widget child}) {',
      'Widget _buildCardContainer({required Widget child, double? height}) {',
    );
    
    // Update Container inside _buildCardContainer
    finalText = finalText.replaceAll(
      'return Container(\n      width: double.infinity,',
      'return Container(\n      width: double.infinity,\n      height: height,',
    );

    file.writeAsStringSync(finalText);
    print('File updated successfully.');
  } else {
    print('Could not find markers. Start: $startIndex, End: $endIndex');
  }
}
