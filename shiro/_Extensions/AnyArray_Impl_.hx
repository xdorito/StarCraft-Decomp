// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class shiro._Extensions.AnyArray_Impl_ {

  static function fromProxy(a: hxbit.ArrayProxyData): hl.types.ArrayDyn {
    if (a == null) {
    }
    // _hx_new@41083
    return _hx_new(a.array);
  }

  static function _hx_new(arr: hl.types.ArrayDyn): hl.types.ArrayDyn {
    return arr;
  }

  static function fromProxy2(a: hxbit.ArrayProxyData): hl.types.ArrayDyn {
    if (a == null) {
    }
    // _hx_new@41083
    return _hx_new(a.array);
  }
}

