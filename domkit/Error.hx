// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.$Error extends hl.Class {

  dynamic function __constructor__(pmin: <none>, pmax: other, _: other) {
    pmin = if (pmin == null) {
      -1;
    } else {
      pmin;
    };
    pmax = if (pmax == null) {
      -1;
    } else {
      pmax;
    };
    this.message = messsage;
    this.pmin = pmin;
    if (0 > pmax) {
    }
    this.pmax = pmax;
  }
}

class domkit.Error {
  var message: <none>;
  var pmin: Int;
  var pmax: Int;

  static function __constructor__(messsage: domkit.Error, pmin: <none>, pmax: other, _: other) {
    pmin = if (pmin == null) {
      -1;
    } else {
      pmin;
    };
    pmax = if (pmax == null) {
      -1;
    } else {
      pmax;
    };
    this.message = messsage;
    this.pmin = pmin;
    if (0 > pmax) {
    }
    this.pmax = pmax;
  }

  function toString(): <none> {
    // __add__@21
    // __add__@21
    var msg = "UIKitError(" + this.message + ")";
    if (0 > this.pmin) {
      return msg;
    }
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    msg = msg + " " + this.pmin;
    if (this.pmax == this.pmin) {
      return msg;
    }
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    msg = msg + ":" + this.pmax - this.pmin;
    return msg;
  }

  function __string(): hl.Bytes {
    // toString@18086
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

