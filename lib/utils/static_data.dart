import '../models/service.dart';
import '../models/portfolio_item.dart';

class StaticData {
  static List<String> bannerImages = [
    'https://images.unsplash.com/photo-1460925895917-afdab827c52f?w=800',
    'https://images.unsplash.com/photo-1552664730-d307ca884978?w=800',
    'https://images.unsplash.com/photo-1557804506-669a67965ba0?w=800',
  ];

  static List<Service> services = [
    Service(
      id: '1',
      title: 'Digital Marketing Strategy',
      shortDescription: 'Comprehensive digital marketing strategies tailored to your business goals.',
      fullDescription: 'Our digital marketing strategies are designed to maximize your online presence and drive meaningful engagement with your target audience. We analyze market trends, competitor landscapes, and consumer behavior to create data-driven strategies that deliver results.',
      icon: 'https://images.unsplash.com/photo-1611224923853-80b023f02d71?w=400',
      mediaGallery: [
        'https://images.unsplash.com/photo-1611224923853-80b023f02d71?w=800',
        'https://images.unsplash.com/photo-1460925895917-afdab827c52f?w=800',
      ],
      keyBenefits: [
        'Increased brand visibility',
        'Higher conversion rates',
        'Targeted audience reach',
        'ROI optimization',
        'Data-driven insights'
      ],
    ),
    Service(
      id: '2',
      title: 'Social Media Management',
      shortDescription: 'Professional social media management to boost your online presence.',
      fullDescription: 'Our social media management services help you build a strong online community and engage with your audience across all major platforms. We create compelling content, manage your social media presence, and drive meaningful interactions.',
      icon: 'https://images.unsplash.com/photo-1611162617474-5b21e879e113?w=400',
      mediaGallery: [
        'https://images.unsplash.com/photo-1611162617474-5b21e879e113?w=800',
        'https://images.unsplash.com/photo-1432888622747-4eb9a8efeb07?w=800',
      ],
      keyBenefits: [
        'Consistent brand voice',
        'Increased engagement',
        'Community building',
        'Content strategy',
        'Performance tracking'
      ],
    ),
    Service(
      id: '3',
      title: 'Web Development',
      shortDescription: 'Custom web development solutions for modern businesses.',
      fullDescription: 'We create stunning, responsive websites that not only look great but also perform exceptionally. Our web development services combine cutting-edge technology with user-centric design to deliver websites that drive results.',
      icon: 'https://images.unsplash.com/photo-1547658719-da2b51169166?w=400',
      mediaGallery: [
        'https://images.unsplash.com/photo-1547658719-da2b51169166?w=800',
        'https://images.unsplash.com/photo-1498050108023-c5249f4df085?w=800',
      ],
      keyBenefits: [
        'Responsive design',
        'SEO optimization',
        'Fast loading speed',
        'Mobile-first approach',
        'Security features'
      ],
    ),
    Service(
      id: '4',
      title: 'Brand Identity Design',
      shortDescription: 'Creative brand identity solutions that make your business stand out.',
      fullDescription: 'Our brand identity design services help you create a memorable and distinctive brand that resonates with your target audience. We develop comprehensive brand guidelines, logos, and visual elements that tell your story.',
      icon: 'https://images.unsplash.com/photo-1561070791-2526d30994b5?w=400',
      mediaGallery: [
        'https://images.unsplash.com/photo-1561070791-2526d30994b5?w=800',
        'https://images.unsplash.com/photo-1572044162444-ad60f128bdea?w=800',
      ],
      keyBenefits: [
        'Unique brand identity',
        'Professional logo design',
        'Brand guidelines',
        'Visual consistency',
        'Market differentiation'
      ],
    ),
    Service(
      id: '5',
      title: 'Content Creation',
      shortDescription: 'Engaging content that connects with your audience and drives action.',
      fullDescription: 'Our content creation services focus on producing high-quality, engaging content that tells your brand story and connects with your audience. From blog posts to video content, we create materials that drive engagement and conversions.',
      icon: 'https://images.unsplash.com/photo-1455390582262-044cdead277a?w=400',
      mediaGallery: [
        'https://images.unsplash.com/photo-1455390582262-044cdead277a?w=800',
        'https://images.unsplash.com/photo-1586953208448-b95a79798f07?w=800',
      ],
      keyBenefits: [
        'SEO-optimized content',
        'Engaging storytelling',
        'Multi-format content',
        'Brand voice consistency',
        'Audience engagement'
      ],
    ),
    Service(
      id: '6',
      title: 'SEO Optimization',
      shortDescription: 'Improve your search engine rankings and drive organic traffic.',
      fullDescription: 'Our SEO optimization services help your business rank higher in search engine results, driving more organic traffic to your website. We use proven strategies and techniques to improve your online visibility.',
      icon: 'https://images.unsplash.com/photo-1432888622747-4eb9a8efeb07?w=400',
      mediaGallery: [
        'https://images.unsplash.com/photo-1432888622747-4eb9a8efeb07?w=800',
        'https://images.unsplash.com/photo-1553830591-42e4fd7035ec?w=800',
      ],
      keyBenefits: [
        'Higher search rankings',
        'Increased organic traffic',
        'Better user experience',
        'Local SEO optimization',
        'Analytics and reporting'
      ],
    ),
    Service(
      id: '7',
      title: 'Video Editing',
      shortDescription: 'Professional video editing services to bring your stories to life.',
      fullDescription: 'Our video editing services transform raw footage into compelling visual narratives. We specialize in creating engaging videos for marketing campaigns, social media content, corporate presentations, and brand storytelling that captivate your audience and drive results.',
      icon: 'https://images.unsplash.com/photo-1574717024653-61fd2cf4d44d?w=400',
      mediaGallery: [
        'https://images.unsplash.com/photo-1574717024653-61fd2cf4d44d?w=800',
        'https://images.unsplash.com/photo-1551818255-e6e10975cd17?w=800',
      ],
      keyBenefits: [
        'Professional video production',
        'Motion graphics integration',
        'Color correction & grading',
        'Audio enhancement',
        'Multi-platform optimization'
      ],
    ),
    Service(
      id: '8',
      title: 'Graphic Designing',
      shortDescription: 'Creative graphic design solutions that communicate your brand message effectively.',
      fullDescription: 'Our graphic design services create visually stunning designs that communicate your brand message with impact. From marketing materials to digital assets, we craft designs that not only look beautiful but also drive engagement and conversions.',
      icon: 'https://images.unsplash.com/photo-1626785774573-4b799315345d?w=400',
      mediaGallery: [
        'https://images.unsplash.com/photo-1626785774573-4b799315345d?w=800',
        'https://images.unsplash.com/photo-1609921212029-bb5a28e60960?w=800',
      ],
      keyBenefits: [
        'Custom design solutions',
        'Brand consistency',
        'Print & digital formats',
        'Creative conceptualization',
        'Fast turnaround time'
      ],
    ),
  ];

  static List<PortfolioItem> portfolioItems = [
    PortfolioItem(
      id: '1',
      title: 'E-commerce Platform Redesign',
      category: 'Web Development',
      clientName: 'TechCorp Solutions',
      industry: 'Technology',
      beforeImage: 'https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?w=600',
      afterImage: 'https://images.unsplash.com/photo-1556742111-a301076d9d18?w=600',
      description: 'Complete redesign of e-commerce platform resulting in 150% increase in conversions.',
      mediaGallery: [
        'https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?w=800',
        'https://images.unsplash.com/photo-1556742111-a301076d9d18?w=800',
      ],
    ),
    PortfolioItem(
      id: '2',
      title: 'Social Media Campaign',
      category: 'Social Media',
      clientName: 'Fashion Forward',
      industry: 'Fashion',
      beforeImage: 'https://images.unsplash.com/photo-1611162617474-5b21e879e113?w=600',
      afterImage: 'https://images.unsplash.com/photo-1611162618071-b39a2ec055fb?w=600',
      description: 'Comprehensive social media strategy that increased engagement by 300%.',
      mediaGallery: [
        'https://images.unsplash.com/photo-1611162617474-5b21e879e113?w=800',
        'https://images.unsplash.com/photo-1611162618071-b39a2ec055fb?w=800',
      ],
    ),
    PortfolioItem(
      id: '3',
      title: 'Brand Identity Redesign',
      category: 'Branding',
      clientName: 'GreenLife Organics',
      industry: 'Food & Beverage',
      beforeImage: 'https://images.unsplash.com/photo-1561070791-2526d30994b5?w=600',
      afterImage: 'https://images.unsplash.com/photo-1572044162444-ad60f128bdea?w=600',
      description: 'Complete brand overhaul that modernized the company image and increased brand recognition.',
      mediaGallery: [
        'https://images.unsplash.com/photo-1561070791-2526d30994b5?w=800',
        'https://images.unsplash.com/photo-1572044162444-ad60f128bdea?w=800',
      ],
    ),
    PortfolioItem(
      id: '4',
      title: 'Mobile App Development',
      category: 'App Development',
      clientName: 'FitLife Pro',
      industry: 'Health & Fitness',
      beforeImage: 'https://images.unsplash.com/photo-1512941937669-90a1b58e7e9c?w=600',
      afterImage: 'https://images.unsplash.com/photo-1551650975-87deedd944c3?w=600',
      description: 'Cross-platform mobile app that revolutionized fitness tracking for our client.',
      mediaGallery: [
        'https://images.unsplash.com/photo-1512941937669-90a1b58e7e9c?w=800',
        'https://images.unsplash.com/photo-1551650975-87deedd944c3?w=800',
      ],
    ),
    PortfolioItem(
      id: '5',
      title: 'SEO Campaign',
      category: 'SEO',
      clientName: 'Local Dental Care',
      industry: 'Healthcare',
      beforeImage: 'https://images.unsplash.com/photo-1432888622747-4eb9a8efeb07?w=600',
      afterImage: 'https://images.unsplash.com/photo-1553830591-42e4fd7035ec?w=600',
      description: 'Local SEO optimization that increased website traffic by 250% and new patient bookings by 180%.',
      mediaGallery: [
        'https://images.unsplash.com/photo-1432888622747-4eb9a8efeb07?w=800',
        'https://images.unsplash.com/photo-1553830591-42e4fd7035ec?w=800',
      ],
    ),
    PortfolioItem(
      id: '6',
      title: 'Content Marketing Strategy',
      category: 'Content Marketing',
      clientName: 'EduTech Innovation',
      industry: 'Education',
      beforeImage: 'https://images.unsplash.com/photo-1455390582262-044cdead277a?w=600',
      afterImage: 'https://images.unsplash.com/photo-1586953208448-b95a79798f07?w=600',
      description: 'Comprehensive content strategy that established thought leadership and increased lead generation by 200%.',
      mediaGallery: [
        'https://images.unsplash.com/photo-1455390582262-044cdead277a?w=800',
        'https://images.unsplash.com/photo-1586953208448-b95a79798f07?w=800',
      ],
    ),
    PortfolioItem(
      id: '7',
      title: 'Corporate Video Production',
      category: 'Video Editing',
      clientName: 'InnovateTech Corp',
      industry: 'Technology',
      beforeImage: 'https://images.unsplash.com/photo-1574717024653-61fd2cf4d44d?w=600',
      afterImage: 'https://images.unsplash.com/photo-1551818255-e6e10975cd17?w=600',
      description: 'Professional corporate video series that increased brand awareness by 180% and improved customer engagement.',
      mediaGallery: [
        'https://images.unsplash.com/photo-1574717024653-61fd2cf4d44d?w=800',
        'https://images.unsplash.com/photo-1551818255-e6e10975cd17?w=800',
      ],
    ),
    PortfolioItem(
      id: '8',
      title: 'Marketing Collateral Design',
      category: 'Graphic Design',
      clientName: 'Luxury Lifestyle Brand',
      industry: 'Retail',
      beforeImage: 'https://images.unsplash.com/photo-1626785774573-4b799315345d?w=600',
      afterImage: 'https://images.unsplash.com/photo-1609921212029-bb5a28e60960?w=600',
      description: 'Complete marketing collateral redesign that elevated brand perception and increased sales by 120%.',
      mediaGallery: [
        'https://images.unsplash.com/photo-1626785774573-4b799315345d?w=800',
        'https://images.unsplash.com/photo-1609921212029-bb5a28e60960?w=800',
      ],
    ),
  ];

  static List<String> businessTypes = [
    'Technology',
    'Healthcare',
    'Education',
    'E-commerce',
    'Real Estate',
    'Food & Beverage',
    'Fashion',
    'Automotive',
    'Finance',
    'Entertainment',
    'Non-Profit',
    'Other',
  ];

  static List<String> budgetRanges = [
    'Under ₹10,000',
    '₹10,000 - ₹25,000',
    '₹25,000 - ₹50,000',
    '₹50,000 - ₹1,00,000',
    '₹1,00,000 - ₹2,50,000',
    'Above ₹2,50,000',
  ];

  static Set<String> getUniqueCategories() {
    return portfolioItems.map((item) => item.category).toSet();
  }

  static List<PortfolioItem> getPortfolioByCategory(String category) {
    if (category == 'All') {
      return portfolioItems;
    }
    return portfolioItems.where((item) => item.category == category).toList();
  }
}