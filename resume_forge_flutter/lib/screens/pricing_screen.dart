import 'package:flutter/material.dart';

class PricingScreen extends StatelessWidget {
  const PricingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pricing Plans'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildPricingCard(
            context,
            'Free',
            '\$0',
            'Perfect for getting started',
            ['1 Resume', 'Standard Templates', 'Watermark on PDF'],
            false,
          ),
          const SizedBox(height: 16),
          _buildPricingCard(
            context,
            'Pro',
            '\$9.99',
            'Best for active job seekers',
            [
              'Unlimited Resumes',
              'All Premium Templates',
              'No Watermarks',
              'Priority Support'
            ],
            true,
          ),
          const SizedBox(height: 16),
          _buildPricingCard(
            context,
            'Team',
            '\$29.99',
            'For small agencies',
            [
              'Up to 5 Users',
              'Shared Assets',
              'Custom Branding',
              'Dedicated Manager'
            ],
            false,
          ),
        ],
      ),
    );
  }

  Widget _buildPricingCard(
    BuildContext context,
    String title,
    String price,
    String subtitle,
    List<String> features,
    bool isPopular,
  ) {
    return Card(
      elevation: isPopular ? 8 : 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: isPopular
            ? BorderSide(color: Theme.of(context).primaryColor, width: 2)
            : BorderSide.none,
      ),
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (isPopular)
              Align(
                alignment: Alignment.topRight,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: Theme.of(context).primaryColor,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    'POPULAR',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            Text(title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            Row(
              children: [
                Text(
                  price,
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const Text(' /mo'),
              ],
            ),
            const SizedBox(height: 16),
            Text(subtitle, style: Theme.of(context).textTheme.bodyMedium),
            const Divider(height: 32),
            ...features.map((feature) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      const Icon(Icons.check, size: 18, color: Colors.blue),
                      const SizedBox(width: 8),
                      Text(feature),
                    ],
                  ),
                )),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: isPopular
                  ? FilledButton(
                      onPressed: () => _showComingSoon(context),
                      child: const Text('Get Started'),
                    )
                  : OutlinedButton(
                      onPressed: () => _showComingSoon(context),
                      child: const Text('Choose Plan'),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  void _showComingSoon(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Payment setup is coming soon.')),
    );
  }
}
