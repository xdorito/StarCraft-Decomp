// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxsl.Globals {
  var map: haxe.ds.IntMap;
  var channels: hl.types.ArrayObj;
  var maxChannels: Int;
  static var ALL: hl.types.ArrayObj;
  static var MAP: haxe.ds.StringMap;
  static var idMutex: other;

  static function getIDName(id: Int): <none> {
    if (hxsl.$Globals.ALL.length <= id) {
    }
    return hxsl.$Globals.ALL.array[id];
  }

  static function allocID(path: <none>): Int {
    // mutex_acquire@19305
    mutex_acquire(hxsl.$Globals.idMutex);
    if (hxsl.$Globals.MAP == null) {
      hxsl.$Globals.MAP = new haxe.ds.StringMap@137();
      // alloc_array@333
      // <none>@334
      hxsl.$Globals.ALL = <none>(alloc_array([missing expr], 0));
    }
    // get@532
    var id = hxsl.$Globals.MAP.get(path);
    if (id == null) {
      id = hxsl.$Globals.ALL.length;
      // push@64
      // set@533
      hxsl.$Globals.MAP.set(path, id);
    }
    // mutex_release@19306
    mutex_release(hxsl.$Globals.idMutex);
    return id;
  }

  static function __constructor__(_: hxsl.Globals) {
    // alloc_array@333
    // <none>@334
    this.channels = <none>(alloc_array([missing expr], 0));
    this.map = new haxe.ds.IntMap@344();
  }

  function set(v: <none>, _: Dynamic) {
    // allocID@3732
    // set@2579
    this.map.set(allocID(path), v);
  }

  function get(_: <none>): Dynamic {
    // allocID@3732
    // get@2580
    return this.map.get(allocID(path));
  }

  function fastSet(v: Int, _: Dynamic) {
    // set@2579
    this.map.set(id, v);
  }

  function fastGet(_: Int): Dynamic {
    // get@2580
    return this.map.get(id);
  }

  function resetChannels() {
    this.maxChannels = 0;
  }

  function allocChannelID(_: h3d.mat.Texture): Int {
    while (this.maxChannels > 0) {
      var i = 0;
      i++;
      if (this.channels.length <= i) {
      }
      if (this.channels.array[i] == t) {
        return i;
      }
    }
    if (this.maxChannels == 1 << hxsl.$Tools.MAX_CHANNELS_BITS) {
      // thrown@23
      throw thrown("Too many unique channels")
    }
    i = this.maxChannels;
    i++;
    this.maxChannels = i;
    if (this.channels.length <= i) {
      // __expand@84
      this.channels.__expand(i);
    }
    this.channels.array[i] = t;
    return i;
  }
}

class hxsl.$Globals extends hl.Class {
  var ALL: hl.types.ArrayObj;
  var MAP: haxe.ds.StringMap;
  var idMutex: other;

  dynamic function getIDName(): <none> {
    if (hxsl.$Globals.ALL.length <= id) {
    }
    return hxsl.$Globals.ALL.array[id];
  }

  dynamic function allocID(): Int {
    // mutex_acquire@19305
    mutex_acquire(hxsl.$Globals.idMutex);
    if (hxsl.$Globals.MAP == null) {
      hxsl.$Globals.MAP = new haxe.ds.StringMap@137();
      // alloc_array@333
      // <none>@334
      hxsl.$Globals.ALL = <none>(alloc_array([missing expr], 0));
    }
    // get@532
    var id = hxsl.$Globals.MAP.get(path);
    if (id == null) {
      id = hxsl.$Globals.ALL.length;
      // push@64
      // set@533
      hxsl.$Globals.MAP.set(path, id);
    }
    // mutex_release@19306
    mutex_release(hxsl.$Globals.idMutex);
    return id;
  }

  dynamic function __constructor__() {
    // alloc_array@333
    // <none>@334
    this.channels = <none>(alloc_array([missing expr], 0));
    this.map = new haxe.ds.IntMap@344();
  }
}

class hxsl._Globals.$GlobalSlot_Impl_ extends hl.Class {

  dynamic function set(globals: hxsl.Globals, v: Dynamic) {
    // set@2579
    globals.map.set(this, v);
  }

  dynamic function _hx_new(): Int {
    // allocID@3732
    return allocID(name);
  }

  dynamic function get(globals: hxsl.Globals): Dynamic {
    // get@2580
    return globals.map.get(this);
  }

  dynamic function toInt(): Int {
    return this;
  }
}

