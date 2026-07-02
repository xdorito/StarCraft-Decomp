// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxbit._Weak.$Weak_Impl_ extends hl.Class {

  dynamic function fromChild(): other {
    if (v != null) {
    }
    return null;
  }

  dynamic function get(): Dynamic {
    // resolve@23394
    return resolve(this);
  }

  dynamic function from(): other {
    if (v != null) {
    }
    return null;
  }

  dynamic function resolve(): Dynamic {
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

