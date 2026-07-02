// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class hrt.shgraph.$ShaderException extends hl.Class {

  dynamic function __constructor__(idBox: <none>, _: Int) {
    this.msg = msg;
    this.idBox = idBox;
  }

  dynamic function t(idBox: Int): Dynamic {
    // thrown@23
    throw thrown(new hrt.shgraph.ShaderException@29639(msg, idBox))
  }
}

class hrt.shgraph.ShaderException {
  var msg: <none>;
  var idBox: Int;

  static function __constructor__(msg: hrt.shgraph.ShaderException, idBox: <none>, _: Int) {
    this.msg = msg;
    this.idBox = idBox;
  }

  static function t(msg: <none>, idBox: Int): Dynamic {
    // thrown@23
    throw thrown(new hrt.shgraph.ShaderException@29639(msg, idBox))
  }

  function toString(): <none> {
    // __add__@21
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    return "ShaderException : " + this.msg + " @" + this.idBox;
  }

  function __string(): hl.Bytes {
    // toString@35749
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

