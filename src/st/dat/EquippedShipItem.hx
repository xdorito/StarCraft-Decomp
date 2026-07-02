// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class st.dat.EquippedShipItem extends st.ItemInstance {
  var disabledSkills: hxbit.ArrayProxyData;
  static var __clid: Int;

  static function __constructor__(kind: st.dat.EquippedShipItem, _: <none>) {
    // __constructor__@10538
    __constructor__(this, kind);
  }

  static function fromItemKind(itemKind: <none>): st.dat.EquippedShipItem {
    if (itemKind == null) {
    } else {
      // getCache@17608
    }
    // fromItem@10741
    return fromItem(getCache(itemKind));
  }

  static function fromItem(item: st.ItemBase): st.dat.EquippedShipItem {
    var instance = item.<field15>();
    var e = new st.dat.EquippedShipItem@1036([missing expr]);
    if (e.obj != null) {
    }
    e.remainingDurability = instance.remainingDurability;
    if (instance.patches != null) {
      // copy@22559
    }
    if (e.obj != null) {
    }
    if (e.patches != null) {
      // unbindHost@6885
      e.patches.unbindHost();
    }
    e.patches = null;
    if (null != null) {
      if (e == null) {
      } else {
        if (e. == null) {
          e. = e;
        }
      }
      // bindHost@6884
      null.bindHost(e, 0);
    }
    return e;
  }

  function toItem(): st.ItemBase {
    // needInstance@10504
    if (this.needInstance()) {
      // create@10533
      return create(this, null, null);
    }
    // toItemRaw@10505
    return this.toItemRaw();
  }

  function clone(): st.ItemInstance {
    var d = new st.dat.EquippedShipItem@1036([missing expr]);
    if (d.obj != null) {
    }
    d.remainingDurability = this.remainingDurability;
    if (this.patches != null) {
      // copy@22559
    }
    if (d.obj != null) {
    }
    if (d.patches != null) {
      // unbindHost@6885
      d.patches.unbindHost();
    }
    d.patches = null;
    if (null != null) {
      if (d == null) {
      } else {
        if (d. == null) {
          d. = d;
        }
      }
      // bindHost@6884
      null.bindHost(d, 0);
    }
    if (this.disabledSkills != null) {
      // copy@22559
    }
    if (d.obj != null) {
    }
    if (d.disabledSkills != null) {
      // unbindHost@6885
      d.disabledSkills.unbindHost();
    }
    d.disabledSkills = null;
    if (null != null) {
      if (d == null) {
      } else {
        if (d. == null) {
          d. = d;
        }
      }
      // bindHost@6884
      null.bindHost(d, 0);
    }
    return d;
  }

  function isSkillEnabled(user: <none>, _: st.Player): Bool {
    // getAvailability@10731
    if (this.getAvailability(user) != [unknown enum variant]) {
      return false;
    }
    if (this.disabledSkills == null) {
      return true;
    }
    // contains@73
    return !this.disabledSkills.array.contains(skill);
  }

  function getAvailability(_: st.Player): other {
    // isDestroyed@10513
    if (this.isDestroyed()) {
      return [unknown enum variant];
    }
    if (user != null) {
      if (user.progress != null) {
        while (st.dat.$XPTypes.requirementAttributes.length > 0) {
          if (st.dat.$XPTypes.requirementAttributes.length <= 0) {
            var reqAttrib = null;
          }
          reqAttrib = st.dat.$XPTypes.requirementAttributes.array[0];
          var i = 0;
          i++;
          // getAttribute@10521
          var requiredLevel = this.getAttribute(reqAttrib, null, null);
          if (st.dat.$XPTypes.attributes.length <= i) {
            var attrib = null;
          }
          attrib = st.dat.$XPTypes.attributes.array[i];
          // getAttribute@11331
          return [unknown enum variant];
        }
      }
    }
    return [unknown enum variant];
  }

  function setSkillEnabled(enabled: <none>, _: Bool) {
    if (enabled) {
      if (this.disabledSkills != null) {
        // remove@74
        if (this.disabledSkills.array.remove(skill)) {
          if (this.disabledSkills.obj != null) {
          }
        }
      }
    } else {
      if (this.disabledSkills == null) {
        // alloc_array@333
        // <none>@334
        if (<none>(alloc_array([missing expr], 0)) == null) {
        }
        if (this.obj != null) {
        }
        if (this.disabledSkills != null) {
          // unbindHost@6885
          this.disabledSkills.unbindHost();
        }
        this.disabledSkills = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
        if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) != null) {
          if (this. == null) {
            this. = this;
          }
          // bindHost@6884
          new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))).bindHost(this, 0);
        }
      }
      // indexOf@75
      if (0 > this.disabledSkills.array.indexOf(skill, null)) {
        // push@64
        if (this.disabledSkills.obj != null) {
        }
      }
    }
    // getSkillKinds@6674
    var availableSkills = this.getSkillKinds();
    if (this.disabledSkills != null) {
      while (this.disabledSkills.array.length > 0) {
        reg17--;
        if (this.disabledSkills.array.length <= reg17) {
        }
        // contains@73
        if (!availableSkills.contains(this.disabledSkills.array.array[reg17])) {
          // remove@74
          if (this.disabledSkills.array.remove(this.disabledSkills.array.array[reg17])) {
            if (this.disabledSkills.obj != null) {
            }
          }
        }
      }
    }
    if (this.disabledSkills != null) {
      if (this.disabledSkills.array.length == 0) {
        if (this.obj != null) {
        }
        if (this.disabledSkills != null) {
          // unbindHost@6885
          this.disabledSkills.unbindHost();
        }
        this.disabledSkills = null;
        if (null != null) {
          if (this. == null) {
            this. = this;
          }
          // bindHost@6884
          null.bindHost(this, 0);
        }
      }
    }
    if (this.obj != null) {
    }
  }

  function set_disabledSkills(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.obj != null) {
    }
    if (this.disabledSkills != null) {
      // unbindHost@6885
      this.disabledSkills.unbindHost();
    }
    this.disabledSkills = v;
    if (v != null) {
      if (this. == null) {
        this. = this;
      }
      // bindHost@6884
      v.bindHost(this, 0);
    }
    return v;
  }

  function getCLID(): Int {
    return st.dat.$EquippedShipItem.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@10528
    this.serialize(__ctx);
    if (this.disabledSkills == null) {
    }
    if (this.disabledSkills.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(this.disabledSkills.array.length + 1);
      while (this.disabledSkills.array.length > 0) {
        if (this.disabledSkills.array.length <= 0) {
        }
        0++;
        // addString@5139
        __ctx.addString(this.disabledSkills.array.array[0]);
      }
    }
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    // getSerializeSchema@10529
    var schema = this.getSerializeSchema(true);
    // push@64
    // push@64
    schema.isFinal = true;
    return schema;
  }

  function markReferences(from: Int, _: other) {}

  function clearReferences(_: Int) {}

  function unserialize(_: hxbit.Serializer) {
    // unserialize@10532
    this.unserialize(__ctx);
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg10++;
        // getString@5142
        var e0 = __ctx.getString();
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    if (this.obj != null) {
    }
    if (this.disabledSkills != null) {
      // unbindHost@6885
      this.disabledSkills.unbindHost();
    }
    this.disabledSkills = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
    if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) != null) {
      if (this. == null) {
        this. = this;
      }
      // bindHost@6884
      new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))).bindHost(this, 0);
    }
  }
}

class st.dat.$EquippedShipItem extends hl.Class {
  var __clid: Int;

  dynamic function __constructor__(_: <none>) {
    // __constructor__@10538
    __constructor__(this, kind);
  }

  dynamic function fromItemKind(): st.dat.EquippedShipItem {
    if (itemKind == null) {
    } else {
      // getCache@17608
    }
    // fromItem@10741
    return fromItem(getCache(itemKind));
  }

  dynamic function fromItem(): st.dat.EquippedShipItem {
    var instance = item.<field15>();
    var e = new st.dat.EquippedShipItem@1036([missing expr]);
    if (e.obj != null) {
    }
    e.remainingDurability = instance.remainingDurability;
    if (instance.patches != null) {
      // copy@22559
    }
    if (e.obj != null) {
    }
    if (e.patches != null) {
      // unbindHost@6885
      e.patches.unbindHost();
    }
    e.patches = null;
    if (null != null) {
      if (e == null) {
      } else {
        if (e. == null) {
          e. = e;
        }
      }
      // bindHost@6884
      null.bindHost(e, 0);
    }
    return e;
  }
}

class st.dat._EquippedShipItem.$ID_Impl_ extends hl.Class {

  dynamic function getSubIndex(): Int {
    return this && 15;
  }

  dynamic function fromModel(isModule: Bool): Int {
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

  dynamic function isModule(): Bool {
    if (this && 15 > 0) {
    }
    return false;
  }

  dynamic function toString(): <none> {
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

  dynamic function _hx_new(): Int {
    return i;
  }

  dynamic function getPieceID(): Int {
    return this >> 4;
  }
}

