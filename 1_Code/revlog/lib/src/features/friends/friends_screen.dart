import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';
import '../../data/mock_repository.dart';
import '../../domain/models.dart';
import '../../shared/widgets/components.dart';

class FriendsScreen extends StatefulWidget {
  const FriendsScreen({super.key});

  @override
  State<FriendsScreen> createState() => _FriendsScreenState();
}

class _FriendsScreenState extends State<FriendsScreen> {
  final repo = MockRepository.instance;

  void _openAddSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _AddFriendSheet(
        suggestions: repo.friendSuggestions,
        sentIds: repo.sentRequests,
        myHandle: repo.dayFrame.handle,
        onRequest: (s) => setState(() => repo.sendRequest(s)),
      ),
    ).whenComplete(() => setState(() {}));
  }

  @override
  Widget build(BuildContext context) {
    // 친구 랭킹: 오늘 공부시간 내림차순.
    final friends = [...repo.friends]..sort((a, b) => b.todayMinutes.compareTo(a.todayMinutes));
    final requests = repo.friendRequests;
    final liveCount = friends.where((f) => f.isLive).length;

    return RevScaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        title: const Text('친구'),
        actions: [
          IconButton(onPressed: _openAddSheet, icon: const Icon(Icons.person_add_alt_1_rounded)),
        ],
      ),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.md, AppSpacing.lg, 96),
        children: [
          RevCard(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: 12),
            child: Row(children: [
              const LiveDot(),
              const SizedBox(width: 8),
              Text('친구 ${friends.length}명 · 지금 $liveCount명 공부 중', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: AppColors.ink)),
            ]),
          ),
          if (requests.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.xl),
            SectionHeader(title: '받은 친구 요청', subtitle: '${requests.length}건'),
            const SizedBox(height: AppSpacing.md),
            ...requests.map((r) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: _RequestRow(
                request: r,
                onAccept: () => setState(() => repo.acceptRequest(r)),
                onDecline: () => setState(() => repo.declineRequest(r)),
              ),
            )),
          ],
          const SizedBox(height: AppSpacing.lg),
          ElevatedButton.icon(
            onPressed: _openAddSheet,
            icon: const Icon(Icons.person_add_alt_1_rounded, size: 20),
            label: const Text('친구 추가'),
          ),
          const SizedBox(height: AppSpacing.xl),
          const SectionHeader(title: '친구 랭킹', subtitle: '오늘 공부시간 순'),
          const SizedBox(height: AppSpacing.md),
          ...List.generate(friends.length, (i) => Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: _FriendRow(friend: friends[i], rank: i + 1),
          )),
        ],
      ),
    );
  }
}

class _RequestRow extends StatelessWidget {
  const _RequestRow({required this.request, required this.onAccept, required this.onDecline});
  final FriendSuggestion request;
  final VoidCallback onAccept;
  final VoidCallback onDecline;

  @override
  Widget build(BuildContext context) {
    return RevCard(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: 10),
      child: Row(children: [
        RevAvatar(name: request.name, size: 38),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(request.name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: AppColors.ink)),
            Text('${request.reason} · 함께 아는 친구 ${request.mutualCount}', style: const TextStyle(fontSize: 11.5, color: AppColors.muted)),
          ]),
        ),
        GestureDetector(
          onTap: onDecline,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
            margin: const EdgeInsets.only(right: 6),
            decoration: BoxDecoration(color: AppColors.surface, borderRadius: AppRadius.chipBR, border: Border.all(color: AppColors.border)),
            child: const Text('거절', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: AppColors.muted)),
          ),
        ),
        GestureDetector(
          onTap: onAccept,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
            decoration: BoxDecoration(color: AppColors.primary, borderRadius: AppRadius.chipBR),
            child: const Text('수락', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: AppColors.white)),
          ),
        ),
      ]),
    );
  }
}

class _FriendRow extends StatelessWidget {
  const _FriendRow({required this.friend, required this.rank});
  final FriendStudyStatus friend;
  final int rank;

  @override
  Widget build(BuildContext context) {
    final rankColor = rank == 1 ? AppColors.gold : rank <= 3 ? AppColors.primary : AppColors.muted;
    return RevCard(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: 10),
      child: Row(children: [
        SizedBox(width: 22, child: Text('$rank', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w900, color: rankColor))),
        const SizedBox(width: 4),
        RevAvatar(name: friend.name, isLive: friend.isLive, size: 38),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(friend.name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: AppColors.ink)),
            Text(friend.isLive ? '${friend.currentSubject ?? '공부'} 공부 중' : friend.schoolClass, style: TextStyle(fontSize: 12, color: friend.isLive ? AppColors.success : AppColors.muted, fontWeight: friend.isLive ? FontWeight.w700 : FontWeight.w500)),
          ]),
        ),
        Text(_formatMinutes(friend.todayMinutes), style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w900, color: AppColors.ink)),
      ]),
    );
  }
}

class _AddFriendSheet extends StatefulWidget {
  const _AddFriendSheet({required this.suggestions, required this.sentIds, required this.myHandle, required this.onRequest});
  final List<FriendSuggestion> suggestions;
  final Set<String> sentIds;
  final String myHandle;
  final ValueChanged<FriendSuggestion> onRequest;

  @override
  State<_AddFriendSheet> createState() => _AddFriendSheetState();
}

class _AddFriendSheetState extends State<_AddFriendSheet> {
  final _searchCtrl = TextEditingController();

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final query = _searchCtrl.text.trim();
    final filtered = widget.suggestions.where((s) => query.isEmpty || s.name.contains(query) || s.handle.contains(query)).toList();
    return Container(
      decoration: const BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(26))),
      padding: EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.md, AppSpacing.lg, MediaQuery.of(context).viewInsets.bottom + AppSpacing.xl),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(child: Container(width: 38, height: 4, decoration: BoxDecoration(color: AppColors.border, borderRadius: BorderRadius.circular(2)))),
          const SizedBox(height: AppSpacing.lg),
          const Text('친구 추가', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900, color: AppColors.ink)),
          const SizedBox(height: AppSpacing.md),
          RevCard(
            color: AppColors.primarySoft,
            borderColor: AppColors.primaryBorder,
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: 12),
            child: Row(children: [
              const Icon(Icons.link_rounded, color: AppColors.primary, size: 18),
              const SizedBox(width: 8),
              Expanded(child: Text('내 초대코드  ${widget.myHandle}', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w800, color: AppColors.primary))),
              RevChip(label: '복사', color: AppColors.primary, textColor: AppColors.white, small: true),
            ]),
          ),
          const SizedBox(height: AppSpacing.md),
          TextField(
            controller: _searchCtrl,
            onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(prefixIcon: Icon(Icons.search_rounded, size: 20), hintText: '이름 또는 @아이디 검색'),
          ),
          const SizedBox(height: AppSpacing.lg),
          Text(query.isEmpty ? '추천 친구' : '검색 결과', style: Theme.of(context).textTheme.labelLarge),
          const SizedBox(height: AppSpacing.sm),
          if (filtered.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: AppSpacing.lg),
              child: Center(child: Text('일치하는 친구가 없어요. 초대코드를 공유해 보세요.', style: TextStyle(fontSize: 13, color: AppColors.muted))),
            )
          else
            ...filtered.map((s) {
              final sent = widget.sentIds.contains(s.id);
              return Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                child: Row(children: [
                  RevAvatar(name: s.name, size: 38),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(s.name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800, color: AppColors.ink)),
                    Text('${s.handle} · ${s.reason} · 함께 아는 친구 ${s.mutualCount}', style: const TextStyle(fontSize: 11.5, color: AppColors.muted)),
                  ])),
                  sent
                      ? const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 6),
                          child: Row(children: [Icon(Icons.schedule_rounded, size: 15, color: AppColors.muted), SizedBox(width: 3), Text('요청됨', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800, color: AppColors.muted))]),
                        )
                      : GestureDetector(
                          onTap: () => setState(() => widget.onRequest(s)),
                          child: RevChip(label: '추가', color: AppColors.primary, textColor: AppColors.white, icon: Icons.add_rounded),
                        ),
                ]),
              );
            }),
        ],
      ),
    );
  }
}

String _formatMinutes(int minutes) {
  final h = minutes ~/ 60;
  final m = minutes % 60;
  return h > 0 ? '${h}h ${m}m' : '${m}m';
}
