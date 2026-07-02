// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class st.dat._EquippedShipItem.ID_Impl_ {

  static function getSubIndex(this: Int): Int {
    return this && 15;
  }

  static function fromModel(pieceId: Int, isModule: Bool): Int {
    if (0 > pieceId) {
      // thrown@23
      throw thrown("Invalid piece ID")
    }
    var id = pieceId << 4;
    if (isModule) {
      id++;
    }
    return id;
  }

  static function isModule(this: Int): Bool {
    if (this && 15 > 0) {
    }
    return false;
  }

  static function toString(this: Int): <none> {
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    return "(" + this >> 4 + ":" + this && 15 + ")";
  }

  static function _hx_new(i: Int): Int {
    return i;
  }

  static function getPieceID(this: Int): Int {
    return this >> 4;
  }
}

