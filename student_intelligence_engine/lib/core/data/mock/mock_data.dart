import '../../models/models.dart';

class MockData {
  static const Student currentStudent = Student(
    id: 's1',
    name: 'Alex Developer',
    degree: 'B.S. Computer Science',
    college: 'Tech University',
    year: 'Junior',
    skills: ['Flutter', 'Dart', 'Python', 'Machine Learning'],
    interests: ['AI', 'Mobile Development', 'UI/UX'],
    careerGoals: ['Software Engineer', 'AI Researcher'],
  );

  static Idea sampleIdea = Idea(
    id: 'i1',
    title: 'AI-Powered Voice Deepfake Detection',
    problem: 'Detect synthetic voices during live calls to prevent scams.',
    targetUsers: 'Individuals, businesses, call centers',
    technologies: ['AI', 'Audio Classification', 'Deep Learning', 'Real-Time Processing'],
    features: ['Real-time analysis', 'Risk detection', 'Risk indicator', 'On-device inference'],
  );

  static RealityReport sampleReport = RealityReport(
    id: 'r1',
    idea: Idea(
      id: 'i1',
      title: 'AI-Powered Voice Deepfake Detection',
      problem: 'Detect synthetic voices during live calls to prevent scams.',
      targetUsers: 'Individuals, businesses, call centers',
      technologies: ['AI', 'Audio Classification', 'Deep Learning', 'Real-Time Processing'],
      features: ['Real-time analysis', 'Risk detection', 'Risk indicator', 'On-device inference'],
    ),
    status: 'PARTIAL OVERLAP',
    summary: 'Several existing solutions address voice deepfake detection. The strongest potential distinction is around real-time phone-call protection, on-device constraints, and user-facing risk communication.',
    overlaps: [
      OverlapCard(
        title: 'Real-time voice deepfake detection',
        severity: 'HIGH',
        explanation: 'Several startups and research groups are building this exact capability.',
        evidences: [
          Evidence(
            id: 'e1',
            type: 'Research Paper',
            title: 'Voice Deepfake Detection using CNNs',
            source: 'arXiv',
            relevance: 'HIGH',
            strength: 'Strong',
          ),
          Evidence(
            id: 'e2',
            type: 'Web Product',
            title: 'Example Detection Platform',
            source: 'ProductHunt',
            relevance: 'MEDIUM',
            strength: 'Moderate',
          ),
        ],
      ),
      OverlapCard(
        title: 'AI audio classification',
        severity: 'MEDIUM',
        explanation: 'A very common approach, but usually not optimized for low-latency live calls.',
        evidences: [],
      ),
    ],
    unknowns: [
      'How similar products perform during live phone calls.',
      'Which approaches can run efficiently on-device.',
      'How users interpret a live risk signal.',
      'Performance under noisy real-world conditions.',
    ],
    differentiations: [
      'Focus on real-time phone-call protection.',
      'Prioritize lightweight on-device inference.',
      'Make risk states understandable at a glance.',
      'Validate against realistic call conditions.',
    ],
    nextAction: 'Benchmark three existing approaches against realistic phone-call audio before choosing the model architecture.',
  );

  static const List<Opportunity> opportunities = [
    Opportunity(
      id: 'o1',
      title: 'Google Hackathon',
      organization: 'Google',
      type: 'Hackathon',
      location: 'Online',
      deadline: '18 Oct 2026',
      matchScore: 87,
      whyMatches: 'Matches your AI and Python skills, aligns with your interest in mobile tech.',
      skills: ['Python', 'AI', 'Cloud'],
      description: 'Build the next generation of AI tools using Google Cloud.',
    ),
    Opportunity(
      id: 'o2',
      title: 'AI Research Intern',
      organization: 'OpenAI',
      type: 'Internship',
      location: 'San Francisco (Hybrid)',
      deadline: '1 Nov 2026',
      matchScore: 92,
      whyMatches: 'Strong overlap with your Machine Learning background.',
      skills: ['Machine Learning', 'Python', 'Research'],
      description: 'Work with researchers to improve foundational models.',
    ),
    Opportunity(
      id: 'o3',
      title: 'Mobile Engineer (New Grad)',
      organization: 'Notion',
      type: 'Job',
      location: 'Remote',
      deadline: 'Rolling',
      matchScore: 85,
      whyMatches: 'Direct match for your Flutter and Dart expertise.',
      skills: ['Flutter', 'Dart', 'UI/UX'],
      description: 'Help build the next generation of Notion mobile apps.',
    ),
  ];

  static const List<ResearchPaper> researchPapers = [
    ResearchPaper(
      id: 'p1',
      title: 'Attention Is All You Need',
      authors: 'Vaswani et al.',
      year: '2017',
      domain: 'Deep Learning',
      relevance: 'High',
      keyInsight: 'Introduced the Transformer architecture.',
    ),
    ResearchPaper(
      id: 'p2',
      title: 'Deep Residual Learning for Image Recognition',
      authors: 'He et al.',
      year: '2015',
      domain: 'Computer Vision',
      relevance: 'Medium',
      keyInsight: 'Enabled training of very deep neural networks.',
    ),
  ];
}
