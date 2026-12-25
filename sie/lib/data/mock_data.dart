import '../models/student_profile.dart';
import '../models/opportunity.dart';
import '../models/research_paper.dart';
import '../models/startup.dart';
import '../models/focus_area.dart';
import '../models/schedule_item.dart';
import '../models/skill_gap.dart';

class MockData {
  static final List<SkillGap> skillGaps = [
    SkillGap(
      roleName: 'AI Engineer',
      skills: {
        'Python': 0.90,
        'Problem Solving': 0.85,
        'Machine Learning': 0.75,
        'Research & Paper Reading': 0.70,
        'Deep Learning': 0.60,
        'Cloud (AWS/GCP)': 0.50,
        'Model Deployment': 0.40,
        'System Design': 0.35,
      },
    ),
    SkillGap(
      roleName: 'Security Engineer',
      skills: {
        'Python': 0.80,
        'Network Security': 0.60,
        'Cryptography': 0.50,
        'Penetration Testing': 0.30,
      },
    ),
    SkillGap(
      roleName: 'Researcher',
      skills: {
        'Research & Paper Reading': 0.95,
        'Python': 0.90,
        'Math & Statistics': 0.70,
        'Experiment Design': 0.60,
      },
    ),
  ];
  static final StudentProfile currentProfile = StudentProfile(
    id: 'user_123',
    name: 'Sivarathinam',
    avatarUrl: 'https://ui-avatars.com/api/?name=Sivarathinam&background=random',
    academicYear: '2nd Year CSE',
    degree: 'B.Tech Computer Science',
    college: 'Engineering Institute',
    cgpa: 8.4,
    projectsCount: 6,
    hackathonsCount: 2,
    certificationsCount: 4,
    interests: [
      'AI',
      'Cybersecurity',
      'Computer Vision',
      'Startups',
      'Product Development'
    ],
    overallMatch: 0.87,
  );

  static final List<Opportunity> topOpportunities = [
    Opportunity(
      id: 'opp_1',
      title: 'AI Research Intern',
      organization: 'Google',
      location: 'Bengaluru, India',
      matchPercentage: 94,
      type: 'Internship',
    ),
    Opportunity(
      id: 'opp_2',
      title: 'Security Engineer Intern',
      organization: 'Microsoft',
      location: 'Remote',
      matchPercentage: 88,
      type: 'Internship',
    ),
    Opportunity(
      id: 'opp_3',
      title: 'GenAI Hackathon 2026',
      organization: 'Unstop',
      location: 'Online',
      matchPercentage: 82,
      type: 'Hackathon',
    ),
  ];

  static final List<FocusArea> focusAreas = [
    FocusArea(name: 'AI / ML', progress: 0.80),
    FocusArea(name: 'Cybersecurity', progress: 0.65),
    FocusArea(name: 'Research', progress: 0.55),
    FocusArea(name: 'Product Development', progress: 0.40),
  ];

  static final List<ScheduleItem> todaysPlan = [
    ScheduleItem(
      title: 'College Classes',
      timeRange: '8:30 AM - 4:30 PM',
      isCompleted: true,
    ),
    ScheduleItem(
      title: 'Gym - Strength Training',
      timeRange: '5:00 PM - 6:00 PM',
      isCompleted: false,
    ),
    ScheduleItem(
      title: 'Project Work',
      timeRange: '6:15 PM - 7:30 PM',
      isCompleted: false,
    ),
    ScheduleItem(
      title: 'Skill Learning (Python)',
      timeRange: '8:00 PM - 9:00 PM',
      isCompleted: false,
    ),
  ];

  static final List<ResearchPaper> researchPapers = [
    ResearchPaper(
      id: 'rp_1',
      title: 'Vision-Language Models for Real-World Applications',
      source: 'arXiv',
      year: '2024',
      tags: ['Computer Vision', 'Multimodal AI', 'LLMs'],
      relevanceScore: 92,
    ),
    ResearchPaper(
      id: 'rp_2',
      title: 'Adversarial Attacks in Deep Learning',
      source: 'IEEE',
      year: '2024',
      tags: ['Cybersecurity', 'Adversarial ML', 'Deep Learning'],
      relevanceScore: 85,
    ),
    ResearchPaper(
      id: 'rp_3',
      title: 'Efficient LLM Inference on Edge Devices',
      source: 'arXiv',
      year: '2024',
      tags: ['LLMs', 'Edge AI', 'Model Optimization'],
      relevanceScore: 84,
    ),
  ];

  static final List<Startup> startups = [
    Startup(
      id: 'st_1',
      companyName: 'OpenAI',
      industry: 'AI Research',
      location: 'San Francisco, CA',
      tags: ['LLMs', 'Research', 'Safety'],
    ),
    Startup(
      id: 'st_2',
      companyName: 'Anthropic',
      industry: 'AI Research',
      location: 'San Francisco, CA',
      tags: ['LLMs', 'Safety', 'Claude'],
    ),
    Startup(
      id: 'st_3',
      companyName: 'Perplexity',
      industry: 'Search',
      location: 'San Francisco, CA',
      tags: ['Search', 'AI', 'Productivity'],
    ),
  ];
}
