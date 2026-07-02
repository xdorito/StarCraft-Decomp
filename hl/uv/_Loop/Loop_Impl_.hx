// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hl.uv._Loop.Loop_Impl_ {

  static function getDefault(): other {
    // getUVLoop@2835
    return get_main().getUVLoop();
  }

  static function getCurrent(): other {
    // getUVLoop@2835
    return get_current().getUVLoop();
  }
}

