// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class domkit.BytesCell {
  var bytes: hl.Bytes;
  var value: Dynamic;
  var next: domkit.BytesCell;

  static function __constructor__(bytes: domkit.BytesCell, value: hl.Bytes, next: Dynamic, _: domkit.BytesCell) {
    this.bytes = bytes;
    this.value = value;
    this.next = next;
  }
}

