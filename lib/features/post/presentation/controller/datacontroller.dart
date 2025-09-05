import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:postapp/features/post/data/datasource/api/dioapi.dart' ;
import 'controllerapi.dart';
final PostRemoteDataSourceImplDio dio=PostRemoteDataSourceImplDio();
final getDataProvider =ChangeNotifierProvider<DataControllerApi>((ref)=>DataControllerApi(Api:dio));

