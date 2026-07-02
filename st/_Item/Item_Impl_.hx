// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class st._Item.Item_Impl_ {
  static var getCache_CACHE: haxe.ds.StringMap;

  static function isTypeMatching(type1: other, type2Kind: <none>): Bool {
    while (type1 != null) {
      if (type1.id == type2Kind) {
        return true;
      }
      // get_parent@1599
      type1 = get_parent(type1);
    }
    return false;
  }

  static function _getTag(inf: other, g: Int, opt: other): <none> {
    opt = if (opt == null) {
      false;
    } else {
      opt;
    };
    if (inf.props.tags != null) {
      while (inf.props.tags.length > 0) {
        reg7++;
        if (inf.props.tags.length <= 0) {
          var ti = null;
        }
        ti = inf.props.tags.array[0];
        // get_tag@1547
        if (get_tag(ti).group == g) {
          return ti.tag;
        }
      }
    }
    if (inf.props.tag != null) {
      // get_tag@1462
      if (get_tag(inf.props).group == g) {
        return inf.props.tag;
      }
    }
    if (!opt) {
      // string@388
      // __add__@21
      if (_Data.$ItemTag_group_Impl_.NAMES.length <= g) {
      }
      // __add__@21
      // thrown@23
      throw thrown(string(inf) + " is missing tag group #" + _Data.$ItemTag_group_Impl_.NAMES.array[g])
    }
    return null;
  }

  static function isItemOfType(kind: <none>, type: <none>): Bool {
    // get@532
    var item = $Data.item.byId.get(kind);
    // get_type@1433
    // isTypeMatching@14417
    return isTypeMatching(get_type(item), type);
  }

  static function _hx_new(kind: <none>): st.ItemBase {
    if (kind == null) {
    } else {
      // getCache@17608
    }
    return getCache(kind);
  }

  static function _getTags(inf: other): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var tags = <none>(alloc_array([missing expr], 0));
    if (inf.props.tag != null) {
      // push@64
    }
    if (inf.props.tags != null) {
      while (inf.props.tags.length > 0) {
        reg9++;
        if (inf.props.tags.length <= 0) {
          var ti = null;
        }
        ti = inf.props.tags.array[0];
        // indexOf@75
        if (0 > tags.indexOf(ti.tag, null)) {
          // push@64
        }
      }
    }
    return tags;
  }

  static function _equals(this: st.ItemBase, it: st.ItemBase): Bool {
    if (it == null) {
      if (this == null) {
      }
      return false;
    }
    if (this == null) {
      if (it == null) {
      }
      return false;
    }
    // thrown@23
    throw thrown("Cannot compare two items using references, use `isSame`")
  }

  static function fromKind(k: <none>): st.ItemBase {
    if (k == null) {
    } else {
      // getCache@17608
    }
    return getCache(k);
  }

  static function _hasTag(inf: other, t: <none>): Bool {
    if (inf.props.tags != null) {
      while (inf.props.tags.length > 0) {
        reg5++;
        if (inf.props.tags.length <= 0) {
          var ti = null;
        }
        ti = inf.props.tags.array[0];
        if (ti.tag == t) {
          return true;
        }
      }
    }
    if (inf.props.tag == t) {
    }
    return false;
  }

  static function getCache(k: <none>): st.ItemBase {
    // get@532
    var it = st._Item.$Item_Impl_.getCache_CACHE.get(k);
    if (it == null) {
      it = new st.ItemBase@1033(k);
      // set@533
      st._Item.$Item_Impl_.getCache_CACHE.set(k, it);
    }
    return it;
  }
}

