// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class logic.Module {
  var kind: <none>;
  var inf: other;
  var items: hl.types.ArrayObj;
  var itemsInf: hl.types.ArrayObj;
  var itemEquipmentIds: hl.types.ArrayBytes_Int;
  var tools: hl.types.ArrayObj;
  var user: other;

  static function create(kind: <none>, user: other): logic.Module {
    return new logic.Module@1068(kind, user);
  }

  static function __constructor__(kind: logic.Module, user: <none>, _: other) {
    // alloc_array@333
    // <none>@334
    this.tools = <none>(alloc_array([missing expr], 0));
    // alloc_bytes@14396
    // allocI32@53
    this.itemEquipmentIds = allocI32(alloc_bytes(0), 0);
    // alloc_array@333
    // <none>@334
    this.itemsInf = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.items = <none>(alloc_array([missing expr], 0));
    this.kind = kind;
    // get@532
    this.inf = $Data.skill.byId.get(kind);
    this.user = user;
  }

  function getAllItems(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var arr = <none>(alloc_array([missing expr], 0));
    while (this.itemEquipmentIds.length > 0) {
      if (this.itemEquipmentIds.length <= 0) {
        var eid = 0;
      }
      eid = this.itemEquipmentIds.bytes[0 << 2];
      var i = 0;
      i++;
      var eq = this.user.getEquippedItemState(eid);
      // toItem@10728
      var item = eq.toItem();
      // push@64
    }
    return arr;
  }

  function hasActiveItem(): Bool {
    while (this.itemEquipmentIds.length > 0) {
      var i = 0;
      i++;
      // checkIndex@10715
      this.checkIndex(i);
      if (this.user == null) {
      }
      if (this.itemEquipmentIds.length <= i) {
      }
      if (this.user.isItemSkillEnabled(this.itemEquipmentIds.bytes[i << 2], this.kind)) {
        return true;
      }
    }
    return false;
  }

  function getActiveItems(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var arr = <none>(alloc_array([missing expr], 0));
    while (this.itemEquipmentIds.length > 0) {
      if (this.itemEquipmentIds.length <= 0) {
        var eid = 0;
      }
      eid = this.itemEquipmentIds.bytes[0 << 2];
      var i = 0;
      i++;
      // checkIndex@10715
      this.checkIndex(i);
      if (this.user == null) {
      }
      if (this.itemEquipmentIds.length <= i) {
      }
      if (this.user.isItemSkillEnabled(this.itemEquipmentIds.bytes[i << 2], this.kind)) {
        var eq = this.user.getEquippedItemState(eid);
        // toItem@10728
        var item = eq.toItem();
        // push@64
      }
    }
    return arr;
  }

  function getEquipmentState(_: Int): st.dat.EquippedShipItem {
    // checkIndex@10715
    this.checkIndex(index);
    var eid = if (this.itemEquipmentIds.length <= index) {
      0;
    } else {
      this.itemEquipmentIds.bytes[index << 2];
    };
    return this.user.getEquippedItemState(eid);
  }

  function getEquipmentId(_: Int): Int {
    // checkIndex@10715
    this.checkIndex(index);
    var eid = if (this.itemEquipmentIds.length <= index) {
      0;
    } else {
      this.itemEquipmentIds.bytes[index << 2];
    };
    return eid;
  }

  function activeItemIndices(): logic.EnabledItemIndexIterator {
    return new logic.EnabledItemIndexIterator@31899(this);
  }

  function enabledTools(): logic.EnabledToolIterator {
    return new logic.EnabledToolIterator@31903(this);
  }

  function isItemEnabled(_: Int): Bool {
    // checkIndex@10715
    this.checkIndex(index);
    if (this.user == null) {
      return true;
    }
    var eid = if (this.itemEquipmentIds.length <= index) {
      0;
    } else {
      this.itemEquipmentIds.bytes[index << 2];
    };
    return this.user.isItemSkillEnabled(eid, this.kind);
  }

  function anyItemEnabled(): Bool {
    while (this.itemEquipmentIds.length > 0) {
      var i = 0;
      i++;
      // checkIndex@10715
      this.checkIndex(i);
      if (this.user == null) {
      }
      if (this.itemEquipmentIds.length <= i) {
      }
      if (this.user.isItemSkillEnabled(this.itemEquipmentIds.bytes[i << 2], this.kind)) {
        return true;
      }
    }
    return false;
  }

  function checkIndex(_: Int) {
    if (0 <= index) {
    }
    if (this.items.length <= index) {
      // thrown@23
      throw thrown("Index out of bounds")
    }
  }

  function getSkill(): st.dat.Skill {
    if (this.kind != null) {
      if (this.kind != "Empty") {
      }
    }
    if (this.user == null) {
      return null;
    }
    return this.user.getSkill(this.kind);
  }

  function addItem(eid: st.ItemBase, _: Int) {
    // getInfo@6670
    // push@64
    // getInfo@6670
    // push@64
    // push@302
  }

  function addTool(_: ent.ux.ExternalTool) {
    // push@64
  }

  function isType(_: <none>): Bool {
    if (this.items.length <= 0) {
    }
    // isItemOfType@20588
    return isItemOfType(this.items.array[0], t);
  }

  function allItemsDestroyed(): Bool {
    while (this.itemEquipmentIds.length > 0) {
      var i = 0;
      i++;
      // checkIndex@10715
      this.checkIndex(i);
      if (this.itemEquipmentIds.length <= i) {
      }
      var es = this.user.getEquippedItemState(this.itemEquipmentIds.bytes[i << 2]);
      // isDestroyed@10513
      if (!es.isDestroyed()) {
        return false;
      }
    }
    return true;
  }

  function calcItemsAttribute(_: lib.AttribCalc) {
    while (true) {
      while (this.items.length > -1 + 1) {
        reg10++;
        // checkIndex@10715
        this.checkIndex(-1 + 1);
        if (this.user == null) {
        }
        if (this.itemEquipmentIds.length <= -1 + 1) {
        }
        if (this.user.isItemSkillEnabled(this.itemEquipmentIds.bytes[-1 + 1 << 2], this.kind)) {
          break;
        }
      }
      if (-1 + 1 == -1) {
        break;
      }
      var ii = -1;
      while (this.items.length > -1 + 1) {
        reg15++;
        // checkIndex@10715
        this.checkIndex(-1 + 1);
        if (this.user == null) {
        }
        if (this.itemEquipmentIds.length <= -1 + 1) {
        }
        if (this.user.isItemSkillEnabled(this.itemEquipmentIds.bytes[-1 + 1 << 2], this.kind)) {
          ii = -1 + 1;
          break;
        }
      }
      // checkIndex@10715
      reg2.checkIndex(reg4);
      if (this.itemEquipmentIds.length <= reg4) {
      }
      var es = this.user.getEquippedItemState(this.itemEquipmentIds.bytes[reg4 << 2]);
      // getSkillAttribute@10520
      var v = getSkillAttribute(es, calc.attr, this.kind, null, null);
      if (v != 0) {
        calc.tot = calc.tot + v;
        calc.max = v;
        calc.count++;
        calc.count = calc.count;
      }
    }
  }

  function calcAttribute(_: lib.AttribCalc) {
    // get@532
    var attrInf = $Data.attribute.byId.get(calc.attr);
    if (attrInf.props.flags && 1 << 11 != 0) {
      var v = 0;
      // getSkill@10716
      var s = this.getSkill();
      if (s != null) {
        if (s.attachmentId != 0) {
        }
      }
      if (null) {
        // get@1423
        // getItemSkillAttribute@20625
        v = getItemSkillAttribute(get(s.attachmentId), this.kind, calc.attr, null);
        if (v != 0) {
          calc.tot = calc.tot + v;
          calc.max = v;
          calc.count++;
          calc.count = calc.count;
        }
      }
      if (v == 0) {
        // getAttribute@20617
        v = getAttribute(this.inf, calc.attr, null);
        if (v != 0) {
          calc.tot = calc.tot + v;
          calc.max = v;
          calc.count++;
          calc.count = calc.count;
        }
      }
      if (v == 0) {
        // calcItemsAttribute@10721
        this.calcItemsAttribute(calc);
      }
    } else {
      // calcItemsAttribute@10721
      this.calcItemsAttribute(calc);
      if (this.kind != null) {
        if (this.kind != "Empty") {
          if (this.user != null) {
            var skill = this.user.getSkill(this.kind);
            if (skill != null) {
              // getAttributeSum@10216
              if (skill.getAttributeSum(calc.attr) != 0) {
                calc.tot = calc.tot + skill.getAttributeSum(calc.attr);
                calc.max = skill.getAttributeSum(calc.attr);
                calc.count++;
                calc.count = calc.count;
              }
            } else {
              // get@532
              var skillInf = $Data.skill.byId.get(this.kind);
              // getAttribute@20617
              v = getAttribute(skillInf, calc.attr, 0);
              if (v != 0) {
                calc.tot = calc.tot + v;
                calc.max = v;
                calc.count++;
                calc.count = calc.count;
              }
            }
          }
        }
      }
    }
  }

  function getAttribute(_: <none>): Float {
    // get@20993
    var calc = get(k);
    // calcAttribute@10722
    this.calcAttribute(calc);
    // get_value@20990
    return calc.get_value();
  }

  function getAttributeMax(_: <none>): Float {
    // get@20993
    var calc = get(k);
    // calcAttribute@10722
    this.calcAttribute(calc);
    return calc.max;
  }

  function getItemsAttribute(_: <none>): Float {
    // get@20993
    var calc = get(k);
    // calcItemsAttribute@10721
    this.calcItemsAttribute(calc);
    // get_value@20990
    return calc.get_value();
  }

  function hasTag(_: <none>): Bool {
    while (true) {
      while (this.items.length > -1 + 1) {
        reg10++;
        // checkIndex@10715
        this.checkIndex(-1 + 1);
        if (this.user == null) {
        }
        if (this.itemEquipmentIds.length <= -1 + 1) {
        }
        if (this.user.isItemSkillEnabled(this.itemEquipmentIds.bytes[-1 + 1 << 2], this.kind)) {
          break;
        }
      }
      if (-1 + 1 == -1) {
        break;
      }
      var ii = -1;
      while (this.items.length > -1 + 1) {
        reg15++;
        // checkIndex@10715
        this.checkIndex(-1 + 1);
        if (this.user == null) {
        }
        if (this.itemEquipmentIds.length <= -1 + 1) {
        }
        if (this.user.isItemSkillEnabled(this.itemEquipmentIds.bytes[-1 + 1 << 2], this.kind)) {
          ii = -1 + 1;
          break;
        }
      }
      if (this.itemsInf.length <= reg4) {
        var inf = null;
      }
      inf = this.itemsInf.array[reg4];
      // _hasTag@20645
      if (_hasTag(inf, t)) {
        return true;
      }
    }
    // getSkill@10716
    var s = reg2.getSkill();
    if (s != null) {
      if (s.attachmentId != 0) {
      }
    }
    if (null) {
      // get@1423
      // _hasTag@20645
      if (_hasTag(get(s.attachmentId), t)) {
        return true;
      }
    }
    // hasTag@20618
    return hasTag(this.inf, t);
  }

  function hasPatchedAttribute(_: <none>): Bool {
    // alloc_array@333
    // <none>@334
    while (this.itemEquipmentIds.length > 0) {
      if (this.itemEquipmentIds.length <= 0) {
      }
      reg11++;
      // checkIndex@10715
      this.checkIndex(0);
      if (this.user == null) {
      }
      if (this.itemEquipmentIds.length <= 0) {
      }
      if (this.user.isItemSkillEnabled(this.itemEquipmentIds.bytes[0 << 2], this.kind)) {
        // toItem@10728
        // push@64
      }
    }
    while (<none>(alloc_array([missing expr], 0)).length > 0) {
      if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        var it = null;
      }
      it = <none>(alloc_array([missing expr], 0)).array[0];
      0++;
      var patches = it.<field12>();
      while (patches.length > 0) {
        if (patches.length <= 0) {
          var p = 0;
        }
        p = patches.bytes[0 << 3];
        0++;
        // get@1423
        var pinf = get(p);
        if (pinf != null) {
        }
        if (null != null) {
          var effects = null.effects;
        }
        effects = null;
        if (effects == null) {
          continue;
        }
        while (effects.length > 0) {
          reg11++;
          if (effects.length <= 0) {
            var e = null;
          }
          e = effects.array[0];
          // get_attribute@1556
          if (get_attribute(e).id == attr) {
            return true;
          }
        }
      }
    }
    return false;
  }
}

class logic.$Module extends hl.Class {

  dynamic function create(user: other): logic.Module {
    return new logic.Module@1068(kind, user);
  }

  dynamic function __constructor__(user: <none>, _: other) {
    // alloc_array@333
    // <none>@334
    this.tools = <none>(alloc_array([missing expr], 0));
    // alloc_bytes@14396
    // allocI32@53
    this.itemEquipmentIds = allocI32(alloc_bytes(0), 0);
    // alloc_array@333
    // <none>@334
    this.itemsInf = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.items = <none>(alloc_array([missing expr], 0));
    this.kind = kind;
    // get@532
    this.inf = $Data.skill.byId.get(kind);
    this.user = user;
  }
}

class logic.$EnabledItemIndexIterator extends hl.Class {

  dynamic function __constructor__(_: logic.Module) {
    this.m = m;
    this.index = -1;
  }
}

class logic.$EnabledToolIterator extends hl.Class {

  dynamic function __constructor__(_: logic.Module) {
    this.index = -1;
    this.m = m;
    while (this.m.tools.length > this.index + 1) {
      reg9++;
      if (this.m.tools.length <= this.index + 1) {
      }
      if (this.m.user.isItemSkillEnabled(this.m.tools.array[this.index + 1].eid, this.m.kind)) {
        break;
      }
    }
    this.index = this.index + 1;
  }
}

class logic.EnabledItemIndexIterator {
  var m: logic.Module;
  var index: Int;

  static function __constructor__(m: logic.EnabledItemIndexIterator, _: logic.Module) {
    this.m = m;
    this.index = -1;
  }

  function hasNext(): Bool {
    var nextIndex = -1;
    while (this.m.items.length > this.index + 1) {
      reg7++;
      // checkIndex@10715
      this.m.checkIndex(this.index + 1);
      if (this.m.user == null) {
      }
      if (this.m.itemEquipmentIds.length <= this.index + 1) {
      }
      if (this.m.user.isItemSkillEnabled(this.m.itemEquipmentIds.bytes[this.index + 1 << 2], this.m.kind)) {
        nextIndex = this.index + 1;
        break;
      }
    }
    if (nextIndex != -1) {
    }
    return false;
  }

  function next(): Int {
    while (this.m.items.length > this.index + 1) {
      reg7++;
      // checkIndex@10715
      this.m.checkIndex(this.index + 1);
      if (this.m.user == null) {
      }
      if (this.m.itemEquipmentIds.length <= this.index + 1) {
      }
      if (this.m.user.isItemSkillEnabled(this.m.itemEquipmentIds.bytes[this.index + 1 << 2], this.m.kind)) {
        break;
      }
    }
    this.index = this.index + 1;
    return this.index;
  }

  function getNextEnabledIndex(): Int {
    var nextIndex = -1;
    while (this.m.items.length > this.index + 1) {
      var i = this.index + 1;
      i++;
      // checkIndex@10715
      this.m.checkIndex(i);
      if (this.m.user == null) {
      }
      if (this.m.itemEquipmentIds.length <= i) {
      }
      if (this.m.user.isItemSkillEnabled(this.m.itemEquipmentIds.bytes[i << 2], this.m.kind)) {
        nextIndex = i;
        break;
      }
    }
    return nextIndex;
  }
}

class logic.EnabledToolIterator {
  var m: logic.Module;
  var index: Int;

  static function __constructor__(m: logic.EnabledToolIterator, _: logic.Module) {
    this.index = -1;
    this.m = m;
    while (this.m.tools.length > this.index + 1) {
      reg9++;
      if (this.m.tools.length <= this.index + 1) {
      }
      if (this.m.user.isItemSkillEnabled(this.m.tools.array[this.index + 1].eid, this.m.kind)) {
        break;
      }
    }
    this.index = this.index + 1;
  }

  function hasNext(): Bool {
    if (this.index != -1) {
    }
    return false;
  }

  function next(): ent.ux.ExternalTool {
    var i = this.index;
    while (this.m.tools.length > this.index + 1) {
      reg8++;
      if (this.m.tools.length <= this.index + 1) {
      }
      if (this.m.user.isItemSkillEnabled(this.m.tools.array[this.index + 1].eid, this.m.kind)) {
        break;
      }
    }
    this.index = this.index + 1;
    if (this.m.tools.length <= i) {
    }
    return this.m.tools.array[i];
  }

  function getNextEnabledIndex(): Int {
    var nextIndex = -1;
    var user = this.m.user;
    while (this.m.tools.length > this.index + 1) {
      var i = this.index + 1;
      i++;
      if (this.m.tools.length <= i) {
        var t = null;
      }
      t = this.m.tools.array[i];
      var eid = t.eid;
      if (user.isItemSkillEnabled(eid, this.m.kind)) {
        nextIndex = i;
        break;
      }
    }
    return nextIndex;
  }
}

