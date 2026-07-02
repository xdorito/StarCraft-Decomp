// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.db._UIDMap.UIDMap_Impl_ {

  static function remove(this: other, id: other): Bool {
    // hi64remove@16685
    return hi64remove(this, id);
  }

  static function iterator(this: other): hl.NativeArrayIterator {
    return new hl.NativeArrayIterator@9277([missing expr]);
  }

  static function set(this: other, id: other, v: Dynamic): Dynamic {
    // hi64set@16671
    hi64set(this, id, v);
    return v;
  }

  static function _hx_new(): other {
    return hi64alloc();
  }

  static function exists(this: other, id: other): Bool {
    // hi64exists@17629
    return hi64exists(this, id);
  }

  static function get(this: other, id: other): Dynamic {
    // hi64get@14398
    return hi64get(this, id);
  }
}

