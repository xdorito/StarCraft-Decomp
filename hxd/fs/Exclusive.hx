// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.fs.$Exclusive extends hl.Class {
  var e_lock: other;

  dynamic function lock(): Dynamic {
    // mutex_acquire@19305
    mutex_acquire(hxd.fs.$Exclusive.e_lock);
    try {
      var ret = f();
    }
    // caught@2493
    var e = caught(ret);
    if (true) {
      // mutex_release@19306
      mutex_release(hxd.fs.$Exclusive.e_lock);
      // thrown@23
      throw thrown(e)
    }
    throw ret
    // mutex_release@19306
    mutex_release(hxd.fs.$Exclusive.e_lock);
    return ret;
  }
}

class hxd.fs.Exclusive {
  static var e_lock: other;

  static function lock(f: Function): Dynamic {
    // mutex_acquire@19305
    mutex_acquire(hxd.fs.$Exclusive.e_lock);
    try {
      var ret = f();
    }
    // caught@2493
    var e = caught(ret);
    if (true) {
      // mutex_release@19306
      mutex_release(hxd.fs.$Exclusive.e_lock);
      // thrown@23
      throw thrown(e)
    }
    throw ret
    // mutex_release@19306
    mutex_release(hxd.fs.$Exclusive.e_lock);
    return ret;
  }
}

