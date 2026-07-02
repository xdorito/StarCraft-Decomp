// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.ds.List {
  var h: haxe.ds._List.ListNode;
  var q: haxe.ds._List.ListNode;
  var length: Int;

  static function __constructor__(_: haxe.ds.List) {
    this.length = 0;
  }

  function add(_: Dynamic) {
    var x = new haxe.ds._List.ListNode@326(item, null);
    if (this.h == null) {
      this.h = x;
    } else {
      this.q.next = x;
    }
    this.q = x;
    this.length++;
    this.length = this.length;
  }

  function push(_: Dynamic) {
    var x = new haxe.ds._List.ListNode@326(item, this.h);
    this.h = x;
    if (this.q == null) {
      this.q = x;
    }
    this.length++;
    this.length = this.length;
  }

  function pop(): Dynamic {
    if (this.h == null) {
      return null;
    }
    var x = this.h.item;
    this.h = this.h.next;
    if (this.h == null) {
      this.q = null;
    }
    this.length--;
    this.length = this.length;
    return x;
  }

  function remove(_: Dynamic): Bool {
    var prev = null;
    var l = this.h;
    while (l != null) {
      if (l.item == v) {
        if (prev == null) {
          this.h = l.next;
        }
        prev.next = l.next;
        if (this.q == l) {
          this.q = prev;
        }
        this.length--;
        this.length = this.length;
        return true;
      }
      prev = l;
      l = prev.next;
    }
    return false;
  }

  function iterator(): haxe.ds._List.ListIterator {
    return new haxe.ds._List.ListIterator@24639(this.h);
  }

  function join(_: <none>): <none> {
    var s = new StringBuf@3665();
    var first = true;
    var l = this.h;
    while (l != null) {
      if (first) {
        first = false;
      }
      // add@377
      s.add(sep);
      // add@377
      s.add(l.item);
      l = l.next;
    }
    // toString@380
    return s.toString();
  }
}

class haxe.ds._List.$ListNode extends hl.Class {

  dynamic function __constructor__(next: Dynamic, _: haxe.ds._List.ListNode) {
    this.item = item;
    this.next = next;
  }
}

class haxe.ds.$List extends hl.Class {

  dynamic function __constructor__() {
    this.length = 0;
  }
}

class haxe.ds._List.$ListIterator extends hl.Class {

  dynamic function __constructor__(_: haxe.ds._List.ListNode) {
    this.head = head;
  }
}

class haxe.ds._List.ListIterator {
  var head: haxe.ds._List.ListNode;

  static function __constructor__(head: haxe.ds._List.ListIterator, _: haxe.ds._List.ListNode) {
    this.head = head;
  }

  function hasNext(): Bool {
    if (this.head != null) {
    }
    return false;
  }

  function next(): Dynamic {
    var val = this.head.item;
    this.head = this.head.next;
    return val;
  }
}

