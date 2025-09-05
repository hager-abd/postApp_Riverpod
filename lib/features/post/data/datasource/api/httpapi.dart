import 'dart:convert';
import 'package:dartz/dartz.dart';
import 'package:http/http.dart' as http;
import 'package:postapp/core/error/exceptions.dart' show ServerException;
import 'package:postapp/features/post/data/datasource/post_remote_data_source.dart';
import 'package:postapp/features/post/data/models/modelpost.dart';
class PostRemoteDataSourceImplApi implements PostRemoteDataSource{
  @override
  Future<List<PostsModel>> getAllPosts() async {
    final response = await http.get(
        Uri.parse(baseurl), headers: {'Accept': 'application/json'});
    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      final List<PostsModel> postModels = data
          .map<PostsModel>((jsonPostModel) => PostsModel.fromMap(jsonPostModel))
          .toList();
      return postModels;
    }
    else {
      throw ServerException(response.statusCode );
    }
  }
  @override
  Future<Unit> addPost(PostsModel postsModel) {

    throw UnimplementedError();
  }

  @override
  Future<Unit> deletePost(int id) {
    // TODO: implement deletePost
    throw UnimplementedError();
  }

  @override
  Future<Unit> updatePost(PostsModel postsModel) {
    // TODO: implement updatePost
    throw UnimplementedError();
  }

}