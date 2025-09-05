
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:postapp/core/error/exceptions.dart' show ServerException;
import 'package:postapp/features/post/data/datasource/api/diointerceptors.dart';
import 'package:postapp/features/post/data/datasource/post_remote_data_source.dart';
import 'package:postapp/features/post/data/models/modelpost.dart';
// Dio
class PostRemoteDataSourceImplDio implements PostRemoteDataSource{
  final Dio dio = Dio();
  PostRemoteDataSourceImplDio( ){
    dio.options.baseUrl = baseurl;
    dio.interceptors.add(apiinterceptors());
    dio.interceptors.add(LogInterceptor(
      responseBody: true,
      error: true,
      requestHeader: true,
      request: true
    ));
  }
  @override
  Future<List<PostsModel>> getAllPosts() async {
    final response = await dio.get(baseurl);
    if (response.statusCode == 200) {
      final List data = response.data;
      final List<PostsModel> postModels = data
          .map<PostsModel>((jsonPostModel) => PostsModel.fromMap(jsonPostModel))
          .toList();
      return postModels;
    }
    else {
      throw ServerException(response.statusCode!);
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