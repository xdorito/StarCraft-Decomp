// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.impl._PipelineCache.Bytes_Impl_ {

  static function _hx_new(size: Int): hl.Bytes {
    // alloc_bytes@25
    return alloc_bytes(size);
  }

  static function compare(this: hl.Bytes, bytes: hl.Bytes, size: Int): Int {
    // bytes_compare@32
    return bytes_compare(this, 0, bytes, 0, size);
  }
}

