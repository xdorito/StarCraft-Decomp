// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro.db._UIDMap.$UIDMap_Impl_ extends hl.Class {

  dynamic function remove(id: other): Bool {
    // hi64remove@16685
    return hi64remove(this, id);
  }

  dynamic function iterator(): hl.NativeArrayIterator {
    return new hl.NativeArrayIterator@9277([missing expr]);
  }

  dynamic function set(id: other, v: Dynamic): Dynamic {
    // hi64set@16671
    hi64set(this, id, v);
    return v;
  }

  dynamic function _hx_new(): other {
    return hi64alloc();
  }

  dynamic function exists(id: other): Bool {
    // hi64exists@17629
    return hi64exists(this, id);
  }

  dynamic function get(id: other): Dynamic {
    // hi64get@14398
    return hi64get(this, id);
  }
}

