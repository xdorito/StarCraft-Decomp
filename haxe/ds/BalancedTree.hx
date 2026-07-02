// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.ds.BalancedTree {
  var root: haxe.ds.TreeNode;
  var : other;

  static function __constructor__(_: haxe.ds.BalancedTree) {}

  static function iteratorLoop(node: haxe.ds.TreeNode, acc: hl.types.ArrayDyn) {
    if (node != null) {
      // iteratorLoop@13588
      iteratorLoop(node.left, acc);
      // push@559
      // iteratorLoop@13588
      iteratorLoop(node.right, acc);
    }
  }

  function set(value: Dynamic, _: Dynamic) {
    // setLoop@13577
    this.root = this.setLoop(key, value, this.root);
  }

  function get(_: Dynamic): Dynamic {
    var node = this.root;
    while (node != null) {
      var c = this.compare(key, node.key);
      if (c == 0) {
        return node.value;
      }
      if (0 > c) {
        node = node.left;
      }
      node = node.right;
    }
    return null;
  }

  function remove(_: Dynamic): Bool {
    try {
      // removeLoop@13578
      this.root = this.removeLoop(reg2, this.root);
      return true;
    }
    // caught@2493
    // isOfType@387
    if (isOfType(caught(key).__exceptionMessage(), $String)) {
      return false;
    }
    throw key
  }

  function exists(_: Dynamic): Bool {
    var node = this.root;
    while (node != null) {
      var c = this.compare(key, node.key);
      if (c == 0) {
        return true;
      }
      if (0 > c) {
        node = node.left;
      }
      node = node.right;
    }
    return false;
  }

  function iterator(): other {
    // alloc_array@333
    // <none>@334
    // alloc@626
    var ret = alloc(<none>(alloc_array([missing expr], 0)), true);
    // iteratorLoop@13588
    iteratorLoop(this.root, ret);
    return new haxe.iterators.ArrayIterator@8845(ret);
  }

  function keyValueIterator(): other {
    if (this. == null) {
    }
    return new haxe.iterators.MapKeyValueIterator@12961(this);
  }

  function keys(): other {
    // alloc_array@333
    // <none>@334
    // alloc@626
    var ret = alloc(<none>(alloc_array([missing expr], 0)), true);
    // keysLoop@13579
    this.keysLoop(this.root, ret);
    return new haxe.iterators.ArrayIterator@8845(ret);
  }

  function copy(): haxe.ds.BalancedTree {
    var copied = new haxe.ds.BalancedTree@2249();
    copied.root = this.root;
    return copied;
  }

  function setLoop(v: Dynamic, node: Dynamic, _: haxe.ds.TreeNode): haxe.ds.TreeNode {
    if (node == null) {
      return new haxe.ds.TreeNode@2250(null, k, v, null, null);
    }
    var c = this.compare(k, node.key);
    if (c == 0) {
      if (node == null) {
      }
      return new haxe.ds.TreeNode@2250(node.left, k, v, node.right, node._height);
    }
    if (0 > c) {
      return node.left;
    }
    return node.left;
  }

  function removeLoop(node: Dynamic, _: haxe.ds.TreeNode): haxe.ds.TreeNode {
    if (node == null) {
      // thrown@23
      throw thrown("Not_found")
    }
    var c = this.compare(k, node.key);
    if (c == 0) {
      // merge@13580
      return this.merge(node.left, node.right);
    }
    if (0 > c) {
      // removeLoop@13578
      // balance@13583
      return balance(this, this.removeLoop(k, node.left), node.key, node.value, node.right);
    }
    // removeLoop@13578
    // balance@13583
    return balance(this, node.left, node.key, node.value, this.removeLoop(k, node.right));
  }

  function keysLoop(acc: haxe.ds.TreeNode, _: hl.types.ArrayDyn) {
    if (node != null) {
      // keysLoop@13579
      this.keysLoop(node.left, acc);
      // push@559
      // keysLoop@13579
      this.keysLoop(node.right, acc);
    }
  }

  function merge(t2: haxe.ds.TreeNode, _: haxe.ds.TreeNode): haxe.ds.TreeNode {
    if (t1 == null) {
      return t2;
    }
    if (t2 == null) {
      return t1;
    }
    // minBinding@13581
    var t = this.minBinding(t2);
    // removeMinBinding@13582
    // balance@13583
    return balance(this, t1, t.key, t.value, this.removeMinBinding(t2));
  }

  function minBinding(_: haxe.ds.TreeNode): haxe.ds.TreeNode {
    if (t == null) {
      // thrown@23
      throw thrown("Not_found")
    }
    if (t.left == null) {
      return t;
    }
    // minBinding@13581
    return this.minBinding(t.left);
  }

  function removeMinBinding(_: haxe.ds.TreeNode): haxe.ds.TreeNode {
    if (t.left == null) {
      return t.right;
    }
    // removeMinBinding@13582
    // balance@13583
    return balance(this, this.removeMinBinding(t.left), t.key, t.value, t.right);
  }

  function balance(k: haxe.ds.TreeNode, v: Dynamic, r: Dynamic, _: haxe.ds.TreeNode): haxe.ds.TreeNode {
    var hl = if (l == null) {
      0;
    } else {
      l._height;
    };
    var hr = if (r == null) {
      0;
    } else {
      r._height;
    };
    if (hl > hr + 2) {
      if (l.left == null) {
      }
      if (l.right == null) {
      }
      if (l.right._height <= l.left._height) {
        return [missing expr];
      }
      return [missing expr];
    }
    if (hr > hl + 2) {
      if (r.right == null) {
      }
      if (r.left == null) {
      }
      if (r.right._height > r.left._height) {
        return [missing expr];
      }
      return [missing expr];
    }
    if (hl > hr) {
    }
    return new haxe.ds.TreeNode@2250(l, k, v, r, hr + 1);
  }

  function compare(k2: Dynamic, _: Dynamic): Int {
    // dyn_compare@16406
    return dyn_compare(k1, k2);
  }

  function toString(): <none> {
    if (this.root == null) {
      return "[]";
    }
    // toString@13594
    // __add__@21
    // __add__@21
    return "[" + this.root.toString() + "]";
  }

  function clear() {
    this.root = null;
  }

  function __string(): hl.Bytes {
    // toString@13585
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

class haxe.ds.TreeNode {
  var left: haxe.ds.TreeNode;
  var right: haxe.ds.TreeNode;
  var key: Dynamic;
  var value: Dynamic;
  var _height: Int;

  static function __constructor__(l: haxe.ds.TreeNode, k: haxe.ds.TreeNode, v: Dynamic, r: Dynamic, h: haxe.ds.TreeNode, _: other) {
    h = if (h == null) {
      -1;
    } else {
      h;
    };
    this.left = l;
    this.key = k;
    this.value = v;
    this.right = r;
    if (h == -1) {
      if (this.left == null) {
      }
      if (this.right == null) {
      }
      if (this.left._height > this.right._height) {
        if (this.left == null) {
        }
      } else {
        if (this.right == null) {
        }
      }
      this._height = this.right._height + 1;
    } else {
      this._height = h;
    }
  }

  function toString(): <none> {
    if (this.left == null) {
    } else {
      // toString@13594
      // string@388
      // __add__@21
    }
    // string@388
    // __add__@21
    // __add__@21
    // string@388
    // __add__@21
    // __add__@21
    if (this.right == null) {
    } else {
      // toString@13594
      // string@388
      // __add__@21
    }
    // __add__@21
    return string(this.left.toString()) + ", " + "" + string(this.key) + " => " + string(this.value) + ", " + string(this.right.toString());
  }

  function __string(): hl.Bytes {
    // toString@13594
    if (this.toString() == null) {
    }
    return this.toString().bytes;
  }
}

class haxe.ds.$BalancedTree extends hl.Class {

  dynamic function __constructor__() {}

  dynamic function iteratorLoop(acc: hl.types.ArrayDyn) {
    if (node != null) {
      // iteratorLoop@13588
      iteratorLoop(node.left, acc);
      // push@559
      // iteratorLoop@13588
      iteratorLoop(node.right, acc);
    }
  }
}

class haxe.ds.$TreeNode extends hl.Class {

  dynamic function __constructor__(k: haxe.ds.TreeNode, v: Dynamic, r: Dynamic, h: haxe.ds.TreeNode, _: other) {
    h = if (h == null) {
      -1;
    } else {
      h;
    };
    this.left = l;
    this.key = k;
    this.value = v;
    this.right = r;
    if (h == -1) {
      if (this.left == null) {
      }
      if (this.right == null) {
      }
      if (this.left._height > this.right._height) {
        if (this.left == null) {
        }
      } else {
        if (this.right == null) {
        }
      }
      this._height = this.right._height + 1;
    } else {
      this._height = h;
    }
  }
}

