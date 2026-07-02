// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class h3d.mat.Stencil {
  var maskBits: Int;
  var opBits: Int;
  var readMask: Int;
  var writeMask: Int;
  var reference: Int;
  var frontTest: other;
  var frontPass: other;
  var frontSTfail: other;
  var frontDPfail: other;
  var backTest: other;
  var backPass: other;
  var backSTfail: other;
  var backDPfail: other;
  static var readMask_bits: Int;
  static var readMask_offset: Int;
  static var readMask_mask: Int;
  static var writeMask_bits: Int;
  static var writeMask_offset: Int;
  static var writeMask_mask: Int;
  static var reference_bits: Int;
  static var reference_offset: Int;
  static var reference_mask: Int;
  static var frontTest_bits: Int;
  static var frontTest_offset: Int;
  static var frontTest_mask: Int;
  static var frontPass_bits: Int;
  static var frontPass_offset: Int;
  static var frontPass_mask: Int;
  static var frontSTfail_bits: Int;
  static var frontSTfail_offset: Int;
  static var frontSTfail_mask: Int;
  static var frontDPfail_bits: Int;
  static var frontDPfail_offset: Int;
  static var frontDPfail_mask: Int;
  static var backTest_bits: Int;
  static var backTest_offset: Int;
  static var backTest_mask: Int;
  static var backPass_bits: Int;
  static var backPass_offset: Int;
  static var backPass_mask: Int;
  static var backSTfail_bits: Int;
  static var backSTfail_offset: Int;
  static var backSTfail_mask: Int;
  static var backDPfail_bits: Int;
  static var backDPfail_offset: Int;
  static var backDPfail_mask: Int;

  static function getReference(v: Int): Int {
    return v >> 16 && 255;
  }

  static function getBackDPfail(v: Int): Int {
    return v >> 21 && 7;
  }

  static function getReadMask(v: Int): Int {
    return v && 255;
  }

  static function getFrontDPfail(v: Int): Int {
    return v >> 9 && 7;
  }

  static function getFrontPass(v: Int): Int {
    return v >> 3 && 7;
  }

  static function __constructor__(_: h3d.mat.Stencil) {
    this.opBits = 0;
    this.maskBits = 0;
    // setOp@3510
    this.setOp([unknown enum variant], [unknown enum variant], [unknown enum variant]);
    // setFunc@3511
    setFunc(this, [unknown enum variant], null, null, null);
  }

  static function getWriteMask(v: Int): Int {
    return v >> 8 && 255;
  }

  static function getBackTest(v: Int): Int {
    return v >> 12 && 7;
  }

  static function getBackSTfail(v: Int): Int {
    return v >> 18 && 7;
  }

  static function getBackPass(v: Int): Int {
    return v >> 15 && 7;
  }

  static function getFrontTest(v: Int): Int {
    return v && 7;
  }

  static function getFrontSTfail(v: Int): Int {
    return v >> 6 && 7;
  }

  function setFront(dpfail: other, pass: other, _: other) {
    // set_frontSTfail@3519
    // set_frontDPfail@3520
    // set_frontPass@3518
  }

  function setBack(dpfail: other, pass: other, _: other) {
    // set_backSTfail@3523
    // set_backDPfail@3524
    // set_backPass@3522
  }

  function setOp(dpfail: other, pass: other, _: other) {
    // setFront@3508
    this.setFront(stfail, dpfail, pass);
    // setBack@3509
    this.setBack(stfail, dpfail, pass);
  }

  function setFunc(reference: other, readMask: other, writeMask: other, _: other) {
    reference = if (reference == null) {
      0;
    } else {
      reference;
    };
    readMask = if (readMask == null) {
      255;
    } else {
      readMask;
    };
    writeMask = if (writeMask == null) {
      255;
    } else {
      writeMask;
    };
    // set_backTest@3521
    // set_frontTest@3517
    // set_reference@3516
    // set_readMask@3514
    // set_writeMask@3515
  }

  function clone(): h3d.mat.Stencil {
    var s = new h3d.mat.Stencil@688();
    s.opBits = this.opBits;
    s.maskBits = this.maskBits;
    // set_readMask@3514
    // set_writeMask@3515
    // set_reference@3516
    // set_frontTest@3517
    // set_frontPass@3518
    // set_frontSTfail@3519
    // set_frontDPfail@3520
    // set_backTest@3521
    // set_backPass@3522
    // set_backSTfail@3523
    // set_backDPfail@3524
    return s;
  }

  function load(_: h3d.mat.Stencil) {
    this.opBits = s.opBits;
    this.maskBits = s.maskBits;
    // set_readMask@3514
    // set_writeMask@3515
    // set_reference@3516
    // set_frontTest@3517
    // set_frontPass@3518
    // set_frontSTfail@3519
    // set_frontDPfail@3520
    // set_backTest@3521
    // set_backPass@3522
    // set_backSTfail@3523
    // set_backDPfail@3524
  }

  function set_readMask(_: Int): Int {
    this.maskBits = this.maskBits && -256 || v && 255;
    this.readMask = v;
    return v;
  }

  function set_writeMask(_: Int): Int {
    this.maskBits = this.maskBits && -65281 || v && 255 << 8;
    this.writeMask = v;
    return v;
  }

  function set_reference(_: Int): Int {
    this.maskBits = this.maskBits && -16711681 || v && 255 << 16;
    this.reference = v;
    return v;
  }

  function set_frontTest(_: other): other {
    this.opBits = this.opBits && -8 || v.constructorIndex;
    this.frontTest = v;
    return v;
  }

  function set_frontPass(_: other): other {
    this.opBits = this.opBits && -57 || v.constructorIndex << 3;
    this.frontPass = v;
    return v;
  }

  function set_frontSTfail(_: other): other {
    this.opBits = this.opBits && -449 || v.constructorIndex << 6;
    this.frontSTfail = v;
    return v;
  }

  function set_frontDPfail(_: other): other {
    this.opBits = this.opBits && -3585 || v.constructorIndex << 9;
    this.frontDPfail = v;
    return v;
  }

  function set_backTest(_: other): other {
    this.opBits = this.opBits && -28673 || v.constructorIndex << 12;
    this.backTest = v;
    return v;
  }

  function set_backPass(_: other): other {
    this.opBits = this.opBits && -229377 || v.constructorIndex << 15;
    this.backPass = v;
    return v;
  }

  function set_backSTfail(_: other): other {
    this.opBits = this.opBits && -1835009 || v.constructorIndex << 18;
    this.backSTfail = v;
    return v;
  }

  function set_backDPfail(_: other): other {
    this.opBits = this.opBits && -14680065 || v.constructorIndex << 21;
    this.backDPfail = v;
    return v;
  }

  function loadOpBits(_: Int) {
    this.opBits = bits;
    // createEnumIndex@16371
    // set_frontTest@3517
    // createEnumIndex@16371
    // set_frontPass@3518
    // createEnumIndex@16371
    // set_frontSTfail@3519
    // createEnumIndex@16371
    // set_frontDPfail@3520
    // createEnumIndex@16371
    // set_backTest@3521
    // createEnumIndex@16371
    // set_backPass@3522
    // createEnumIndex@16371
    // set_backSTfail@3523
    // createEnumIndex@16371
    // set_backDPfail@3524
  }

  function loadMaskBits(_: Int) {
    this.maskBits = bits;
    // set_readMask@3514
    // set_writeMask@3515
    // set_reference@3516
  }
}

