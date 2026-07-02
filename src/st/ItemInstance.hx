// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

// <failed to decompile class st.ItemInstance>

class st.$ItemInstance extends hl.Class {
  var __clid: Int;

  dynamic function itemHasPatchEffectAttribute(attrib: <none>): Bool {
    if (inf != null) {
    }
    if (null != null) {
    }
    var effects = if (null != null) {
      null;
    } else {
      // alloc_array@333
      // <none>@334
      <none>(alloc_array([missing expr], 0));
    };
    while (effects.length > 0) {
      reg10++;
      if (effects.length <= 0) {
        var row = null;
      }
      row = effects.array[0];
      // get_attribute@1556
      if (get_attribute(row).id == attrib) {
        return true;
      }
    }
    return false;
  }

  dynamic function getPatchedValue(effect: other): Float {
    var value = if (effect.percent) {
      var multiplier = 1 + effect.value / 100;
      baseValue * multiplier;
    } else {
      baseValue + effect.value;
    };
    return value;
  }

  dynamic function isSamePatches(pa2: hl.types.ArrayBytes_hl_GUID): Bool {
    if (pa1 == null) {
      if (pa2 != null) {
      }
      if (pa2.length != 0) {
      }
      return true;
    }
    if (pa2 == null) {
      if (pa1 != null) {
      }
      if (pa1.length != 0) {
      }
      return true;
    }
    if (pa1.length != pa2.length) {
      return false;
    }
    while (pa1.length > 0) {
      var i = 0;
      i++;
      if (pa1.length <= i) {
      }
      if (pa2.length <= i) {
      }
      if (pa1.bytes[i << 3] != pa2.bytes[i << 3]) {
        return false;
      }
    }
    return true;
  }

  dynamic function isShipSimilar(ib: st.ItemBase): Bool {
    // getKind@6667
    // getKind@6667
    if (ia.getKind() == ib.getKind()) {
      // isSamePatches@10534
    }
    if (isSamePatches(ia.<field12>(), ib.<field12>())) {
    }
    return false;
  }

  dynamic function create(remainingDurability: other, patches: hl.types.ArrayBytes_hl_GUID): st.ItemInstance {
    var i = new st.ItemInstance@1035([missing expr]);
    if (remainingDurability != null) {
    }
    if (i.obj != null) {
    }
    i.remainingDurability = it.<field7>();
    if (patches != null) {
    }
    if (patches.length > 0) {
      if (patches == null) {
      }
      if (i.obj != null) {
      }
      if (i.patches != null) {
        // unbindHost@6885
        i.patches.unbindHost();
      }
      i.patches = new hxbit.ArrayProxyData@935(patches);
      if (new hxbit.ArrayProxyData@935(patches) != null) {
        if (i == null) {
        } else {
          if (i. == null) {
            i. = i;
          }
        }
        // bindHost@6884
        new hxbit.ArrayProxyData@935(patches).bindHost(i, 0);
      }
    } else {
      var p = it.<field12>();
      if (p.length > 0) {
        // copy@112
        if (p.copy() == null) {
        }
        if (i.obj != null) {
        }
        if (i.patches != null) {
          // unbindHost@6885
          i.patches.unbindHost();
        }
        i.patches = new hxbit.ArrayProxyData@935(p.copy());
        if (new hxbit.ArrayProxyData@935(p.copy()) != null) {
          if (i == null) {
          } else {
            if (i. == null) {
              i. = i;
            }
          }
          // bindHost@6884
          new hxbit.ArrayProxyData@935(p.copy()).bindHost(i, 0);
        }
      }
    }
    return i;
  }

  dynamic function __constructor__(_: <none>) {
    // __constructor__@10500
    __constructor__(this, kind);
    // getDurability@6676
    if (this.obj != null) {
    }
    this.remainingDurability = this.getDurability();
  }
}

class st.$PatchResult extends hl.Enum {
  var Duplicate: other;
  var NegativeMatch: other;
  var NoPositiveMatch: other;
  var NotAPatch: other;
  var NotEnoughIngredients: other;
  var NotEnoughSlots: other;
  var Success: other;

  dynamic function ExistingAttribute(): other {
    return ExistingAttribute(reg0);
  }
}

