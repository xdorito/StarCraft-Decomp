// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hxd.snd.$NativeChannel extends hl.Class {

  dynamic function __constructor__(_: Int) {
    this.bufferSamples = bufferSamples;
  }
}

class hxd.snd.NativeChannel {
  var bufferSamples: Int;

  static function __constructor__(bufferSamples: hxd.snd.NativeChannel, _: Int) {
    this.bufferSamples = bufferSamples;
  }

  function onSample(_: haxe.io.ArrayBufferViewImpl) {}

  function stop() {}
}

