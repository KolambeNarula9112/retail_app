import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:retailopedia/configure/colors.dart';
import 'package:retailopedia/provider/details_provider.dart';
import 'package:retailopedia/views/screens/notifications_screen.dart';
import 'package:retailopedia/views/widgets/custom_app_bar.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColors.backgroundColor,
      appBar: CustomAppBar(
        height: 90,
        onNotificationTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const NotificationScreen()),
          );
        },
        onProfileTap: () {},
      ),
      body: SingleChildScrollView(
        child: Consumer<DetailsProvider>(
          builder: (context, value, child) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Row(
                        children: [
                          const Icon(Icons.arrow_back_ios_outlined, color: Colors.black),
                          const SizedBox(width: 10),
                          Text(
                            "Landmark Group",
                            style: Theme.of(context).textTheme.headlineLarge,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Image.network('https://placehold.co/600x400/png', fit: BoxFit.cover),
                  const SizedBox(height: 18),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 18),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.favorite, color: Colors.red),
                            const SizedBox(width: 5),
                            Text(
                              "5.1M likes",
                              style: Theme.of(context).textTheme.labelSmall,
                            ),
                          ],
                        ),
                        Text(
                          "1.2K shares",
                          style: Theme.of(context).textTheme.labelSmall,
                        ),
                        Text(
                          "1 Day ago",
                          style: Theme.of(context).textTheme.labelSmall,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 4),
                  Divider(color: Colors.grey.shade200),
                  buildSection(
                    context,
                    "About Landmark Group",
                    "The Landmark Group is a leading retail and hospitality conglomerate in the Middle East, Africa, and India. Founded in 1973, the Group has consistently redefined customer experiences with its diversified portfolio of brands, focusing on fashion, lifestyle, electronics, and hospitality. Landmark Group has grown from a single store into an international enterprise, catering to millions of customers worldwide.",
                  ),
                  buildSection(
                    context,
                    "History",
                    "The journey of Landmark Group began in Bahrain in 1973 when Micky Jagtiani opened a small store. With a vision to transform retail in the region, the Group expanded rapidly, entering new markets and launching innovative concepts. Over the decades, Landmark Group has become synonymous with trust, quality, and affordability, establishing itself as a household name in retail and hospitality. Today, it operates across 22 countries, boasting over 2,200 outlets.",
                  ),
                  buildSection(
                    context,
                    "Brands",
                    "Landmark Group’s extensive portfolio encompasses internationally recognized brands and homegrown labels that cater to diverse customer needs. Key brands include \nFashion: Splash, Lifestyle, Max, Shoexpress—delivering contemporary, value-driven fashion for men, women, and children. \nHome & Electronics: Home Centre—offering stylish and affordable furniture and home decor, and Emax—a leading electronics retailer. \nValue Retail: Centrepoint—a multi-brand family shopping destination, and Babyshop—specializing in children’s products.\nHospitality: Foodmark, which operates renowned dining concepts, and Fitness First, promoting health and wellness.",
                  ),
                  buildSection(
                    context,
                    "Retail Presence",
                    "With over 2,200 outlets spread across 22 countries, Landmark Group has cemented its presence in the retail landscape. Its stores are strategically located in high-traffic shopping malls and standalone locations, making it easily accessible to millions of customers. The Group’s robust retail network caters to a wide demographic, offering an extensive range of products and services.",
                  ),
                  buildSection(
                    context,
                    "Retail People",
                    "With over 2,200 outlets spread across 22 countries, Landmark Group has cemented its presence in the retail landscape. Its stores are strategically located in high-traffic shopping malls and standalone locations, making it easily accessible to millions of customers. The Group’s robust retail network caters to a wide demographic, offering an extensive range of products and services.",
                  ),
                  buildSection(
                    context,
                    "Technology and Innovation",
                    "Innovation is the cornerstone of Landmark Group’s operations. The Group embraces digital transformation by integrating advanced technologies like artificial intelligence, data analytics, and omnichannel retail solutions. By investing in e-commerce platforms, mobile apps, and in-store technology, Landmark Group provides a seamless and personalized shopping experience for customers.",
                  ),
                  buildSection(
                    context,
                    "CSR",
                    "Landmark Group is deeply committed to corporate social responsibility and sustainability. Its initiatives include:\nEnvironmental Sustainability: Implementing eco-friendly practices such as energy conservation, waste recycling, and carbon footprint reduction.\nCommunity Engagement: Partnering with local organizations to support education, healthcare, and disaster relief efforts.\nEthical Sourcing: Ensuring responsible procurement practices and promoting fair labor standards across its supply chain.",
                  ),
                  buildSection(
                    context,
                    "Marketing",
                    "Landmark Group’s marketing strategies are designed to foster meaningful customer relationships and enhance brand visibility. These include:\nEngaging advertising campaigns across digital, social, and traditional media.\nLoyalty programs like Shukran, offering exclusive benefits and personalized rewards.\nCollaborations with influencers and community ambassadors to amplify brand messaging.",
                  ),
                  buildSection(
                    context,
                    "Awards and Recognition",
                    "Landmark Group’s dedication to excellence has been recognized with numerous awards over the years. Some notable accolades include:\nRetailME Awards: Celebrating achievements in retail excellence.\nForbes Middle East’s Top 100 Companies: Recognizing its leadership in business and innovation.\nSuperbrands Awards: Honoring individual brands like Home Centre and Max for their exceptional market performance and customer loyalty.",
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildSection(BuildContext context, String title, String content) {
    return Padding(
      padding: const EdgeInsets.only(top: 28.0, left: 24, right: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 14)),
          const SizedBox(height: 5),
          Text(
            content,
            style: Theme.of(context).textTheme.displaySmall?.copyWith(color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }
}
