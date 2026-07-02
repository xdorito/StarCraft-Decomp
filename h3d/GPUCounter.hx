// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.$GPUCounter extends hl.Class {

  dynamic function __constructor__(_: other) {
    size = if (size == null) {
      1;
    } else {
      size;
    };
    this.size = size;
    var alloc = get();
    this.buffer = alloc.<field0>(size, get_INDEX32(), 3);
    // alloc@350
    this.accessor = alloc(size << 2);
  }
}

class h3d.GPUCounter {
  var buffer: h3d.Buffer;
  var accessor: haxe.io.Bytes;
  var size: Int;

  static function __constructor__(size: h3d.GPUCounter, _: other) {
    size = if (size == null) {
      1;
    } else {
      size;
    };
    this.size = size;
    var alloc = get();
    this.buffer = alloc.<field0>(size, get_INDEX32(), 3);
    // alloc@350
    this.accessor = alloc(size << 2);
  }

  function dispose() {
    var alloc = get();
    alloc.<field1>(this.buffer);
  }

  function getAll(): hl.types.ArrayBytes_Int {
    // readBytes@2694
    readBytes(this.buffer, this.accessor, 0, this.size, 0);
    // alloc_bytes@14396
    // allocI32@53
    var res = allocI32(alloc_bytes(0), 0);
    // resize@321
    res.resize(this.size);
    while (this.size > 0) {
      var i = 0;
      i++;
      // getInt32@361
      if (res.length <= i) {
        // __expand@332
        res.__expand(i);
      }
      res.bytes[i << 2] = this.accessor.getInt32(i << 2);
    }
    return res;
  }

  function getAllAsync(_: Function) {
    // closure capture
    <construct0>().0 = callback;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@29644
    // readBytesAsync@2695
    readBytesAsync(this.buffer, this.accessor, 0, this.size, 0, (_: other) -> {
      // alloc_bytes@14396
      // allocI32@53
      var res = allocI32(alloc_bytes(0), 0);
      // resize@321
      res.resize(reg0.1.size);
      while (reg0.1.size > 0) {
        var i = 0;
        i++;
        // getInt32@361
        if (res.length <= i) {
          // __expand@332
          res.__expand(i);
        }
        res.bytes[i << 2] = reg0.1.accessor.getInt32(i << 2);
      }
      reg0.0(res);
    });
  }

  function get(_: other): Int {
    index = if (index == null) {
      0;
    } else {
      index;
    };
    // readBytes@2694
    readBytes(this.buffer, this.accessor, 0, 1, index);
    // getInt32@361
    return this.accessor.getInt32(0);
  }

  function reset() {
    while (this.size > 0) {
      var i = 0;
      i++;
      // setInt32@363
      this.accessor.setInt32(i << 2, 0);
    }
    // uploadBytes@2693
    uploadBytes(this.buffer, this.accessor, 0, this.size, null);
  }
}

static function <none>(_: other) {
  // alloc_bytes@14396
  // allocI32@53
  var res = allocI32(alloc_bytes(0), 0);
  // resize@321
  res.resize(reg0.1.size);
  while (reg0.1.size > 0) {
    var i = 0;
    i++;
    // getInt32@361
    if (res.length <= i) {
      // __expand@332
      res.__expand(i);
    }
    res.bytes[i << 2] = reg0.1.accessor.getInt32(i << 2);
  }
  reg0.0(res);
}

