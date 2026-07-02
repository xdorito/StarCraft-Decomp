// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hl._Bytes.$Bytes_Impl_ extends hl.Class {

  dynamic function sub(pos: Int, size: Int): hl.Bytes {
    // alloc_bytes@25
    var b = alloc_bytes(size);
    // bytes_blit@28
    bytes_blit(b, 0, this, pos, size);
    return b;
  }
}

