// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.Res {

  static function get_loader(): hxd.res.Loader {
    var l = hxd.res.$Loader.currentInstance;
    if (l == null) {
      // thrown@23
      throw thrown("Resource loader not initialized: call to hxd.Res.initXXX() required")
    }
    return l;
  }

  static function set_loader(l: hxd.res.Loader): hxd.res.Loader {
    hxd.res.$Loader.currentInstance = l;
    return l;
  }

  static function load(name: <none>): hxd.res.Any {
    // load@11797
    return get_loader().load(name);
  }
}

