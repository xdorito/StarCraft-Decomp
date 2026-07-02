// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.ds._List.ListNode {
  var item: Dynamic;
  var next: haxe.ds._List.ListNode;

  static function __constructor__(item: haxe.ds._List.ListNode, next: Dynamic, _: haxe.ds._List.ListNode) {
    this.item = item;
    this.next = next;
  }
}

