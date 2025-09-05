import 'package:flutter/material.dart';
import 'package:postapp/core/error/exceptions.dart' show ServerException;
import 'package:postapp/features/post/data/datasource/post_remote_data_source.dart' show PostRemoteDataSource, PostRemoteDataSourceImplApi, PostRemoteDataSourceImplDio, PostRemoteDataSourceImplHttp;
import 'package:postapp/features/post/data/models/modelpost.dart';

class DataControllerApi extends ChangeNotifier{
  final PostRemoteDataSource Api;
  List<PostsModel> listpostmodel=[];
  DataControllerApi({required this.Api}){
    getData();
  }
  Future getData() async {
    listpostmodel = [];
    try{
      listpostmodel = await Api.getAllPosts();
    }on ServerException catch(e){
      print("Error status code: ${e.statusCode}");
    }
    catch(e){
      print("this is error from api get data$e");
    }
    print(listpostmodel.length);
    notifyListeners();
  }

}