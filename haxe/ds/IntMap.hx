// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.ds.$IntMap extends hl.Class {

  dynamic function __constructor__() {
    this.h = hialloc();
  }
}

class haxe.ds.IntMap {
  var h: other;
  var : other;

  static function __constructor__(_: haxe.ds.IntMap) {
    this.h = hialloc();
  }

  function set(value: Int, _: Dynamic) {
    // hiset@30841
    hiset(this.h, key, value);
  }

  function get(_: Int): Dynamic {
    // higet@30842
    return higet(this.h, key);
  }

  function exists(_: Int): Bool {
    // hiexists@30843
    return hiexists(this.h, key);
  }

  function remove(_: Int): Bool {
    // hiremove@30844
    return hiremove(this.h, key);
  }

  function keys(): other {
    return new hl.NativeArrayIterator_Int@24625([missing expr]);
  }

  function iterator(): other {
    return new hl.NativeArrayIterator_Dynamic@12956([missing expr]);
  }

  function keyValueIterator(): other {
    if (this. == null) {
    }
    return new haxe.iterators.MapKeyValueIterator@12961(this);
  }

  function copy(): haxe.ds.IntMap {
    var copied = new haxe.ds.IntMap@344();
    // keys@2583
    var key = this.keys();
    while (key.hasNext()) {
      key = key.next();
      // get@2580
      // set@2579
      copied.set(key, this.get(key));
    }
    return copied;
  }

  function toString(): <none> {
    var s = new StringBuf@3665();
    // hikeys@30848
    var keys = hikeys(this.h);
    // hivalues@30849
    var values = hivalues(this.h);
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
    // hiclear@30850
    hiclear(this.h);
  }

  function size(): Int {
    // hisize@30851
    return hisize(this.h);
  }

  function __string(): hl.Bytes {
    // toString@2587
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

