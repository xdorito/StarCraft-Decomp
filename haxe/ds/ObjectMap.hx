// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.ds.$ObjectMap extends hl.Class {

  dynamic function __constructor__() {
    this.h = hoalloc();
  }
}

class haxe.ds.ObjectMap {
  var h: other;
  var : other;

  static function __constructor__(_: haxe.ds.ObjectMap) {
    this.h = hoalloc();
  }

  function set(value: Dynamic, _: Dynamic) {
    // hoset@30856
    hoset(this.h, key, value);
  }

  function get(_: Dynamic): Dynamic {
    // hoget@30857
    return hoget(this.h, key);
  }

  function exists(_: Dynamic): Bool {
    // hoexists@30858
    return hoexists(this.h, key);
  }

  function remove(_: Dynamic): Bool {
    // horemove@30859
    return horemove(this.h, key);
  }

  function keys(): other {
    return new hl.NativeArrayIterator@9277([missing expr]);
  }

  function iterator(): other {
    return new hl.NativeArrayIterator_Dynamic@12956([missing expr]);
  }

  function keyValueIterator(): other {
    if (this. == null) {
    }
    return new haxe.iterators.MapKeyValueIterator@12961(this);
  }

  function copy(): haxe.ds.ObjectMap {
    var copied = new haxe.ds.ObjectMap@347();
    // keys@2571
    var key = this.keys();
    while (key.hasNext()) {
      key = key.next();
      // get@2568
      // set@2567
      copied.set(key, this.get(key));
    }
    return copied;
  }

  function toString(): <none> {
    var s = new StringBuf@3665();
    // hokeys@30863
    var keys = hokeys(this.h);
    // hovalues@30864
    var values = hovalues(this.h);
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

  function clear() {
    // hoclear@30865
    hoclear(this.h);
  }

  function __string(): hl.Bytes {
    // toString@2575
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

