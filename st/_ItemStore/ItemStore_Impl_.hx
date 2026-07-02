// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class st._ItemStore.ItemStore_Impl_ {

  static function keyValueIterator(this: hl.types.ArrayObj): haxe.iterators.ArrayKeyValueIterator {
    return new haxe.iterators.ArrayKeyValueIterator@8830(this);
  }

  static function add(this: hl.types.ArrayObj, item: st.ItemBase, count: other) {
    count = if (count == null) {
      1;
    } else {
      count;
    };
    if (0 > count) {
      // thrown@23
      throw thrown("assert")
    }
    if (count == 0) {
      return;
    }
    while (this.length > 0) {
      if (this.length <= 0) {
        var it = null;
      }
      it = this.array[0];
      0++;
      if (it.it.inf(item)) {
        it.count = it.count + count;
        return;
      }
    }
    // push@64
  }

  static function sortByName(this: hl.types.ArrayObj) {
    // closure : <none>@21689
    if ((a: st.ItemAmount, b: st.ItemAmount) -> {
      // getInfo@6670
      // toLowerCase@1
      var nameA = a.it.getInfo().name.toLowerCase();
      // getInfo@6670
      // toLowerCase@1
      var nameB = b.it.getInfo().name.toLowerCase();
      if (nameB > nameA) {
        return -1;
      }
      if (nameA > nameB) {
        return 1;
      }
      return 0;
    } == null) {
    } else {
      // closure : <none>@21406
    }
    // sort@68
    this.sort((a: st.ItemAmount, b: st.ItemAmount) -> {
      // getInfo@6670
      // toLowerCase@1
      var nameA = a.it.getInfo().name.toLowerCase();
      // getInfo@6670
      // toLowerCase@1
      var nameB = b.it.getInfo().name.toLowerCase();
      if (nameB > nameA) {
        return -1;
      }
      if (nameA > nameB) {
        return 1;
      }
      return 0;
    }.<none>);
  }

  static function sort(this: hl.types.ArrayObj, f: Function) {
    if (f == null) {
    } else {
      // closure : <none>@21406
    }
    // sort@68
    this.sort(f.<none>);
  }

  static function getDistinctCount(this: hl.types.ArrayObj): Int {
    return this.length;
  }

  static function iterator(this: hl.types.ArrayObj): haxe.iterators.ArrayIterator {
    return new haxe.iterators.ArrayIterator@8845(this);
  }

  static function getDiff(from: hl.types.ArrayObj, to: hl.types.ArrayObj, added: hl.types.ArrayObj, removed: hl.types.ArrayObj) {
    // clear@21675
    clear(added);
    // clear@21675
    clear(removed);
    var row = new haxe.iterators.ArrayIterator@8845(to);
    while (row.hasNext()) {
      row = row.next();
      // add@20254
      add(added, row.it, row.count);
    }
    row = new haxe.iterators.ArrayIterator@8845(from);
    while (row.hasNext()) {
      row = row.next();
      // getCount@21682
      if (getCount(added, row.it) > row.count) {
        var cons = row.count;
      }
      cons = getCount(added, row.it);
      // remove@21681
      var rem = row.count - reg16;
      if (rem > 0) {
        // add@20254
        add(removed, row.it, rem);
      }
    }
  }

  static function clear(this: hl.types.ArrayObj) {
    // resize@83
    this.resize(0);
  }

  static function remove(this: hl.types.ArrayObj, item: st.ItemBase, count: other): Bool {
    count = if (count == null) {
      1;
    } else {
      count;
    };
    if (0 > count) {
      // thrown@23
      throw thrown("assert")
    }
    if (count == 0) {
      return true;
    }
    while (this.length > 0) {
      if (this.length <= 0) {
        var it = null;
      }
      it = this.array[0];
      0++;
      if (it.it.inf(item)) {
        if (count > it.count) {
          return false;
        }
        it.count = it.count - count;
        if (it.count == 0) {
          // remove@74
        }
        return true;
      }
    }
    return false;
  }

  static function getCount(this: hl.types.ArrayObj, item: st.ItemBase): Int {
    while (this.length > 0) {
      if (this.length <= 0) {
        var it = null;
      }
      it = this.array[0];
      0++;
      if (it.it.inf(item)) {
        return it.count;
      }
    }
    return 0;
  }

  static function fromArray(arr: hl.types.ArrayDyn): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    while (arr.get_length() > 0) {
      // get_length@552
      var v = arr.array(0);
      0++;
      // push@64
    }
    return <none>(alloc_array([missing expr], 0));
  }

  static function concat(this: hl.types.ArrayObj, items: hl.types.ArrayObj): hl.types.ArrayObj {
    // clone@21684
    var v = clone(this);
    // append@21683
    append(v, items);
    return v;
  }

  static function getWeight(this: hl.types.ArrayObj, item: st.ItemBase): Float {
    if (item == null) {
      var tot = 0;
      while (this.length > 0) {
        if (this.length <= 0) {
          var c = null;
        }
        c = this.array[0];
        0++;
        // get_storage@6660
        tot = tot + c.it.get_storage() * c.count;
      }
      return tot;
    }
    while (this.length > 0) {
      if (this.length <= 0) {
        c = null;
      }
      c = this.array[0];
      0++;
      if (c.it.inf(item)) {
        // get_storage@6660
        return c.it.get_storage() * c.count;
      }
    }
    return 0;
  }

  static function append(this: hl.types.ArrayObj, items: hl.types.ArrayObj) {
    while (items.length > 0) {
      if (items.length <= 0) {
        var i = null;
      }
      i = items.array[0];
      0++;
      // add@20254
      add(this, i.it, i.count);
    }
  }

  static function toArray(this: hl.types.ArrayObj): hl.types.ArrayObj {
    return this;
  }

  static function isEmpty(this: hl.types.ArrayObj): Bool {
    if (this.length == 0) {
    }
    return false;
  }

  static function offset(this: hl.types.ArrayObj, item: st.ItemBase, delta: Int, keepZero: Bool) {
    while (this.length > 0) {
      if (this.length <= 0) {
        var it = null;
      }
      it = this.array[0];
      0++;
      if (it.it.inf(item)) {
        it.count = it.count + delta;
        if (it.count == 0) {
          if (!keepZero) {
            // remove@74
          }
        }
        return;
      }
    }
    if (delta == 0) {
    }
    if (keepZero) {
      // push@64
    }
  }

  static function _hx_new(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    return <none>(alloc_array([missing expr], 0));
  }

  static function clone(this: hl.types.ArrayObj): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    while (this.length > 0) {
      if (this.length <= 0) {
        var it = null;
      }
      it = this.array[0];
      0++;
      // push@64
    }
    return <none>(alloc_array([missing expr], 0));
  }
}

