import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/word.dart';
import '../providers/progress_provider.dart';

class WordDetailScreen extends ConsumerWidget {
  final Word word;
  const WordDetailScreen({super.key, required this.word});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isLearned = ref.watch(progressProvider).contains(word.id);

    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            icon: Icon(
              isLearned ? Icons.check_circle : Icons.check_circle_outline,
              color: isLearned ? Colors.green : null,
            ),
            onPressed: () {
              ref.read(progressProvider.notifier).markAsLearned(word.id);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Marked "${word.word}" as learned!'),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        word.word,
                        style: Theme.of(context).textTheme.displaySmall?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: Theme.of(context).colorScheme.onSurface,
                            ),
                      ),
                      Text(
                        word.pronunciation,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontStyle: FontStyle.italic,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                      ),
                    ],
                  ),
                ),
                IconButton.filledTonal(
                  onPressed: () {
                    // Placeholder for audio
                  },
                  icon: const Icon(Icons.volume_up),
                ),
              ],
            ),
            const SizedBox(height: 32),
            _DetailSection(
              title: 'Meaning',
              content: word.simpleMeaning,
              icon: Icons.lightbulb_outline,
            ),
            const SizedBox(height: 24),
            _DetailSection(
              title: 'AI Insight',
              content: word.advancedMeaning,
              icon: Icons.auto_awesome_outlined,
              isAi: true,
            ),
            const SizedBox(height: 24),
            _DetailSection(
              title: 'In a sentence',
              content: '\"${word.exampleSentence}\"',
              icon: Icons.format_quote_outlined,
            ),
            const SizedBox(height: 32),
            if (word.synonyms.isNotEmpty) ...[
              Text(
                'Synonyms',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.1,
                    ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: word.synonyms
                    .map((s) => Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.secondaryContainer,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            s,
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.onSecondaryContainer,
                            ),
                          ),
                        ))
                    .toList(),
              ),
            ],
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton.icon(
                onPressed: () {
                  // Practice Logic
                },
                icon: const Icon(Icons.psychology_outlined),
                label: const Text('Practice this word'),
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DetailSection extends StatelessWidget {
  final String title;
  final String content;
  final IconData icon;
  final bool isAi;

  const _DetailSection({
    required this.title,
    required this.content,
    required this.icon,
    this.isAi = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isAi
            ? Theme.of(context).colorScheme.primaryContainer.withOpacity(0.2)
            : Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.3),
        borderRadius: BorderRadius.circular(20),
        border: isAi
            ? Border.all(
                color: Theme.of(context).colorScheme.primary.withOpacity(0.2))
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: Theme.of(context).colorScheme.primary),
              const SizedBox(width: 8),
              Text(
                title.toUpperCase(),
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.1,
                      color: Theme.of(context).colorScheme.primary,
                    ),
              ),
              if (isAi) ...[
                const Spacer(),
                const Text(
                  'AI',
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    opacity: 0.5,
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 12),
          Text(
            content,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  height: 1.5,
                  color: Theme.of(context).colorScheme.onSurface,
                ),
          ),
        ],
      ),
    );
  }
}