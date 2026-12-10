import 'package:flutter/material.dart';

import '../data/mock_help_repository.dart';
import '../models/help_request.dart';
import 'help_detail_screen.dart';

class HelpCreateScreen extends StatefulWidget {
  const HelpCreateScreen({super.key, required this.repository});

  final MockHelpRepository repository;

  @override
  State<HelpCreateScreen> createState() => _HelpCreateScreenState();
}

class _HelpCreateScreenState extends State<HelpCreateScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _radiusController = TextEditingController(text: '2.0');

  String _category = helpCategories.first;
  String? _error;
  bool _saving = false;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _radiusController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() {
      _error = null;
      _saving = true;
    });

    if (!(_formKey.currentState?.validate() ?? false)) {
      setState(() => _saving = false);
      return;
    }

    try {
      final radius = double.parse(_radiusController.text.trim());
      final created = widget.repository.create(
        title: _titleController.text,
        description: _descriptionController.text,
        category: _category,
        radiusKm: radius,
      );
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(
          builder: (_) => HelpDetailScreen(
            repository: widget.repository,
            requestId: created.id,
          ),
        ),
      );
    } on ArgumentError catch (e) {
      setState(() {
        _error = e.message?.toString() ?? '입력을 확인해 주세요.';
        _saving = false;
      });
    } catch (_) {
      setState(() {
        _error = '저장에 실패했습니다. 다시 시도해 주세요.';
        _saving = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('도움 요청 작성')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
          children: [
            Text(
              '지갑 연결 없이 로컬에만 저장됩니다.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Theme.of(context)
                        .colorScheme
                        .onSurface
                        .withValues(alpha: 0.65),
                  ),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _titleController,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: '제목',
                hintText: '예: 장바구니 들어주기',
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return '제목을 입력해 주세요.';
                }
                return null;
              },
            ),
            const SizedBox(height: 14),
            DropdownMenu<String>(
              initialSelection: _category,
              label: const Text('카테고리'),
              expandedInsets: EdgeInsets.zero,
              dropdownMenuEntries: [
                for (final category in helpCategories)
                  DropdownMenuEntry(value: category, label: category),
              ],
              onSelected: (value) {
                if (value == null) return;
                setState(() => _category = value);
              },
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _radiusController,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(
                labelText: '반경 (km)',
                hintText: '0.1 ~ 50',
              ),
              validator: (value) {
                final parsed = double.tryParse(value?.trim() ?? '');
                if (parsed == null) return '숫자를 입력해 주세요.';
                if (parsed < 0.1 || parsed > 50) {
                  return '0.1km~50km 사이로 입력해 주세요.';
                }
                return null;
              },
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _descriptionController,
              minLines: 4,
              maxLines: 8,
              decoration: const InputDecoration(
                labelText: '설명',
                hintText: '필요한 도움과 대략적인 시간·장소를 적어 주세요.',
                alignLabelWithHint: true,
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return '설명을 입력해 주세요.';
                }
                return null;
              },
            ),
            if (_error != null) ...[
              const SizedBox(height: 12),
              Text(
                _error!,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ],
            const SizedBox(height: 20),
            FilledButton(
              onPressed: _saving ? null : _submit,
              child: Text(_saving ? '저장 중…' : '게시하기'),
            ),
          ],
        ),
      ),
    );
  }
}
