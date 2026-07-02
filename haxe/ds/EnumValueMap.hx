// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class haxe.ds.EnumValueMap extends haxe.ds.BalancedTree {
  var sortIndices: haxe.ds.ObjectMap;
  var sortIndicesCounter: Int;
  var : other;

  static function __constructor__(_: haxe.ds.EnumValueMap) {
    this.sortIndicesCounter = 0;
    this.sortIndices = new haxe.ds.ObjectMap@347();
    // __constructor__@13589
    __constructor__(this);
  }

  function compare(_tmp_k2: Dynamic, _: Dynamic): Int {
    // enumIndex@16379
    // enumIndex@16379
    var d = enumIndex(_tmp_k1) - enumIndex(_tmp_k2);
    if (d != 0) {
      return d;
    }
    // enum_parameters@16380
    var a1 = enum_parameters(_tmp_k1);
    // enum_parameters@16380
    var a2 = enum_parameters(_tmp_k2);
    var ld = a1.length - a2.length;
    if (ld != 0) {
      return ld;
    }
    while (a1.length > 0) {
      var i = 0;
      i++;
      // compareArg@13592
      d = this.compareArg(a1[i], a2[i]);
      if (d != 0) {
        return d;
      }
    }
    return 0;
  }

  function getSortIndex(_: Dynamic): other {
    // exists@2569
    if (this.sortIndices.exists(v)) {
      // get@2568
      return this.sortIndices.get(v);
    }
    var sort = this.sortIndicesCounter;
    sort++;
    this.sortIndicesCounter = sort;
    // set@2567
    this.sortIndices.set(v, sort);
    return sort;
  }

  function compareArg(v2: Dynamic, _: Dynamic): Int {
    // typeof@15985
    var vt1 = typeof(v1);
    // typeof@15985
    var vt2 = typeof(v1);
    switch (vt1.constructorIndex) {
      default:
        // dyn_compare@16406
        return dyn_compare(vt1.constructorIndex, vt2.constructorIndex);
        if (vt2.constructorIndex == 0) {
          return 0;
        }
        // dyn_compare@16406
        return dyn_compare(vt1.constructorIndex, vt2.constructorIndex);
        if (vt2.constructorIndex == 1) {
          // dyn_compare@16406
          return dyn_compare(v1, v2);
        }
        // dyn_compare@16406
        return dyn_compare(vt1.constructorIndex, vt2.constructorIndex);
        if (vt2.constructorIndex == 3) {
          // dyn_compare@16406
          return dyn_compare(v1, v2);
        }
        // dyn_compare@16406
        return dyn_compare(vt1.constructorIndex, vt2.constructorIndex);
        if (vt2.constructorIndex == 4) {
          // dyn_compare@16406
          return dyn_compare(v1, v2);
        }
        // dyn_compare@16406
        return dyn_compare(vt1.constructorIndex, vt2.constructorIndex);
        if (vt2.constructorIndex == 5) {
          // getSortIndex@13591
          // getSortIndex@13591
          // dyn_compare@16406
          return dyn_compare(this.getSortIndex(v1), this.getSortIndex(v2));
        }
        // dyn_compare@16406
        return dyn_compare(vt1.constructorIndex, vt2.constructorIndex);
        if (vt2.constructorIndex == 6) {
          // string@388
          // __add__@21
          // __add__@21
          // string@388
          // __add__@21
          // thrown@23
          throw thrown("Unsupported comparison types: " + string(vt1) + " " + string(vt2))
        }
        // dyn_compare@16406
        return dyn_compare(vt1.constructorIndex, vt2.constructorIndex);
        if (vt1.0 == $String) {
          if (vt2.constructorIndex == 7) {
            if (vt2.0 == $String) {
              // dyn_compare@16406
              return dyn_compare(v1, v2);
            }
            // getSortIndex@13591
            // getSortIndex@13591
            // dyn_compare@16406
            return dyn_compare(this.getSortIndex(v1), this.getSortIndex(v2));
          }
          // dyn_compare@16406
          return dyn_compare(vt1.constructorIndex, vt2.constructorIndex);
        }
        if (vt2.constructorIndex == 7) {
          // getSortIndex@13591
          // getSortIndex@13591
          // dyn_compare@16406
          return dyn_compare(this.getSortIndex(v1), this.getSortIndex(v2));
        }
        // dyn_compare@16406
        return dyn_compare(vt1.constructorIndex, vt2.constructorIndex);
        if (vt2.constructorIndex == 8) {
          // compare@13590
          return this.compare(v1, v2);
        }
        // dyn_compare@16406
        return dyn_compare(vt1.constructorIndex, vt2.constructorIndex);
        if (vt2.constructorIndex == 9) {
          // string@388
          // __add__@21
          // __add__@21
          // string@388
          // __add__@21
          // thrown@23
          throw thrown("Unsupported comparison types: " + string(vt1) + " " + string(vt2))
        }
        // dyn_compare@16406
        return dyn_compare(vt1.constructorIndex, vt2.constructorIndex);
    }
  }

  function copy(): haxe.ds.BalancedTree {
    var copied = new haxe.ds.EnumValueMap@2251();
    copied.root = this.root;
    return copied;
  }
}

class haxe.ds.$EnumValueMap extends hl.Class {

  dynamic function __constructor__() {
    this.sortIndicesCounter = 0;
    this.sortIndices = new haxe.ds.ObjectMap@347();
    // __constructor__@13589
    __constructor__(this);
  }
}

