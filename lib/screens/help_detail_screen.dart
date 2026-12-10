import 'package:flutter/material.dart';

import '../data/mock_help_repository.dart';

class HelpDetailScreen extends StatelessWidget {
  const HelpDetailScreen({
    super.key,
    required this.repository,
    required this.requestId,
  });

  final MockHelpRepository repository;
  final String requestId;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: repository,
      builder: (context, _) {
        final request = repository.findById(requestId);
        if (request == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('도움 요청')),
            body: const Center(child: Text('요청을 찾을 수 없습니다.')),
          );
        }

        final scheme = Theme.of(context).colorScheme;
        return Scaffold(
          appBar: AppBar(title: const Text('요청 상세')),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
            children: [
              Text(
                request.category,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: scheme.primary,
                      fontWeight: FontWeight.w700,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                request.title,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: const Color(0xFF14201C),
                      height: 1.25,
                    ),
              ),
              const SizedBox(height: 12),
              Text(
                request.placeLabel,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: scheme.onSurface.withValues(alpha: 0.65),
                    ),
              ),
              const SizedBox(height: 4),
              Text(
                '반경 ${request.radiusKm}km · ${_formatWhen(request.createdAt)}',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: scheme.onSurface.withValues(alpha: 0.55),
                    ),
              ),
              const SizedBox(height: 20),
              Text(
                '설명',
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                request.description,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      height: 1.45,
                    ),
              ),
              const SizedBox(height: 28),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: scheme.primary.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '이 화면은 목 데이터입니다. 토큰·마이닝·지갑·온체인은 이번 범위에 없습니다.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: scheme.primary,
                      ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  static String _formatWhen(DateTime time) {
    final local = time.toLocal();
    final y = local.year.toString().padLeft(4, '0');
    final m = local.month.toString().padLeft(2, '0');
    final d = local.day.toString().padLeft(2, '0');
    final hh = local.hour.toString().padLeft(2, '0');
    final mm = local.minute.toString().padLeft(2, '0');
    return '$y-$m-$d $hh:$mm';
  }
}
