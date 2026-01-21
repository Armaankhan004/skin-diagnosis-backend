import os

file_path = r'd:\smartledger.ai-flutter\lib\screens\dashboard_screen.dart'
try:
    with open(file_path, 'r', encoding='utf-8') as f:
        lines = f.readlines()

    start_index = -1
    end_index = -1

    for i, line in enumerate(lines):
        if 'Widget _buildOverviewTab() {' in line:
            start_index = i
        if 'Widget _buildMetricCard({' in line:
            end_index = i
            break

    if start_index != -1 and end_index != -1:
        print(f"Found range: {start_index} to {end_index}")
        
        new_method = """  Widget _buildOverviewTab() {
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

"""
        new_content = lines[:start_index] + [new_method] + lines[end_index:]
        
        final_text = "".join(new_content)
        
        # update _buildCardContainer signature
        final_text = final_text.replace(
            "Widget _buildCardContainer({required Widget child}) {",
            "Widget _buildCardContainer({required Widget child, double? height}) {"
        )
        # update Container inside _buildCardContainer
        final_text = final_text.replace(
            "return Container(\n      width: double.infinity,",
            "return Container(\n      width: double.infinity,\n      height: height,"
        )

        with open(file_path, 'w', encoding='utf-8') as f:
            f.write(final_text)
        print("File updated successfully.")
    else:
        print(f"Could not find markers. Start: {start_index}, End: {end_index}")

except Exception as e:
    print(f"Error: {e}")
