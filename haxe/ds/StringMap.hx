// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.ds.$StringMap extends hl.Class {

  dynamic function __constructor__() {
    this.h = hballoc();
  }
}

class haxe.ds.StringMap {
  var h: other;
  var : other;

  static function __constructor__(_: haxe.ds.StringMap) {
    this.h = hballoc();
  }

  function set(value: <none>, _: Dynamic) {
    // hbset@16361
    hbset(this.h, key.bytes, value);
  }

  function get(_: <none>): Dynamic {
    if (key == null) {
      return null;
    }
    // hbget@16367
    return hbget(this.h, key.bytes);
  }

  function exists(_: <none>): Bool {
    if (key == null) {
      return false;
    }
    // hbexists@20648
    return hbexists(this.h, key.bytes);
  }

  function remove(_: <none>): Bool {
    if (key == null) {
      return false;
    }
    // hbremove@20649
    return hbremove(this.h, key.bytes);
  }

  function keys(): other {
    return new haxe.ds._StringMap.StringMapKeysIterator@12954(this.h);
  }

  function iterator(): other {
    return new hl.NativeArrayIterator_Dynamic@12956([missing expr]);
  }

  function keyValueIterator(): other {
    if (this. == null) {
    }
    return new haxe.iterators.MapKeyValueIterator@12961(this);
  }

  function copy(): haxe.ds.StringMap {
    var copied = new haxe.ds.StringMap@137();
    // keys@536
    var key = this.keys();
    while (key.hasNext()) {
      key = key.next();
      // get@532
      // set@533
      copied.set(key, this.get(key));
    }
    return copied;
  }

  function toString(): <none> {
    var s = new StringBuf@3665();
    // hbkeys@20660
    var keys = hbkeys(this.h);
    // hbvalues@20656
    var values = hbvalues(this.h);
    // addChar@379
    s.addChar(91);
    while (keys.length > 0) {
      var i = 0;
      i++;
      if (i > 0) {
        // add@377
        s.add(", ");
      }
      var k = keys[i];
      // ucs2length@26
      if (s.pos + ucs2length(k, 0) << 1 > s.size) {
        if (s.pos + ucs2length(k, 0) << 1 > s.size * 3 >> 1) {
        }
        // alloc_bytes@25
        // bytes_blit@28
        bytes_blit(alloc_bytes(s.pos + ucs2length(k, 0) << 1), 0, s.b, 0, s.pos);
        s.b = alloc_bytes(s.pos + ucs2length(k, 0) << 1);
        s.size = s.pos + ucs2length(k, 0) << 1;
      }
      // bytes_blit@28
      bytes_blit(s.b, s.pos, k, 0, ucs2length(k, 0) << 1);
      s.pos = s.pos + ucs2length(k, 0) << 1;
      // add@377
      s.add(" => ");
      // add@377
      s.add(values[i]);
    }
    // addChar@379
    s.addChar(93);
    // toString@380
    return s.toString();
  }

  function clear() {
    // hbclear@20661
    hbclear(this.h);
  }

  function size(): Int {
    // hbsize@20662
    return hbsize(this.h);
  }

  function __string(): hl.Bytes {
    // toString@540
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

class haxe.ds._StringMap.$StringMapKeysIterator extends hl.Class {

  dynamic function __constructor__(_: other) {
    // hbkeys@20660
    this.arr = hbkeys(h);
    this.pos = 0;
    this.length = this.arr.length;
  }
}

class haxe.ds._StringMap.StringMapKeysIterator {
  var arr: other;
  var pos: Int;
  var length: Int;

  static function __constructor__(h: haxe.ds._StringMap.StringMapKeysIterator, _: other) {
    // hbkeys@20660
    this.arr = hbkeys(h);
    this.pos = 0;
    this.length = this.arr.length;
  }

  function hasNext(): Bool {
    if (this.length > this.pos) {
    }
    return false;
  }

  function next(): <none> {
    reg3++;
    this.pos = reg3;
    var b = this.arr[this.pos];
    return [missing expr];
  }
}

