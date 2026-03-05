import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:timeago/timeago.dart' as timeago;
import '../models/post_model.dart';
import '../services/app_state.dart';

class PostDetailScreen extends StatefulWidget {
  final Post post;
  const PostDetailScreen({super.key, required this.post});

  @override
  State<PostDetailScreen> createState() => _PostDetailScreenState();
}

class _PostDetailScreenState extends State<PostDetailScreen> {
  final TextEditingController _commentController = TextEditingController();

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final comments = state.getCommentsForPost(widget.post.id);

    return Scaffold(
      backgroundColor: const Color(0xFFF7F5F2),
      body: CustomScrollView(
        slivers: [
          _buildAppBar(context),
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (widget.post.imageUrl != null) _buildHeroImage(),
                _buildTypeAndUrgency(),
                _buildMainInfo(),
                _buildPersonDetails(),
                _buildContactSection(),
                _buildCommentsSection(comments),
                const SizedBox(height: 100),
              ],
            ),
          ),
        ],
      ),
      bottomSheet: _buildCommentInput(context, state),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return SliverAppBar(
      pinned: true,
      backgroundColor: Colors.white,
      foregroundColor: const Color(0xFF1A1A2E),
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_rounded),
        onPressed: () => Navigator.pop(context),
      ),
      title: Text(
        'Post Details',
        style: GoogleFonts.outfit(
            fontWeight: FontWeight.w700, color: const Color(0xFF1A1A2E)),
      ),
      actions: [
        if (!widget.post.isResolved)
          TextButton(
            onPressed: () {
              context.read<AppState>().markResolved(widget.post.id);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Marked as resolved!',
                      style: GoogleFonts.outfit()),
                  backgroundColor: const Color(0xFF16A34A),
                ),
              );
            },
            child: Text(
              'Mark Resolved',
              style: GoogleFonts.outfit(
                  color: const Color(0xFF16A34A), fontWeight: FontWeight.w600),
            ),
          ),
      ],
    );
  }

  Widget _buildHeroImage() {
    return Image.network(
      widget.post.imageUrl!,
      width: double.infinity,
      height: 240,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => Container(
        height: 240,
        color: Colors.grey.shade100,
        child: const Icon(Icons.image_not_supported_rounded,
            size: 60, color: Colors.grey),
      ),
    );
  }

  Widget _buildTypeAndUrgency() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: widget.post.type.color,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(widget.post.type.icon, color: Colors.white, size: 14),
                const SizedBox(width: 6),
                Text(
                  widget.post.type.label,
                  style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 13),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          if (!widget.post.isResolved)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: widget.post.urgency.color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: widget.post.urgency.color, width: 1),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.warning_amber_rounded,
                      color: widget.post.urgency.color, size: 14),
                  const SizedBox(width: 4),
                  Text(
                    '${widget.post.urgency.label} URGENCY',
                    style: GoogleFonts.outfit(
                      color: widget.post.urgency.color,
                      fontWeight: FontWeight.w700,
                      fontSize: 11,
                      letterSpacing: 0.5,
                    ),
                  ),
                ],
              ),
            ),
          const Spacer(),
          if (widget.post.isVerified)
            const Icon(Icons.verified_rounded,
                color: Color(0xFF16A34A), size: 22),
        ],
      ),
    );
  }

  Widget _buildMainInfo() {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.post.title,
            style: GoogleFonts.outfit(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: const Color(0xFF1A1A2E),
              height: 1.3,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            widget.post.description,
            style: GoogleFonts.outfit(
              fontSize: 15,
              color: Colors.grey.shade700,
              height: 1.6,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _InfoChip(
                  icon: Icons.location_on_rounded,
                  label: widget.post.location,
                  color: const Color(0xFFE8472A)),
              const SizedBox(width: 16),
              _InfoChip(
                  icon: Icons.access_time_rounded,
                  label: timeago.format(widget.post.createdAt),
                  color: Colors.grey.shade500),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _InfoChip(
                  icon: Icons.person_rounded,
                  label: 'Posted by ${widget.post.authorName}',
                  color: Colors.grey.shade600),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPersonDetails() {
    if (widget.post.type == PostType.missing &&
        widget.post.personName != null) {
      return _buildMissingPersonDetails();
    } else if (widget.post.type == PostType.assistance) {
      return _buildAssistanceDetails();
    }
    return const SizedBox.shrink();
  }

  Widget _buildMissingPersonDetails() {
    return Container(
      margin: const EdgeInsets.only(top: 12),
      color: Colors.white,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Person Information',
            style: GoogleFonts.outfit(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF1A1A2E)),
          ),
          const SizedBox(height: 14),
          _DetailRow(label: 'Full Name', value: widget.post.personName ?? '-'),
          if (widget.post.personAge != null)
            _DetailRow(
                label: 'Age', value: '${widget.post.personAge} years old'),
          if (widget.post.lastSeenDate != null)
            _DetailRow(
                label: 'Last Seen', value: widget.post.lastSeenDate ?? '-'),
          if (widget.post.lastSeenLocation != null)
            _DetailRow(
                label: 'Last Location',
                value: widget.post.lastSeenLocation ?? '-'),
          if (widget.post.physicalDescription != null) ...[
            const SizedBox(height: 8),
            Text(
              'Physical Description',
              style: GoogleFonts.outfit(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Colors.grey.shade700,
              ),
            ),
            const SizedBox(height: 6),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF5F5),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: const Color(0xFFE8472A).withOpacity(0.2)),
              ),
              child: Text(
                widget.post.physicalDescription!,
                style: GoogleFonts.outfit(
                    fontSize: 14, color: const Color(0xFF1A1A2E), height: 1.5),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildAssistanceDetails() {
    return Container(
      margin: const EdgeInsets.only(top: 12),
      color: Colors.white,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Assistance Needed',
            style: GoogleFonts.outfit(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF1A1A2E)),
          ),
          const SizedBox(height: 14),
          if (widget.post.assistanceCategory != null)
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFF2563EB).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(widget.post.assistanceCategory!.icon,
                      color: const Color(0xFF2563EB), size: 20),
                ),
                const SizedBox(width: 12),
                Text(
                  widget.post.assistanceCategory!.label,
                  style: GoogleFonts.outfit(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF2563EB)),
                ),
              ],
            ),
          if (widget.post.assistanceNeeds != null) ...[
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFF0F4FF),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                    color: const Color(0xFF2563EB).withOpacity(0.2)),
              ),
              child: Text(
                widget.post.assistanceNeeds!,
                style: GoogleFonts.outfit(
                    fontSize: 14,
                    color: const Color(0xFF1A1A2E),
                    height: 1.5),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildContactSection() {
    if (widget.post.contactPhone == null) return const SizedBox.shrink();

    return Container(
      margin: const EdgeInsets.only(top: 12),
      color: Colors.white,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Contact',
            style: GoogleFonts.outfit(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF1A1A2E)),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: _ContactButton(
                  icon: Icons.phone_rounded,
                  label: 'Call',
                  subtitle: widget.post.contactPhone!,
                  color: const Color(0xFF16A34A),
                  onTap: () {},
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _ContactButton(
                  icon: Icons.message_rounded,
                  label: 'WhatsApp',
                  subtitle: 'Send message',
                  color: const Color(0xFF25D366),
                  onTap: () {},
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () {
                context.read<AppState>().incrementShare(widget.post.id);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Shared successfully!',
                        style: GoogleFonts.outfit()),
                    backgroundColor: const Color(0xFF2563EB),
                  ),
                );
              },
              icon: const Icon(Icons.share_rounded),
              label: Text('Share this post',
                  style: GoogleFonts.outfit(fontWeight: FontWeight.w600)),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 12),
                foregroundColor: const Color(0xFF2563EB),
                side: const BorderSide(color: Color(0xFF2563EB)),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCommentsSection(List<Comment> comments) {
    return Container(
      margin: const EdgeInsets.only(top: 12),
      color: Colors.white,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Community Updates (${comments.length})',
            style: GoogleFonts.outfit(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF1A1A2E)),
          ),
          const SizedBox(height: 14),
          if (comments.isEmpty)
            Center(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Text(
                  'No updates yet. Be the first to share information!',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.outfit(
                      color: Colors.grey.shade400, fontSize: 13),
                ),
              ),
            ),
          ...comments.map((c) => _CommentItem(comment: c)),
        ],
      ),
    );
  }

  Widget _buildCommentInput(BuildContext context, AppState state) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.fromLTRB(
          16, 12, 16, MediaQuery.of(context).viewInsets.bottom + 12),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _commentController,
              decoration: InputDecoration(
                hintText: 'Share a tip or update...',
                hintStyle:
                    GoogleFonts.outfit(color: Colors.grey.shade400, fontSize: 14),
                filled: true,
                fillColor: const Color(0xFFF7F5F2),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(24),
                  borderSide: BorderSide.none,
                ),
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              ),
            ),
          ),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: () {
              if (_commentController.text.trim().isNotEmpty) {
                state.addComment(Comment(
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  postId: widget.post.id,
                  authorName: 'You',
                  authorAvatar: 'Y',
                  content: _commentController.text.trim(),
                  createdAt: DateTime.now(),
                ));
                _commentController.clear();
                FocusScope.of(context).unfocus();
              }
            },
            child: Container(
              width: 44,
              height: 44,
              decoration: const BoxDecoration(
                color: Color(0xFFE8472A),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.send_rounded, color: Colors.white, size: 18),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _InfoChip(
      {required this.icon, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: color),
        const SizedBox(width: 4),
        Text(label,
            style: GoogleFonts.outfit(fontSize: 13, color: color),
            overflow: TextOverflow.ellipsis),
      ],
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: GoogleFonts.outfit(
                  fontSize: 13,
                  color: Colors.grey.shade500,
                  fontWeight: FontWeight.w500),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: GoogleFonts.outfit(
                  fontSize: 13,
                  color: const Color(0xFF1A1A2E),
                  fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}

class _ContactButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const _ContactButton({
    required this.icon,
    required this.label,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Row(
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: GoogleFonts.outfit(
                        fontWeight: FontWeight.w700, color: color, fontSize: 14)),
                Text(subtitle,
                    style: GoogleFonts.outfit(
                        fontSize: 11, color: Colors.grey.shade600)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _CommentItem extends StatelessWidget {
  final Comment comment;

  const _CommentItem({required this.comment});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: comment.isOfficial
            ? const Color(0xFFF0F4FF)
            : const Color(0xFFF7F5F2),
        borderRadius: BorderRadius.circular(12),
        border: comment.isOfficial
            ? Border.all(color: const Color(0xFF2563EB).withOpacity(0.2))
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 14,
                backgroundColor: comment.isOfficial
                    ? const Color(0xFF2563EB)
                    : const Color(0xFFE8472A).withOpacity(0.2),
                child: Text(
                  comment.authorAvatar,
                  style: GoogleFonts.outfit(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: comment.isOfficial
                        ? Colors.white
                        : const Color(0xFFE8472A),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          comment.authorName,
                          style: GoogleFonts.outfit(
                            fontWeight: FontWeight.w700,
                            fontSize: 13,
                            color: const Color(0xFF1A1A2E),
                          ),
                        ),
                        if (comment.isOfficial) ...[
                          const SizedBox(width: 5),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: const Color(0xFF2563EB),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              'OFFICIAL',
                              style: GoogleFonts.outfit(
                                  color: Colors.white,
                                  fontSize: 9,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.5),
                            ),
                          ),
                        ],
                      ],
                    ),
                    Text(
                      timeago.format(comment.createdAt),
                      style: GoogleFonts.outfit(
                          fontSize: 11, color: Colors.grey.shade400),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            comment.content,
            style: GoogleFonts.outfit(
                fontSize: 13,
                color: const Color(0xFF1A1A2E),
                height: 1.5),
          ),
        ],
      ),
    );
  }
}
