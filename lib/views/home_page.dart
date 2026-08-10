import 'package:flutter/material.dart';
import 'package:flutter_simple_blog/models/post_model.dart';
import 'package:flutter_simple_blog/viewmodels/home_viewmodel.dart';
import 'package:flutter_simple_blog/views/posts/edit_post_page.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<HomeViewmodel>(
      builder: (context, vm, child) => Column(
        children: [
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 12.0),
                child: Text(
                  'Posts',
                  style: Theme.of(context).textTheme.labelLarge,
                ),
              ),
              Spacer(),
              TextButton(
                onPressed: () {
                  vm.getAllPosts(forceRefresh: true);
                },
                child: Text('Refresh'),
              ),
            ],
          ),
          Expanded(child: PostsView(vm: vm)),
        ],
      ),
    );
  }
}

/// The PostsView is a class that will contain all of the posts from the
/// database.
class PostsView extends StatefulWidget {
  final HomeViewmodel vm;

  const PostsView({super.key, required this.vm});

  @override
  State<PostsView> createState() => _PostsViewState();
}

class _PostsViewState extends State<PostsView> {
  @override
  void initState() {
    /// https://medium.com/@wassimsakri/understanding-widgetsbinding-instance-addpostframecallback-in-flutter-86860d5266ff
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.vm.getAllPosts();
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.vm.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (widget.vm.posts.isEmpty) {
      return Text('There are no posts.');
    }

    return ListView.builder(
      itemCount: widget.vm.posts.length,
      itemBuilder: (context, index) {
        return PostItem(postModel: widget.vm.posts[index], vm: widget.vm);
      },
    );
  }
}

/// The PostItem is a class that represents a user post. The post consists of a
/// title headeing, an optional image, the content of the post, a like button
/// and a comment button. If the user currently logged in is the original
/// poster, then the post can be edited by that user. Otherwise, the current
/// user is only able to read and react the post.
class PostItem extends StatelessWidget {
  const PostItem({super.key, required this.postModel, required this.vm});

  final PostModel postModel;
  final HomeViewmodel vm;

  Widget createPostHeader(BuildContext context, String email) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: 24,
          height: 24,
          child: CircleAvatar(
            foregroundImage: AssetImage('assets/images/portrait.png'),
          ),
        ),
        SizedBox(width: 8),
        Text(email, style: Theme.of(context).textTheme.labelSmall),
      ],
    );
  }

  Widget createPostBody(BuildContext context, String title) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.bodyLarge!.copyWith(
            fontSize: 28,
            fontWeight: FontWeight(600),
          ),
        ),
        if (postModel.images != null && postModel.images!.isNotEmpty)
          SizedBox(
            height: 250,
            width: double.infinity,
            child: Image(image: NetworkImage(postModel.images![0].publicUrl)),
          ),
      ],
    );
  }

  Widget createPostActionsContainer(BuildContext context) {
    // Widget likeButton = createPostActions(() {}, Icons.thumb_up_outlined);
    Widget commentButton = createPostActions(null, Icons.chat_rounded);
    Widget editButton = createPostActions(
      () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => EditPostPage(post: postModel),
          ),
        );
      },
      Icons.edit_rounded,
      count: null,
    );
    Widget deleteButton = createPostActions(
      () {
        vm.deletePost(postModel.postId).then((value) {
          vm.getAllPosts(forceRefresh: true);
          if (!context.mounted) return;
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text('Post deleted')));
        });
      },
      Icons.delete,
      count: null,
    );

    bool currentUserIsPostOwner =
        vm.authService.isLoggedIn &&
        vm.authService.currentUser!.email == postModel.createdBy;

    return Row(
      children: [
        /*likeButton, */ commentButton,
        if (currentUserIsPostOwner) deleteButton,
        if (currentUserIsPostOwner) editButton,
      ],
    );
  }

  Widget createPostActions(
    void Function()? onPressed,
    IconData? iconData, {
    int? count = 0,
  }) {
    return Row(
      children: [
        IconButton(
          onPressed: onPressed,
          icon: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(iconData, size: 16),
              if (count != null) SizedBox(width: 4),
              if (count != null) Text('$count'),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        // Navigator.push(
        //   context,
        //   MaterialPageRoute(
        //     builder: (context) => PostPage(postId: postModel.postId),
        //   ),
        // );
        context.push('/posts/${postModel.postId}');
      },
      child: Ink(
        padding: EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            createPostHeader(context, postModel.createdBy),
            createPostBody(context, postModel.title),
            createPostActionsContainer(context),
          ],
        ),
      ),
    );
  }
}
