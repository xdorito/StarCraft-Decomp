// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.impl.AsyncReadbackRequest {
  var b: h3d.Buffer;
  var startVertex: Int;
  var vertexCount: Int;
  var buf: haxe.io.Bytes;
  var bufPos: Int;
  var callback: Function;
  var tmpBufOffset: Int;
  var tmpBufSize: Int;
  var barrier: other;

  static function __constructor__(_: h3d.impl.AsyncReadbackRequest) {}
}

