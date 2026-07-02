// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class mpman.$User extends hl.Class {
  var nullUser: mpman.User;
  var userMap: haxe.ds.StringMap;

  dynamic function make(name: <none>): mpman.User {
    // get@532
    var u = mpman.$User.userMap.get(uid);
    if (u == null) {
      u = new mpman.User@2157(uid, name);
      // set@533
      mpman.$User.userMap.set(uid, u);
    }
    return u;
  }

  dynamic function getNull(): mpman.User {
    if (mpman.$User.nullUser == null) {
      // fromPlatform@16247
      // make@12750
      mpman.$User.nullUser = make(fromPlatform([unknown enum variant]), "");
    }
    return mpman.$User.nullUser;
  }

  dynamic function getCached(): mpman.User {
    // get@532
    return mpman.$User.userMap.get(uid);
  }

  dynamic function __constructor__(name: <none>, _: <none>) {
    this.id = id;
    this.name = name;
  }
}

class mpman.User {
  var id: <none>;
  var name: <none>;
  static var nullUser: mpman.User;
  static var userMap: haxe.ds.StringMap;

  static function make(uid: <none>, name: <none>): mpman.User {
    // get@532
    var u = mpman.$User.userMap.get(uid);
    if (u == null) {
      u = new mpman.User@2157(uid, name);
      // set@533
      mpman.$User.userMap.set(uid, u);
    }
    return u;
  }

  static function getNull(): mpman.User {
    if (mpman.$User.nullUser == null) {
      // fromPlatform@16247
      // make@12750
      mpman.$User.nullUser = make(fromPlatform([unknown enum variant]), "");
    }
    return mpman.$User.nullUser;
  }

  static function getCached(uid: <none>): mpman.User {
    // get@532
    return mpman.$User.userMap.get(uid);
  }

  static function __constructor__(id: mpman.User, name: <none>, _: <none>) {
    this.id = id;
    this.name = name;
  }

  function isNull(): Bool {
    if (this.id == "N") {
    }
    return false;
  }

  function toString(): <none> {
    if (this.id == null) {
    }
    // __add__@21
    // __add__@21
    // __add__@21
    // __add__@21
    return "User#" + this.id + "(" + this.name + ")";
  }

  function __string(): hl.Bytes {
    // toString@12747
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

