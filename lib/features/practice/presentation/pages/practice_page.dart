import 'package:clinical_examination/core/widgets/planned_feature_view.dart';
import 'package:flutter/material.dart';

class PracticePage extends StatelessWidget {
  const PracticePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Practice & Assessment')),
      body: const PlannedFeatureView(
        icon: Icons.quiz_outlined,
        title: 'Active recall & OSCE practice',
        description:
            'Interactive practice and assessment modes will be added in '
            'Stages 4, 5 and 8, built on top of the local examination '
            'frameworks.',
        plannedCapabilities: [
          'Guided practice with step-by-step completion',
          'Recall mode to reconstruct examination sequences from memory',
          'Sequence ordering with explanations',
          'Knowledge quizzes and image-based questions',
          'Simulated OSCE stations with self-assessment rubrics',
        ],
      ),
    );
  }
}
