import 'package:ai39c/model/user_model.dart';
import 'package:ai39c/repository/user_repo.dart';
import 'package:flutter/material.dart';

class UserViewModel extends ChangeNotifier {
  final UserRepo _userRepo;

  UserViewModel({required UserRepo userRepo}) : _userRepo = userRepo;

  int _a = 10;
  int get a => _a;

  add(){
    _a++;
    notifyListeners();
  }

  deduct(){
    _a--;
    notifyListeners();
  }

  bool _loading = false;

  bool get loading => _loading;

  setLoading(bool value) {
    _loading = value;
    notifyListeners();
  }



  String? _error = "";

  String? get error => _error;

  setError(String? value) {
    _error = value;
    notifyListeners();
  }

  String? _userId = "";

  String? get userId => _userId;

  setUserId(String? value) {
    _userId = value;
    notifyListeners();
  }

  List<UserModel> _allUsers = [];

  List<UserModel> get allUsers => _allUsers;

  UserModel? _users;

  UserModel? get users => _users;

  Future<void> getUserById(String id) async {
    setLoading(true);
    setError(null);
    try {
      final model = await _userRepo.getUserById(id);
      _users = model;
    } on Exception catch (e) {
      setError(e.toString());
    } finally {
      setLoading(false);
    }
  }

  Future<void> getAllUser() async {
    setLoading(true);
    setError(null);
    try {
      final model = await _userRepo.getAllUser();
      _allUsers = model;
    } on Exception catch (e) {
      setError(e.toString());
    } finally {
      setLoading(false);
    }
  }

  Future<bool> login(String email, String password) async {
    setLoading(true);
    setError(null);
    try {
      final uid = await _userRepo.login(email, password);
      setUserId(uid);
      return true;
    } on Exception catch (e) {
      setError(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<bool> register(String email, String password) async {
    setLoading(true);
    setError(null);
    try {
      final uid = await _userRepo.register(email, password);
      setUserId(uid);
      return true;
    } on Exception catch (e) {
      setError(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<bool> forgetPassword(String email) async {
    setLoading(true);
    setError(null);
    try {
      await _userRepo.forgetPassword(email);
      return true;
    } on Exception catch (e) {
      setError(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<bool> signOut() async {
    setLoading(true);
    setError(null);
    try {
      await _userRepo.signOut();
      return true;
    } on Exception catch (e) {
      setError(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<bool> addUser(String id, UserModel model) async {
    setLoading(true);
    setError(null);
    try {
      await _userRepo.addUser(id, model);
      return true;
    } on Exception catch (e) {
      setError(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<bool> updateUser(String id, UserModel model) async {
    setLoading(true);
    setError(null);
    try {
      await _userRepo.updateUser(id, model);
      return true;
    } on Exception catch (e) {
      setError(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<bool> deleteUser(String id) async {
    setLoading(true);
    setError(null);
    try {
      await _userRepo.deleteUser(id);
      return true;
    } on Exception catch (e) {
      setError(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }
}
