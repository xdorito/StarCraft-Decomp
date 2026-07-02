// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class steam.$User extends hl.Class {
  var users: haxe.ds.StringMap;

  dynamic function fromUID(): steam.User {
    // toString@19497
    // get@532
    var u = steam.$User.users.get(toString(uid));
    if (u != null) {
      return u;
    }
    u = new steam.User@3216(uid);
    // toString@19497
    // set@533
    steam.$User.users.set(toString(uid), u);
    return u;
  }

  dynamic function fromUID32(): steam.User {
    // alloc_bytes@25
    var bytes = alloc_bytes(8);
    bytes[0] = uid;
    bytes[4] = 17825793;
    // fromUID@16088
    return fromUID(bytes);
  }

  dynamic function __constructor__(_: hl.Bytes) {
    this.uid = uid;
    // alloc_array@333
    // <none>@334
    this.waiting = <none>(alloc_array([missing expr], 0));
  }
}

class steam.User {
  var uid: hl.Bytes;
  var cachedName: <none>;
  var waiting: hl.types.ArrayObj;
  var p2pcnx: Bool;
  static var users: haxe.ds.StringMap;

  static function fromUID(uid: hl.Bytes): steam.User {
    // toString@19497
    // get@532
    var u = steam.$User.users.get(toString(uid));
    if (u != null) {
      return u;
    }
    u = new steam.User@3216(uid);
    // toString@19497
    // set@533
    steam.$User.users.set(toString(uid), u);
    return u;
  }

  static function fromUID32(uid: Int): steam.User {
    // alloc_bytes@25
    var bytes = alloc_bytes(8);
    bytes[0] = uid;
    bytes[4] = 17825793;
    // fromUID@16088
    return fromUID(bytes);
  }

  static function __constructor__(uid: steam.User, _: hl.Bytes) {
    this.uid = uid;
    // alloc_array@333
    // <none>@334
    this.waiting = <none>(alloc_array([missing expr], 0));
  }

  function getID32(): Int {
    return this.uid[0];
  }

  function get_name(): <none> {
    if (this.cachedName != null) {
      return this.cachedName;
    }
    // get_user_name@19500
    // fromUTF8@19
    this.cachedName = fromUTF8(get_user_name(this.uid));
    return this.cachedName;
  }

  function requestInformation(nameOnly: Function, _: other) {
    nameOnly = if (nameOnly == null) {
      false;
    } else {
      nameOnly;
    };
    // push@64
    // request_user_information@19501
  }

  function toString(): <none> {
    // get_name@16081
    // __add__@21
    // toString@19497
    // __add__@21
    // __add__@21
    return this.get_name() + "(" + toString(this.uid) + ")";
  }

  function getAvatarImage(_: other): h2d.Tile {
    // getAvatar@16085
    var data = this.getAvatar(size);
    if (data == null) {
      // fromColor@8485
      return fromColor(0, 32, 32, null);
    }
    return fromColor(0, 32, 32, null);
  }

  function getAvatar(_: other): other {
    var w = 0;
    var h = 0;
    // get_user_avatar@19502
    var bytes = get_user_avatar(this.uid, size.constructorIndex, w, h);
    if (bytes == null) {
      return null;
    }
    return {height: h, rgba: new haxe.io.Bytes@51(bytes, w * h * 4), width: w};
  }

  function onDataUpdated(_: Int) {
    if (this.waiting.length > 0) {
      var old = this.waiting;
      // alloc_array@333
      // <none>@334
      this.waiting = <none>(alloc_array([missing expr], 0));
      while (old.length > 0) {
        if (old.length <= 0) {
          var w = null;
        }
        w = old.array[0];
        0++;
        w(flags);
      }
    }
  }

  function __string(): hl.Bytes {
    // toString@16083
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

