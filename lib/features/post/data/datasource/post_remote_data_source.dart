import 'package:dartz/dartz.dart';
import 'package:postapp/features/post/data/models/modelpost.dart';

abstract class PostRemoteDataSource {
  Future<List<PostsModel>>getAllPosts();
  Future<Unit>deletePost(int id);
  Future<Unit>updatePost(PostsModel postsModel);
  Future<Unit>addPost(PostsModel postsModel);
}
const baseurl='https://jsonplaceholder.typicode.com/posts';




