// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.snd.openal.$BufferHandle extends hl.Class {

  dynamic function __constructor__() {}
}

class hxd.snd.openal.$SourceHandle extends hl.Class {

  dynamic function __constructor__() {
    this.sampleOffset = 0;
    this.nextAuxiliarySend = 0;
    // alloc_bytes@14396
    // allocI32@53
    this.freeAuxiliarySends = allocI32(alloc_bytes(0), 0);
    this.effectToAuxiliarySend = new haxe.ds.ObjectMap@347();
  }
}

class hxd.snd.openal.SourceHandle {
  var inst: hxd.snd.openal.Source;
  var sampleOffset: Int;
  var playing: Bool;
  var nextAuxiliarySend: Int;
  var freeAuxiliarySends: hl.types.ArrayBytes_Int;
  var effectToAuxiliarySend: haxe.ds.ObjectMap;

  static function __constructor__(_: hxd.snd.openal.SourceHandle) {
    this.sampleOffset = 0;
    this.nextAuxiliarySend = 0;
    // alloc_bytes@14396
    // allocI32@53
    this.freeAuxiliarySends = allocI32(alloc_bytes(0), 0);
    this.effectToAuxiliarySend = new haxe.ds.ObjectMap@347();
  }

  function acquireAuxiliarySend(_: hxd.snd.Effect): Int {
    var send = if (this.freeAuxiliarySends.length > 0) {
      // shift@304
      this.freeAuxiliarySends.shift();
    } else {
      reg5++;
      this.nextAuxiliarySend = reg5;
      this.nextAuxiliarySend;
    };
    // set@2567
    this.effectToAuxiliarySend.set(effect, send);
    return send;
  }

  function getAuxiliarySend(_: hxd.snd.Effect): Int {
    // get@2568
    return this.effectToAuxiliarySend.get(effect);
  }

  function releaseAuxiliarySend(_: hxd.snd.Effect): Int {
    // get@2568
    var send = this.effectToAuxiliarySend.get(effect);
    // remove@2570
    // push@302
    return send;
  }
}

