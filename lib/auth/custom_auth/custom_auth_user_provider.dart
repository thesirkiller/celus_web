import 'package:rxdart/rxdart.dart';

import 'custom_auth_manager.dart';

class CelusAdminAuthUser {
  CelusAdminAuthUser({required this.loggedIn, this.uid});

  bool loggedIn;
  String? uid;
}

/// Generates a stream of the authenticated user.
BehaviorSubject<CelusAdminAuthUser> celusAdminAuthUserSubject =
    BehaviorSubject.seeded(CelusAdminAuthUser(loggedIn: false));
Stream<CelusAdminAuthUser> celusAdminAuthUserStream() =>
    celusAdminAuthUserSubject
        .asBroadcastStream()
        .map((user) => currentUser = user);
