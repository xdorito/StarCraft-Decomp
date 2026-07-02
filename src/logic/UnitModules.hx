// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class logic.UnitModules {
  var _modules: hl.types.ArrayObj;
  var user: other;

  static function __constructor__(model: logic.UnitModules, user: st.dat.Ship, _: other) {
    // alloc_array@333
    // <none>@334
    this._modules = <none>(alloc_array([missing expr], 0));
    this.user = user;
    // getParts@10769
    while (model.getParts().length > 0) {
      if (model.getParts().length <= 0) {
        var part = null;
      }
      part = model.getParts().array[0];
      0++;
      // addEquip@10908
      this.addEquip(part.item, part.eid);
    }
  }

  function get_all(): hl.types.ArrayObj {
    return this._modules;
  }

  function getModule(_: <none>): logic.Module {
    while (this._modules.length > 0) {
      if (this._modules.length <= 0) {
        var m = null;
      }
      m = this._modules.array[0];
      0++;
      if (m.kind == skill) {
        return m;
      }
    }
    return null;
  }

  function addModule(_: <none>): logic.Module {
    // create@10757
    var md = create(m, this.user);
    // push@64
    return md;
  }

  function addOrAppend(item: <none>, eid: st.ItemBase, _: Int): logic.Module {
    while (this._modules.length > 0) {
      if (this._modules.length <= 0) {
        var m = null;
      }
      m = this._modules.array[0];
      0++;
      if (m.kind == sk) {
        // addItem@10717
        m.addItem(item, eid);
        return m;
      }
    }
    // addModule@10906
    m = this.addModule(sk);
    // addItem@10717
    m.addItem(item, eid);
    return m;
  }

  function addEquip(eid: st.ItemBase, _: Int) {
    // getKind@6667
    // getSkillsFromItemKind@20616
    var skills = getSkillsFromItemKind(item.getKind(), null);
    if (skills.length > 0) {
      while (skills.length > 0) {
        if (skills.length <= 0) {
          var skill = null;
        }
        skill = skills.array[0];
        0++;
        // addOrAppend@10907
      }
    } else {
      // addOrAppend@10907
    }
  }
}

class logic.$UnitModules extends hl.Class {

  dynamic function __constructor__(user: st.dat.Ship, _: other) {
    // alloc_array@333
    // <none>@334
    this._modules = <none>(alloc_array([missing expr], 0));
    this.user = user;
    // getParts@10769
    while (model.getParts().length > 0) {
      if (model.getParts().length <= 0) {
        var part = null;
      }
      part = model.getParts().array[0];
      0++;
      // addEquip@10908
      this.addEquip(part.item, part.eid);
    }
  }
}

