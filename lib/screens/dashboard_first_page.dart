import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:scube_app_task/widgets/weather_card.dart';

import 'dashboard_second_page.dart';

class DashboardFirstPage extends StatelessWidget {
  const DashboardFirstPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE8F1F8), // Light blue-grey background
      body: SafeArea(
        child: Column(
          children: [
            _buildAppBar(context),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(height: 8),
                    _buildTopNavigation(context),
                    const SizedBox(height: 8),
                    _buildSummaryGrid(),
                    const SizedBox(height: 8),
                    const WeatherCard(),
                    const SizedBox(height: 8),
                    _buildComparisonCard(),
                    const SizedBox(height: 8),
                    _buildSystemInfoSection(),
                    const SizedBox(height: 8),
                    _buildInverterDetailCard(),
                    const SizedBox(height: 8),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return Container(
      height: 60,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () => Navigator.of(context).pop(),
          ),
          const Text(
            '1st Page',
            style: TextStyle(
              color: Colors.black,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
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
    );
  }

  // Navigation button to go to second page
  Widget _buildTopNavigation(BuildContext context) {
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
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (context) => const DashboardSecondPage(),
              ),
            );
          },
          borderRadius: BorderRadius.circular(12),
          child: const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '2nd Page Navigate',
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

  // Power metrics grid showing key performance indicators
  Widget _buildSummaryGrid() {
    const gridItems = [
      {'icon': 'Live AC Power.png', 'value': '10000 kW', 'label': 'Live AC Power'},
      {'icon': 'Plant Generation.png', 'value': '82.58 %', 'label': 'Plant Generation'},
      {'icon': 'Live PR.png', 'value': '85.61 %', 'label': 'Live PR'},
      {'icon': 'Cumulative PR.png', 'value': '27.58 %', 'label': 'Cumulative PR'},
      {'icon': 'Return PV(Till Today).png', 'value': '10000 ৳', 'label': 'Return PV'},
      {'icon': 'Total Energy.png', 'value': '10000 kWh', 'label': 'Total Energy'},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 1.8,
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
                color: Colors.black.withAlpha((0.08 * 255).round()),
                blurRadius: 8,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'page1asset/${item['icon']!}',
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
                const SizedBox(width: 8),
                Expanded(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          item['value']!,
                          style: const TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.left,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item['label']!,
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 10,
                          ),
                          textAlign: TextAlign.left,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }



   // Comparison card showing yesterday vs today data
   Widget _buildComparisonCard() {
     return Container(
       width: double.infinity,
       padding: const EdgeInsets.all(16),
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
       child: Column(
         children: [
           // Header with column titles
            Column(
              children: [
                const Row(
                  children: [
                    Expanded(child: SizedBox()),
                    Text(
                      "Yesterday's Data",
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(width: 40),
                    Text(
                      "Today's Data",
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Container(
                  height: 1,
                  color: Colors.grey[300],
                ),
              ],
           ),
           const SizedBox(height: 12),
           
           // Performance comparison data
           _buildComparisonRow('AC Max Power', '1636.50 kW', '2121.88 kW'),
           const SizedBox(height: 8),
           _buildComparisonRow('Net Energy', '332.60 kWh', '273.65 kWh'),
           const SizedBox(height: 8),
           _buildComparisonRow('Specific Yield', '82.58 %', '85.61 %'),
           const SizedBox(height: 8),
           _buildComparisonRow('CO2 Savings', '2.51 Tones', '2.21 Tones'),
           const SizedBox(height: 8),
           _buildComparisonRow('Performance Ratio', '82.58 %', '85.61 %'),
         ],
       ),
     );
   }

  Widget _buildComparisonRow(String label, String yesterdayValue, String todayValue) {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: Text(
            label,
            style: const TextStyle(
              color: Colors.black87,
              fontSize: 14,
            ),
          ),
        ),
        const SizedBox(width: 20),
        Expanded(
          child: Text(
            yesterdayValue,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
            textAlign: TextAlign.right,
          ),
        ),
        const SizedBox(width: 20),
        Expanded(
          child: Text(
            todayValue,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
            textAlign: TextAlign.right,
          ),
        ),
      ],
    );
  }

  // System information section with PV module details and capacity specs
  Widget _buildSystemInfoSection() {
    return Column(
      children: [
        // PV Module info row
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          margin: const EdgeInsets.only(bottom: 8),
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
          child: Row(
            children: [
               Image.asset(
                 'page1asset/TotalNumoPVModule.png',
                 width: 20, 
                 height: 20, 
                 errorBuilder: (context, error, stackTrace) {
                   return const Icon(
                     Icons.solar_power,
                     size: 20,
                     color: Color(0xFF0091FF),
                   );
                 },
               ),
              const SizedBox(width: 8),
              const Expanded(
                child: Text(
                  'Total Num of PV Module : 6372 pcs. (585 Wp each)',
                  style: TextStyle(
                    fontSize: 12, 
                    color: Colors.black87,
                  ),
                ),
              ),
            ],
          ),
        ),
        
        // 2x2 grid for system specifications
        Row(
          children: [
            Expanded(
              child: _buildSystemInfoCard(
                'Total AC Capacity',
                '3000 KW',
                'totalaccapacity.png',
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _buildSystemInfoCard(
                'Total DC Capacity',
                '3.727 MWp',
                'TotalDCCapacity.png',
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
               child: _buildSystemInfoCard(
                 'Date of Commissioning',
                 '17/07/2024',
                 'Date_of_Commissioning.png',
               ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _buildSystemInfoCard(
                'Number of Inverter',
                '30',
                'NumberofInverter.png',
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSystemInfoCard(String label, String value, String iconName) {
    return Container(
      padding: const EdgeInsets.all(12),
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
      child: Row(
        children: [
          if (iconName.endsWith('.svg'))
            SvgPicture.asset(
              'page1asset/$iconName',
              width: 14, 
              height: 14, 
              colorFilter: const ColorFilter.mode(
                Color(0xFF0091FF),
                BlendMode.srcIn,
              ),
            )
          else
            Image.asset(
              'page1asset/$iconName',
              width: 14, 
              height: 14, 
              errorBuilder: (context, error, stackTrace) {
                return const Icon(
                  Icons.settings,
                  size: 14, 
                  color: Color(0xFF0091FF),
                );
              },
            ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 9, 
                    color: Colors.grey[600],
                  ),
                  textAlign: TextAlign.left,
                ),
                const SizedBox(height: 3), 
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 11, 
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                  textAlign: TextAlign.left,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Inverter performance detail card with energy metrics
  Widget _buildInverterDetailCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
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
      child: Column(
        children: [
           // Inverter header with ID and capacity
           Column(
             children: [
               Row(
                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
                 children: [
                   const Text(
                     'LT_01',
                     style: TextStyle(
                       fontSize: 14, 
                       fontWeight: FontWeight.bold,
                       color: Colors.black87,
                     ),
                   ),
                   Row(
                     children: [
                       Image.asset(
                         'page1asset/Asset15.png',
                         width: 14,
                         height: 14,
                         errorBuilder: (context, error, stackTrace) {
                           return const Icon(
                             Icons.power,
                             size: 14,
                             color: Color(0xFF0091FF),
                           );
                         },
                       ),
                       const SizedBox(width: 6),
                       const Text(
                         '495.505 kWp / 440 kW',
                         style: TextStyle(
                           fontSize: 10, 
                           fontWeight: FontWeight.w600,
                           color: Color(0xFF0091FF),
                         ),
                       ),
                     ],
                   ),
                 ],
               ),
               const SizedBox(height: 12),
               Container(
                 height: 1,
                 color: Colors.grey[300],
               ),
               const SizedBox(height: 12),
             ],
           ),
          
          // Energy metrics grid
          Row(
            children: [
              Expanded(
                child: _buildMetricCell('Lifetime Energy', '352.96 MWh', 'lifetimeenergy.png'),
              ),
              const SizedBox(width: 8), 
              Expanded(
                child: _buildMetricCell('Today Energy', '273.69 kWh', 'todayenergy.png'),
              ),
            ],
          ),
          const SizedBox(height: 8), 
          Row(
            children: [
              Expanded(
                child: _buildMetricCell('Prev. Meter Energy', '0.00 MWh', 'meterenergy.png'),
              ),
              const SizedBox(width: 8), 
              Expanded(
                child: _buildMetricCell('Live Power', '352.96 MWh', 'livepower.png'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMetricCell(String label, String value, String iconName) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F9FA),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Image.asset(
            'page1asset/$iconName',
            width: 24,
            height: 24,
            errorBuilder: (context, error, stackTrace) {
              return Icon(
                Icons.analytics,
                size: 24,
                color: Colors.grey[600],
              );
            },
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 10, 
                    color: Colors.grey[600],
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 12, 
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
