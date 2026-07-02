// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hl.uv.$Handle extends hl.Class {

  dynamic function __constructor__(_: other) {
    this.handle = h;
  }
}

class hl.uv.Handle {
  var handle: other;

  static function __constructor__(h: hl.uv.Handle, _: other) {
    this.handle = h;
  }

  function close(_: Function) {
    if (this.handle != null) {
      // close_handle@31301
      close_handle(this.handle, callb);
    }
    this.handle = null;
  }
}

