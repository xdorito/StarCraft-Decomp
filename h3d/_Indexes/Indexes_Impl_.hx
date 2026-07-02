// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d._Indexes.Indexes_Impl_ {

  static function _hx_new(count: Int, is32: other): h3d.Buffer {
    is32 = if (is32 == null) {
      false;
    } else {
      is32;
    };
    if (is32) {
    }
    [missing expr][0] = [unknown enum variant];
    return new h3d.Buffer@307(count, get_INDEX16(), [missing expr]);
  }

  static function alloc(i: hl.types.ArrayBytes_hl_UI16, startPos: other, length: other): h3d.Buffer {
    startPos = if (startPos == null) {
      0;
    } else {
      startPos;
    };
    length = if (length == null) {
      -1;
    } else {
      length;
    };
    if (0 > length) {
      length = i.length;
    }
    // _hx_new@29645
    var idx = _hx_new(length, null);
    // uploadIndexes@25693
    uploadIndexes(idx, i, 0, length, null);
    return idx;
  }

  static function get_count(this: h3d.Buffer): Int {
    return this.vertices;
  }

  static function uploadIndexes(this: h3d.Buffer, ibuf: hl.types.ArrayBytes_hl_UI16, bufPos: Int, indices: Int, startIndice: other) {
    startIndice = if (startIndice == null) {
      0;
    } else {
      startIndice;
    };
    if (0 <= startIndice) {
      if (0 <= indices) {
      }
    }
    if (startIndice + indices > this.vertices) {
      // thrown@23
      throw thrown("Invalid indices count")
    }
    if (this.format.inputs.length <= 0) {
    }
    if (this.format.inputs.array[0].precision != 1) {
      // thrown@23
      throw thrown("Can't upload indexes on a 32-bit buffer")
    }
    if (indices == 0) {
      return;
    }
    h3d.$Engine.CURRENT.driver.<field39>(this, startIndice, indices, ibuf, bufPos);
  }

  static function ofBuffer(b: h3d.Buffer): h3d.Buffer {
    return b;
  }
}

