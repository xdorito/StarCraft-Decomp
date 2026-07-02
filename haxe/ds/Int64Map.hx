// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.ds.$Int64Map extends hl.Class {

  dynamic function __constructor__() {
    this.h = hi64alloc();
  }
}

class haxe.ds.Int64Map {
  var h: other;
  var : other;

  static function __constructor__(_: haxe.ds.Int64Map) {
    this.h = hi64alloc();
  }

  function set(value: other, _: Dynamic) {
    // hi64set@16671
    hi64set(this.h, key, value);
  }

  function get(_: other): Dynamic {
    // hi64get@14398
    return hi64get(this.h, key);
  }

  function exists(_: other): Bool {
    // hi64exists@17629
    return hi64exists(this.h, key);
  }

  function remove(_: other): Bool {
    // hi64remove@16685
    return hi64remove(this.h, key);
  }

  function keys(): other {
    return new hl.NativeArrayIterator_haxe_Int64@24610([missing expr]);
  }

  function iterator(): other {
    return new hl.NativeArrayIterator_Dynamic@12956([missing expr]);
  }

  function keyValueIterator(): other {
    if (this. == null) {
    }
    return new haxe.iterators.MapKeyValueIterator@12961(this);
  }

  function copy(): haxe.ds.Int64Map {
    var copied = new haxe.ds.Int64Map@156();
    // keys@598
    var key = this.keys();
    while (key.hasNext()) {
      key = key.next();
      // get@595
      // set@594
      copied.set(key, this.get(key));
    }
    return copied;
  }

  function toString(): <none> {
    var s = new StringBuf@3665();
    // hi64keys@30838
    var keys = hi64keys(this.h);
    // hi64values@16680
    var values = hi64values(this.h);
    // addChar@379
    s.addChar(91);
    while (keys.length > 0) {
      var i = 0;
      i++;
      if (i > 0) {
        // add@377
        s.add(", ");
      }
      // add@377
      s.add(keys[i]);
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

  function size(): Int {
    // hi64size@30839
    return hi64size(this.h);
  }

  function __string(): hl.Bytes {
    // toString@602
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

