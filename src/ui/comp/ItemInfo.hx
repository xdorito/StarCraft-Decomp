// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.comp.$ItemInfo extends hl.Class {
  var ref: domkit.CompItemInfo;

  dynamic function __constructor__(parent: st.ItemBase, _: h2d.Object) {
    this.it = it;
    // __constructor__@8666
    __constructor__(this, parent);
    // addClass@3794
    this.dom.addClass("glist");
    // isOfType@387
    var isResource = isOfType(it, st.$ItemResource);
    var craft = it.<field4>();
    var patches = if (it == null) {
      // alloc_array@333
      // <none>@334
      var attributes = <none>(alloc_array([missing expr], 0));
      // alloc_array@333
      // <none>@334
      var skills = <none>(alloc_array([missing expr], 0));
      // alloc_bytes@14396
      // allocGUID@59
      allocGUID(alloc_bytes(0), 0);
    } else {
      // alloc_array@333
      // <none>@334
      attributes = <none>(alloc_array([missing expr], 0));
      // alloc_array@333
      // <none>@334
      var patched = <none>(alloc_array([missing expr], 0));
      var attribMap = it.<field11>(patched);
      if (attribMap == null) {
      } else {
        if (attribMap. == null) {
        }
      }
      while (new haxe.iterators.MapKeyValueIterator@12961(attribMap).hasNext()) {
        var attribKind = new haxe.iterators.MapKeyValueIterator@12961(attribMap).next().key;
        var value = new haxe.iterators.MapKeyValueIterator@12961(attribMap).next().value;
        // get@532
        var attrib = $Data.attribute.byId.get(attribKind);
        if (!isResource) {
          if (attrib.props.flags && 1 << 0 != 0) {
            continue;
          }
        }
        var flags = 0;
        // contains@73
        if (patched.contains(attribKind)) {
          flags = flags || 2;
        }
        // push@64
      }
      if (it.inf.type == "Patch") {
        // getInfo@6670
        var inf = it.getInfo();
        if (inf != null) {
        }
        var effects = if (null != null) {
          null.effects;
        } else {
          null;
        };
        if (effects != null) {
          while (effects.length > 0) {
            reg39++;
            if (effects.length <= 0) {
              var line = null;
            }
            line = effects.array[0];
            if (line.hidden) {
              continue;
            }
            // from@19646
            flags = from([unknown enum variant]);
            if (line.percent) {
              flags = flags || 8;
            }
            // get_attribute@1556
            // push@64
          }
        }
      }
      var order = it.<field10>();
      // closure : <none>@24349
      if (order.<none> == null) {
      } else {
        // closure : <none>@24350
      }
      // sort@68
      attributes.sort(order.<none>.<none>);
      // alloc_array@333
      // <none>@334
      // getSkills@6673
      while (it.getSkills(true).length > 0) {
        if (it.getSkills(true).length <= 0) {
        }
        0++;
        if (it.getSkills(true).array[0].props.flags && 1 << 2 == 0) {
          if (it.getSkills(true).array[0].props.flags && 1 << 10 != 0) {
            // getSkills@6673
            // indexOf@75
          }
          if (0 <= it.getSkills(null).indexOf(it.getSkills(true).array[0], null)) {
            // push@64
          }
        }
      }
      skills = <none>(alloc_array([missing expr], 0));
      it.<field12>();
    };
    // alloc_array@333
    // <none>@334
    this.attrComps = <none>(alloc_array([missing expr], 0));
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("item-info", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("item-info", null);
    }
    if (patches.length > 0) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
      while (patches.length > 0) {
        if (patches.length <= 0) {
          var p = 0;
        }
        p = patches.bytes[0 << 3];
        0++;
        // get@1423
        if (get(p) != null) {
        }
        // alloc_array@333
        if (null == null) {
        }
        // getCache@17608
        alloc_array([missing expr], 1)[0] = getCache(null);
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      }
    }
    if (attributes.length > 0) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
      while (attributes.length > 0) {
        if (attributes.length <= 0) {
          var a = null;
        }
        a = attributes.array[0];
        0++;
        // alloc_array@333
        alloc_array([missing expr], 3)[0] = a.attr.id;
        alloc_array([missing expr], 3)[1] = a.value;
        alloc_array([missing expr], 3)[2] = a.flags;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("attribute", tmp, alloc(<none>(alloc_array([missing expr], 3)), true), {id: "attrComps"});
        // push@64
      }
    }
    if (skills.length > 0) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "skills"});
      while (skills.length > 0) {
        if (skills.length <= 0) {
          var sk = null;
        }
        sk = skills.array[0];
        0++;
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
        // appendClasses@3805
        tmp.appendClasses(null, {fight: sk.props.isCombatSkill, skill: true});
        // closure capture
        <construct0>().0 = sk;
        // closure capture
        <construct0>().1 = this;
        // closure : <none>@24351
        tmp.obj.getTipContent = (_: other) -> {
          // getSkillTip@22838
          return reg0.1.getSkillTip(reg0.0);
        };
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "icon"});
        // getTile@13707
        var __attrib = ui.$BaseUI.current.getTile(sk.icon);
        // set_src@18779
        set_src(tmp.obj, __attrib);
        // initStyle@3802
        tmp.initStyle("src", __attrib);
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
        // set_text@8414
      }
    }
    if (craft != null) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = craft.id;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("craft-recipe", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    }
    if (attributes.length == 0) {
      if (skills.length == 0) {
      }
    }
    if (craft == null) {
    }
    // toggleClass@3797
    this.dom.toggleClass("empty", false);
    while (this.attrComps.length > 0) {
      if (this.attrComps.length <= 0) {
        var comp = null;
      }
      comp = this.attrComps.array[0];
      0++;
      // get_kind@14122
      if (comp.get_kind() == "ItemDurability") {
        var rem = it.<field7>();
        // getDurability@6676
        var max = it.getDurability();
        // set_value@14125
        // set_max@14127
        var ratio = rem / max;
        // addClass@3794
        comp.dom.addClass("error");
        // addClass@3794
        comp.dom.addClass("warning");
      }
    }
  }
}

class ui.comp.ItemInfo extends ui.comp.Element {
  var it: st.ItemBase;
  var attrComps: hl.types.ArrayObj;
  static var ref: domkit.CompItemInfo;

  static function __constructor__(it: ui.comp.ItemInfo, parent: st.ItemBase, _: h2d.Object) {
    this.it = it;
    // __constructor__@8666
    __constructor__(this, parent);
    // addClass@3794
    this.dom.addClass("glist");
    // isOfType@387
    var isResource = isOfType(it, st.$ItemResource);
    var craft = it.<field4>();
    var patches = if (it == null) {
      // alloc_array@333
      // <none>@334
      var attributes = <none>(alloc_array([missing expr], 0));
      // alloc_array@333
      // <none>@334
      var skills = <none>(alloc_array([missing expr], 0));
      // alloc_bytes@14396
      // allocGUID@59
      allocGUID(alloc_bytes(0), 0);
    } else {
      // alloc_array@333
      // <none>@334
      attributes = <none>(alloc_array([missing expr], 0));
      // alloc_array@333
      // <none>@334
      var patched = <none>(alloc_array([missing expr], 0));
      var attribMap = it.<field11>(patched);
      if (attribMap == null) {
      } else {
        if (attribMap. == null) {
        }
      }
      while (new haxe.iterators.MapKeyValueIterator@12961(attribMap).hasNext()) {
        var attribKind = new haxe.iterators.MapKeyValueIterator@12961(attribMap).next().key;
        var value = new haxe.iterators.MapKeyValueIterator@12961(attribMap).next().value;
        // get@532
        var attrib = $Data.attribute.byId.get(attribKind);
        if (!isResource) {
          if (attrib.props.flags && 1 << 0 != 0) {
            continue;
          }
        }
        var flags = 0;
        // contains@73
        if (patched.contains(attribKind)) {
          flags = flags || 2;
        }
        // push@64
      }
      if (it.inf.type == "Patch") {
        // getInfo@6670
        var inf = it.getInfo();
        if (inf != null) {
        }
        var effects = if (null != null) {
          null.effects;
        } else {
          null;
        };
        if (effects != null) {
          while (effects.length > 0) {
            reg39++;
            if (effects.length <= 0) {
              var line = null;
            }
            line = effects.array[0];
            if (line.hidden) {
              continue;
            }
            // from@19646
            flags = from([unknown enum variant]);
            if (line.percent) {
              flags = flags || 8;
            }
            // get_attribute@1556
            // push@64
          }
        }
      }
      var order = it.<field10>();
      // closure : <none>@24349
      if (order.<none> == null) {
      } else {
        // closure : <none>@24350
      }
      // sort@68
      attributes.sort(order.<none>.<none>);
      // alloc_array@333
      // <none>@334
      // getSkills@6673
      while (it.getSkills(true).length > 0) {
        if (it.getSkills(true).length <= 0) {
        }
        0++;
        if (it.getSkills(true).array[0].props.flags && 1 << 2 == 0) {
          if (it.getSkills(true).array[0].props.flags && 1 << 10 != 0) {
            // getSkills@6673
            // indexOf@75
          }
          if (0 <= it.getSkills(null).indexOf(it.getSkills(true).array[0], null)) {
            // push@64
          }
        }
      }
      skills = <none>(alloc_array([missing expr], 0));
      it.<field12>();
    };
    // alloc_array@333
    // <none>@334
    this.attrComps = <none>(alloc_array([missing expr], 0));
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("item-info", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("item-info", null);
    }
    if (patches.length > 0) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
      while (patches.length > 0) {
        if (patches.length <= 0) {
          var p = 0;
        }
        p = patches.bytes[0 << 3];
        0++;
        // get@1423
        if (get(p) != null) {
        }
        // alloc_array@333
        if (null == null) {
        }
        // getCache@17608
        alloc_array([missing expr], 1)[0] = getCache(null);
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      }
    }
    if (attributes.length > 0) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
      while (attributes.length > 0) {
        if (attributes.length <= 0) {
          var a = null;
        }
        a = attributes.array[0];
        0++;
        // alloc_array@333
        alloc_array([missing expr], 3)[0] = a.attr.id;
        alloc_array([missing expr], 3)[1] = a.value;
        alloc_array([missing expr], 3)[2] = a.flags;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("attribute", tmp, alloc(<none>(alloc_array([missing expr], 3)), true), {id: "attrComps"});
        // push@64
      }
    }
    if (skills.length > 0) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "skills"});
      while (skills.length > 0) {
        if (skills.length <= 0) {
          var sk = null;
        }
        sk = skills.array[0];
        0++;
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
        // appendClasses@3805
        tmp.appendClasses(null, {fight: sk.props.isCombatSkill, skill: true});
        // closure capture
        <construct0>().0 = sk;
        // closure capture
        <construct0>().1 = this;
        // closure : <none>@24351
        tmp.obj.getTipContent = (_: other) -> {
          // getSkillTip@22838
          return reg0.1.getSkillTip(reg0.0);
        };
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("bitmap", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "icon"});
        // getTile@13707
        var __attrib = ui.$BaseUI.current.getTile(sk.icon);
        // set_src@18779
        set_src(tmp.obj, __attrib);
        // initStyle@3802
        tmp.initStyle("src", __attrib);
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
        // set_text@8414
      }
    }
    if (craft != null) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = craft.id;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("craft-recipe", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    }
    if (attributes.length == 0) {
      if (skills.length == 0) {
      }
    }
    if (craft == null) {
    }
    // toggleClass@3797
    this.dom.toggleClass("empty", false);
    while (this.attrComps.length > 0) {
      if (this.attrComps.length <= 0) {
        var comp = null;
      }
      comp = this.attrComps.array[0];
      0++;
      // get_kind@14122
      if (comp.get_kind() == "ItemDurability") {
        var rem = it.<field7>();
        // getDurability@6676
        var max = it.getDurability();
        // set_value@14125
        // set_max@14127
        var ratio = rem / max;
        // addClass@3794
        comp.dom.addClass("error");
        // addClass@3794
        comp.dom.addClass("warning");
      }
    }
  }

  function getSkillTip(_: other): ui.win.ship.SkillTip {
    var skInf = new ui.SkillInfo@2532(skill.id, null, null);
    var tip = new ui.win.ship.SkillTip@12940(skInf, this.it, null);
    return tip;
  }
}

static function <none>(a: hl.types.ArrayObj, b: other, _: other): Int {
  // indexOf@75
  // indexOf@75
  return a.indexOf(b.attr.id, null) - a.indexOf(reg2.attr.id, null);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(_: other): ui.win.ship.SkillTip {
  // getSkillTip@22838
  return reg0.1.getSkillTip(reg0.0);
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.comp.ItemInfo {
  return new ui.comp.ItemInfo@14718(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

