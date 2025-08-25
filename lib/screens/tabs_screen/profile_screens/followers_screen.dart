import 'package:flutter/material.dart';

class FollowersScreen extends StatefulWidget {
  const FollowersScreen({super.key});

  @override
  State<FollowersScreen> createState() => _FollowersScreenState();
}

class _FollowersScreenState extends State<FollowersScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Map<String, String>> allFollowers = [
    {
      'name': '@Micale clarke',
      'location': 'Indiapole, in , USA',
      'image': 'https://randomuser.me/api/portraits/men/1.jpg',
    },
    {
      'name': '@Miston Gasdumbe',
      'location': 'Indiapole, in , USA',
      'image': 'https://randomuser.me/api/portraits/men/2.jpg',
    },
    {
      'name': '@Helsinki nairobi',
      'location': 'Indiapole, in , USA',
      'image': 'https://randomuser.me/api/portraits/men/3.jpg',
    },
    {
      'name': '@Micale clarke',
      'location': 'Noida, interpole UK',
      'image': 'https://randomuser.me/api/portraits/men/4.jpg',
    },
  ];
  List<Map<String, String>> filteredFollowers = [];
  @override
  void initState() {
    super.initState();
    filteredFollowers = List.from(allFollowers);

    _searchController.addListener(() {
      final query = _searchController.text.toLowerCase();
      setState(() {
        filteredFollowers =
            allFollowers
                .where(
                  (follower) =>
                      follower['name']!.toLowerCase().contains(query) ||
                      follower['location']!.toLowerCase().contains(query),
                )
                .toList();
      });
    });
  }

  void removeFollower(int index) {
    final followerToRemove = filteredFollowers[index];
    setState(() {
      allFollowers.removeWhere((element) => element == followerToRemove);
      filteredFollowers.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        title: Text(
          'Followers',
          style: TextStyle(
            fontSize: 28,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              // Search Bar
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  color: Colors.grey[900],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.search, color: Colors.amber),
                    const SizedBox(width: 8),
                    Expanded(
                      child: TextField(
                        controller: _searchController,
                        style: const TextStyle(color: Colors.white),
                        decoration: const InputDecoration(
                          hintText: 'Search Followers...',
                          hintStyle: TextStyle(color: Colors.grey),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Followers List
              Expanded(
                child: ListView.builder(
                  itemCount: filteredFollowers.length,
                  itemBuilder: (context, index) {
                    final follower = filteredFollowers[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: Row(
                        children: [
                          CircleAvatar(
                            backgroundImage: NetworkImage(follower['image']!),
                            radius: 24,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  follower['name']!,
                                  style: const TextStyle(
                                    color: Colors.amber,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  follower['location']!,
                                  style: const TextStyle(color: Colors.white70),
                                ),
                              ],
                            ),
                          ),
                          TextButton(
                            onPressed: () => removeFollower(index),
                            style: TextButton.styleFrom(
                              backgroundColor: Colors.red,
                              foregroundColor: Colors.white,
                            ),
                            child: const Text("Remove"),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
