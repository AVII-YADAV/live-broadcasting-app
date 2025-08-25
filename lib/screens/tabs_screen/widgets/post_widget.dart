import 'package:flutter/material.dart';
import 'package:live_broadcasting_app/screens/tabs_screen/model/user_model.dart';

class PostWidget extends StatelessWidget {
  const PostWidget({
    super.key,
    required this.post,
  });

  final Post post;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Top Row: Profile
        Row(
          children: [
            CircleAvatar(
              backgroundImage: NetworkImage(
                post.profileImage,
              ),
              radius: 20,
            ),
            const SizedBox(width: 10),
            Text(
              post.name,
              style: const TextStyle(
                color: Color(0xFFD8C58F),
                fontWeight: FontWeight.bold,
              ),
            ),
            const Spacer(),
            Text(
              post.country,
              style: const TextStyle(color: Colors.white),
            ),
          ],
        ),
        const SizedBox(height: 10),
    
        // Post Image
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Image.network(
            post.postImage,
            height: 200,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(height: 6),
    
        // Hashtag
        Text(
          post.hashtag,
          style: const TextStyle(color: Colors.white70),
        ),
        const SizedBox(height: 10),
    
        // Bottom Row: Share Icon and Time
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.share,
                  color: Colors.white,
                  size: 20,
                ),
                if (post.shareCount > 0) ...[
                  const SizedBox(width: 4),
                  Text(
                    post.shareCount.toString(),
                    style: const TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ],
              ],
            ),
            Text(
              post.timeAgo,
              style: const TextStyle(color: Colors.white70),
            ),
          ],
        ),
        const SizedBox(height: 16),
        const Divider(color: Colors.white24),
        const SizedBox(height: 16),
      ],
    );
  }
}
