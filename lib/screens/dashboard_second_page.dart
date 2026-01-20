import 'package:flutter/material.dart';

class DashboardSecondPage extends StatefulWidget {
  const DashboardSecondPage({super.key});

  @override
  State<DashboardSecondPage> createState() => _DashboardSecondPageState();
}

class _DashboardSecondPageState extends State<DashboardSecondPage> {
  // Tab selection state for the main content tabs (Summery, SLD, Data)
  String _selectedTab = 'Summery';
  // Segment selection state for Source/Load toggle in Summery view
  String _selectedSegment = 'Source';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE8F1F8),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: const Text(
          '2nd Page',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        actions: [
          Stack(
            children: [
              const IconButton(
                icon: Icon(Icons.notifications_outlined, color: Colors.black),
                onPressed: null,
              ),
              Positioned(
                right: 12,
                top: 12,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: Colors.red,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            _buildNavigateButton(),
            const SizedBox(height: 12),
            _buildMainCard(),
            const SizedBox(height: 12),
            _buildBottomGrid(),
          ],
        ),
      ),
    );
  }

  Widget _buildNavigateButton() {
    return Container(
      width: double.infinity,
      height: 56,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: const LinearGradient(
          colors: [Color(0xFF00BCD4), Color(0xFF0091FF)],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            Navigator.of(context).pop();
          },
          borderRadius: BorderRadius.circular(12),
          child: const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '1st Page Navigate',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Icon(
                  Icons.chevron_right,
                  color: Colors.white,
                  size: 24,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMainCard() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha((0.1 * 255).round()),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          _buildTabBar(),
          const Divider(height: 1, color: Colors.grey),
          _buildContent(),
        ],
      ),
    );
  }

  Widget _buildTabBar() {
    return Container(
      padding: const EdgeInsets.all(4),
      child: Row(
        children: [
          Expanded(
            child: _buildTabItem('Summery', _selectedTab == 'Summery'),
          ),
          Expanded(
            child: _buildTabItem('SLD', _selectedTab == 'SLD'),
          ),
          Expanded(
            child: _buildTabItem('Data', _selectedTab == 'Data'),
          ),
        ],
      ),
    );
  }

  Widget _buildTabItem(String title, bool isSelected) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedTab = title;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF2196F3) : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          title,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.grey,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildContent() {
    if (_selectedTab == 'Summery') {
      return _buildSummeryContent();
    } else {
      return const SizedBox(
        height: 200,
        child: Center(
          child: Text(
            'Content coming soon',
            style: TextStyle(color: Colors.grey),
          ),
        ),
      );
    }
  }

  Widget _buildSummeryContent() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const Text(
            'Electricity',
            style: TextStyle(
              color: Colors.grey,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 20),
          _buildCircularProgress(),
          const SizedBox(height: 20),
          _buildSegmentedControl(),
          const SizedBox(height: 20),
          _buildDataCards(),
        ],
      ),
    );
  }

  // Builds circular progress indicator showing power usage (75%)
  Widget _buildCircularProgress() {
    return SizedBox(
      width: 160,
      height: 160,
      child: Stack(
        children: [
          // Circular progress bar showing 75% completion
          SizedBox(
            width: 160,
            height: 160,
            child: CircularProgressIndicator(
              value: 0.75, // 75% progress
              strokeWidth: 20,
              backgroundColor: Colors.grey[200],
              valueColor: const AlwaysStoppedAnimation<Color>(Color(0xFF2196F3)),
            ),
          ),
          // Center content with power metrics
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Total Power',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
                const Text(
                  '5.53 kw',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Builds segmented control for switching between Source and Load views
  Widget _buildSegmentedControl() {
    return Container(
      width: 200,
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          // Source segment button
          Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _selectedSegment = 'Source';
                });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: _selectedSegment == 'Source' 
                      ? const Color(0xFF2196F3) 
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'Source',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: _selectedSegment == 'Source' 
                        ? Colors.white 
                        : Colors.grey,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
          // Load segment button
          Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _selectedSegment = 'Load';
                });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: _selectedSegment == 'Load' 
                      ? const Color(0xFF2196F3) 
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  'Load',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: _selectedSegment == 'Load' 
                        ? Colors.white 
                        : Colors.grey,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Builds the scrollable list of data cards showing power/energy metrics
  Widget _buildDataCards() {
    return SizedBox(
      height: 200,
      child: SingleChildScrollView(
        child: Column(
          children: [
            // Grid Power Data Card - Active status
            _buildDataCard(
              iconPath: 'page2asset/power_15679163 1.png',
              title: 'Data View',
              status: 'Active',
              isActive: true,
              data1: '55505.63',
              data2: '58805.63',
            ),
            const SizedBox(height: 8),
            // Solar Power Data Card - Active status
            _buildDataCard(
              iconPath: 'page2asset/solar-cell_5575136 1.png',
              title: 'Data View 1',
              status: 'Active',
              isActive: true,
              data1: '34210.15',
              data2: '37890.45',
            ),
            const SizedBox(height: 8),
            // Generator Power Data Card - Inactive status (example)
            _buildDataCard(
              iconPath: 'page2asset/generator.png',
              title: 'Data View 2',
              status: 'Inactive',
              isActive: false,
              data1: '12580.32',
              data2: '13920.18',
            ),
            const SizedBox(height: 8),
            // Total Power Summary with live power metrics
            _buildDataCard(
              iconPath: 'page2asset/solar-cell_5575136 1.png',
              title: 'Total Power',
              status: 'Active',
              isActive: true,
              data1: '125.45 kw',
              data2: '980.75 kw',
              livePower: true,
            ),
          ],
        ),
      ),
    );
  }

  // Builds individual data card component with status indicator and metrics
  Widget _buildDataCard({
    required String iconPath, // Path to the asset image icon
    required String title, // Card title (e.g., "Data View", "Total Power")
    required String status, // Status text displayed ("Active" or "Inactive")
    required bool isActive, // Determines indicator and text color
    required String data1, // Primary data value (current/live reading)
    required String data2, // Secondary data value (total/today reading)
    bool livePower = false, // Flag to show "Live power" vs "Data 1" label
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 220, 232, 252),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          // Data card icon with fallback
          SizedBox(
            width: 40,
            height: 40,
            child: Image.asset(
              iconPath,
              errorBuilder: (context, error, stackTrace) {
                return const Icon(Icons.analytics, color: Colors.grey, size: 24);
              },
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                 Row(
                   children: [
                     // Status indicator bar (blue for active, red for inactive)
                     Container(
                       width: 8,
                       height: 14,
                       decoration: BoxDecoration(
                         color: isActive ? const Color(0xFF2196F3) : Colors.red,
                         borderRadius: BorderRadius.circular(2),
                       ),
                     ),
                     const SizedBox(width: 8),
                     Text(
                       title,
                       style: const TextStyle(
                         fontWeight: FontWeight.bold,
                         fontSize: 14,
                       ),
                     ),
                     const SizedBox(width: 8),
                     Text(
                       '($status)',
                       style: TextStyle(
                         color: isActive ? Colors.blue : Colors.red,
                         fontSize: 12,
                       ),
                     ),
                   ],
                 ),
                const SizedBox(height: 4),
                // Primary data display (live power or data 1)
                Text(
                  livePower ? 'Live power : $data1' : 'Data 1 : $data1',
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
                // Secondary data display (today energy or data 2)
                Text(
                  livePower ? 'today energy: $data2' : 'Data 2 : $data2',
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          // Navigation arrow
          const Icon(Icons.chevron_right, color: Colors.grey),
        ],
      ),
    );
  }

  // Builds bottom grid of feature shortcuts with icons and labels
  Widget _buildBottomGrid() {
    // Grid item configuration - each item has an icon and label
    final gridItems = [
      {'icon': 'page2asset/chart_490605.png', 'label': 'Analysis Pro'},
      {'icon': 'page2asset/generator_8789846 (1).png', 'label': 'G. Generator'},
      {'icon': 'page2asset/charge_7345374 1.png', 'label': 'Plant Summery'},
      {'icon': 'page2asset/fire_3900509 1.png', 'label': 'Natural Gas'},
      {'icon': 'page2asset/generator_8789846 (1).png', 'label': 'D. Generator'},
      {'icon': 'page2asset/faucet_1078798.png', 'label': 'Water Process'},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 8,
        crossAxisSpacing: 8,
        childAspectRatio: 2.5,
      ),
      itemCount: gridItems.length,
      itemBuilder: (context, index) {
        final item = gridItems[index];
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha((0.05 * 255).round()),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () {},
              borderRadius: BorderRadius.circular(12),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    Image.asset(
                      item['icon']!,
                      width: 32,
                      height: 32,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: Colors.grey[300],
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Icon(Icons.analytics, size: 20),
                        );
                      },
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        item['label']!,
                        style: const TextStyle(
                          color: Colors.black87,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}