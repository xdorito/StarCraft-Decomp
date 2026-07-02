// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxbit._Weak.Weak_Impl_ {

  static function fromChild(v: Dynamic): other {
    if (v != null) {
    }
    return null;
  }

  static function get(this: other): Dynamic {
    // resolve@23394
    return resolve(this);
  }

  static function from(v: Dynamic): other {
    if (v != null) {
    }
    return null;
  }

  static function resolve(uid: other): Dynamic {
    var host = get_current();
    if (host == null) {
      return null;
    }
    // hi64get@14398
    var r = hi64get(host.globalCtx.refs, uid);
    if (r == null) {
      var h = host.registerHead;
      while (h != null) {
        if (h.__uid == uid) {
          return h;
        }
        if (h.__next == h) {
          break;
        }
        h = h.__next;
      }
    }
    return r;
  }
}

