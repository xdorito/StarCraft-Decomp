// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.elt.$ContractInfo extends hl.Class {
  var ref: domkit.CompContractInfo;

  dynamic function findParentItemView(): ui.comp.ItemView {
    while (o.parent != null) {
      o = o.parent;
      // check@14
      if (ui.comp.$ItemView.check(o)) {
        var iv = o;
      }
      iv = null;
      if (iv != null) {
        return iv;
      }
    }
    return null;
  }

  dynamic function __constructor__(s: st.CorpoContract, deliver: st.CorpoContractStatus, canPin: other, parent: other, _: h2d.Object) {
    deliver = if (deliver == null) {
      false;
    } else {
      deliver;
    };
    canPin = if (canPin == null) {
      false;
    } else {
      canPin;
    };
    this.canDeliver = false;
    // __constructor__@8666
    __constructor__(reg9, parent);
    this.contract = c;
    this.status = s;
    // getMaxCompletionCount@20714
    var maxCompletionCount = c.getMaxCompletionCount();
    var hasMultiCompletion = if (maxCompletionCount > 1) {
      true;
    } else {
      false;
    };
    // get_game@8357
    // getCompletionCount@20715
    var completionCount = c.getCompletionCount(reg9.get_game().me.nameRef.corpo);
    var completionRemaining = maxCompletionCount - completionCount;
    var completed = if (this.status != null) {
      // get_game@8357
      // isComplete@20694
      this.status.isComplete(reg9.get_game().me.nameRef.corpo);
    } else {
      null;
    };
    var completionsMaxed = false;
    if (hasMultiCompletion) {
      if (completionCount == maxCompletionCount) {
        completionsMaxed = true;
      }
    }
    // get_game@8357
    // get@1754
    if (get(c.uid) != null) {
    }
    // getContractXP@11345
    var xp1 = reg9.get_game().me.progress.getContractXP(null);
    this.completionCount = null;
    // alloc_array@333
    // <none>@334
    this.values = <none>(alloc_array([missing expr], 0));
    this.pin = null;
    var tmp2 = this.dom;
    if (tmp2 == null) {
      // create@3841
      tmp2 = create("contract-info", reg9, null);
      this.dom = tmp2;
    } else {
      // get@3835
      tmp2.component = get("contract-info", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp3 = createNew("flow", tmp2, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp4 = createNew("fmt-text", tmp3, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp5 = createNew("flow", tmp3, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    if (hasMultiCompletion) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      var tmp = createNew("element", tmp3, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "completion"});
      // set_tipText@8648
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      var tmp1 = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "completion-count"});
      this.completionCount = tmp1.obj;
      // itos@24
      // __alloc__@16
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // set_text@8414
    }
    if (!completed) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("element", tmp3, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "limitedtime"});
      // set_tipText@8648
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp1 = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // getRemainingTime@20716
      // formatTime@20759
      // set_text@8414
    }
    if (canPin) {
      // get_isTutorial@20712
      if (!c.get_isTutorial()) {
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = "CancelIcon";
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("button", tmp3, alloc(<none>(alloc_array([missing expr], 1)), true), {class: "cancel"});
        // closure : onCancel@20690
        tmp.obj.onClick = reg9.onCancel;
      }
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp6 = createNew("flow", tmp2, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "info"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp7 = createNew("fmt-text", tmp6, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "lv"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp8 = createNew("element", tmp6, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "logo"});
    // get_client@1762
    // set_tipText@8648
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp9 = createNew("bitmap", tmp8, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // get_client@1762
    // getTile@13707
    var __attrib = ui.$BaseUI.current.getTile(get_client(c.inf).props.logo);
    // set_src@18779
    set_src(tmp9.obj, __attrib);
    // initStyle@3802
    tmp9.initStyle("src", __attrib);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp10 = createNew("flow", tmp6, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "rewards"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp11 = createNew("fmt-text", tmp10, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // get_game@8357
    // getRewards@20726
    while (c.getRewards(reg9.get_game().me.nameRef.corpo).length > 0) {
      if (c.getRewards(reg9.get_game().me.nameRef.corpo).length <= 0) {
        var i = null;
      }
      i = c.getRewards(reg9.get_game().me.nameRef.corpo).array[0];
      0++;
      // alloc_array@333
      if (i.item == null) {
      }
      // getCache@17608
      alloc_array([missing expr], 2)[0] = getCache(i.item);
      alloc_array([missing expr], 2)[1] = i.count;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("item-view", tmp10, alloc(<none>(alloc_array([missing expr], 2)), true), null);
    }
    if (xp1 > 0) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp10, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "xp"});
      // set_text@8414
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp12 = createNew("fmt-text", tmp6, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "loc"});
    // get_who@20709
    // set_text@8414
    // isExpired@20717
    if (!c.isExpired(this.status)) {
    }
    if (completionsMaxed) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp6, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "time"});
      // set_text@8414
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp15 = createNew("flow", tmp2, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "content glist"});
    // getItems@20719
    while (c.getItems().length > 0) {
      if (c.getItems().length <= 0) {
        i = null;
      }
      i = c.getItems().array[0];
      var index = 0;
      index++;
      if (this.status != null) {
        // fromKind@1425
        // getCurrentCount@20692
        var num = this.status.getCurrentCount(fromKind(i.item));
      }
      num = null;
      if (this.status != null) {
        // getMaxDelivery@20688
        var max = reg9.getMaxDelivery(c, i.item);
      }
      max = 0;
      if (max > 0) {
        this.canDeliver = true;
      }
      if (0 > max) {
        this.canDeliver = true;
        max = 0;
      }
      if (index > 0) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp15, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
      }
      // alloc_array@333
      if (i.item == null) {
      }
      // getCache@17608
      alloc_array([missing expr], 1)[0] = getCache(i.item);
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp1 = createNew("item-view", tmp15, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      if (num != null) {
        var __attrib1 = num;
      }
      __attrib1 = i.qty;
      // set_count@15889
      // initStyle@3802
      tmp1.initStyle("count", __attrib1);
      if (num == null) {
        var __attrib2 = null;
      }
      __attrib2 = i.qty;
      // set_max@15891
      // initStyle@3802
      tmp1.initStyle("max", __attrib2);
      // set_maxIsRequired@15892
      if (deliver) {
        if (max > 0) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "deliv"});
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp2 = createNew("number", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "values"});
          // push@64
          // set_value@19660
          // set_maxValue@19670
        }
      }
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "pin";
    new dynobj@10325()["id"] = "pin";
    // createNew@3842
    var tmp16 = createNew("bitmap", tmp2, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.pin = tmp16.obj;
    // loadCache@11798
    // toTile@7803
    __attrib1 = get_loader().loadCache("ui/comps/dot.png", hxd.res.$Image).toTile();
    // set_src@18779
    set_src(tmp16.obj, __attrib1);
    // initStyle@3802
    tmp16.initStyle("src", __attrib1);
    if (completed) {
      // addClass@3794
      this.dom.addClass("completed");
    } else {
      if (this.status != null) {
        // isExpired@20717
        if (!c.isExpired(this.status)) {
        }
        if (completionsMaxed) {
        }
        // addClass@3794
        this.dom.addClass("active");
      }
    }
    if (canPin) {
      // get_game@8357
      if (this.status != null) {
      }
      // contains@142
    }
    // set_pinned@20686
    // get_pinned@20687
    if (reg9.get_pinned()) {
      if (completed) {
        // togglePin@20689
        reg9.togglePin(false);
      }
    }
    if (canPin) {
      // closure capture
      <construct0>().0 = completed;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@20760
      this.onRightClick = (_: other) -> {
        if (reg0.1.status != null) {
          if (reg0.0) {
            // togglePin@20689
            reg0.1.togglePin(null);
          }
        }
      };
    }
  }
}

class ui.win.elt.$ContractList extends hl.Class {
  var ref: domkit.CompContractList;

  dynamic function __constructor__(_: ent.Element) {
    this.element = element;
    // __constructor__@10257
    __constructor__(this);
  }
}

class ui.win.elt.ContractInfo extends ui.comp.Element {
  var contract: st.CorpoContract;
  var status: st.CorpoContractStatus;
  var canDeliver: Bool;
  var completionCount: ui.comp.FmtText;
  var values: hl.types.ArrayObj;
  var pin: h2d.Bitmap;
  static var ref: domkit.CompContractInfo;

  static function findParentItemView(o: h2d.Object): ui.comp.ItemView {
    while (o.parent != null) {
      o = o.parent;
      // check@14
      if (ui.comp.$ItemView.check(o)) {
        var iv = o;
      }
      iv = null;
      if (iv != null) {
        return iv;
      }
    }
    return null;
  }

  static function __constructor__(c: ui.win.elt.ContractInfo, s: st.CorpoContract, deliver: st.CorpoContractStatus, canPin: other, parent: other, _: h2d.Object) {
    deliver = if (deliver == null) {
      false;
    } else {
      deliver;
    };
    canPin = if (canPin == null) {
      false;
    } else {
      canPin;
    };
    this.canDeliver = false;
    // __constructor__@8666
    __constructor__(reg9, parent);
    this.contract = c;
    this.status = s;
    // getMaxCompletionCount@20714
    var maxCompletionCount = c.getMaxCompletionCount();
    var hasMultiCompletion = if (maxCompletionCount > 1) {
      true;
    } else {
      false;
    };
    // get_game@8357
    // getCompletionCount@20715
    var completionCount = c.getCompletionCount(reg9.get_game().me.nameRef.corpo);
    var completionRemaining = maxCompletionCount - completionCount;
    var completed = if (this.status != null) {
      // get_game@8357
      // isComplete@20694
      this.status.isComplete(reg9.get_game().me.nameRef.corpo);
    } else {
      null;
    };
    var completionsMaxed = false;
    if (hasMultiCompletion) {
      if (completionCount == maxCompletionCount) {
        completionsMaxed = true;
      }
    }
    // get_game@8357
    // get@1754
    if (get(c.uid) != null) {
    }
    // getContractXP@11345
    var xp1 = reg9.get_game().me.progress.getContractXP(null);
    this.completionCount = null;
    // alloc_array@333
    // <none>@334
    this.values = <none>(alloc_array([missing expr], 0));
    this.pin = null;
    var tmp2 = this.dom;
    if (tmp2 == null) {
      // create@3841
      tmp2 = create("contract-info", reg9, null);
      this.dom = tmp2;
    } else {
      // get@3835
      tmp2.component = get("contract-info", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp3 = createNew("flow", tmp2, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp4 = createNew("fmt-text", tmp3, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp5 = createNew("flow", tmp3, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    if (hasMultiCompletion) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      var tmp = createNew("element", tmp3, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "completion"});
      // set_tipText@8648
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      var tmp1 = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "completion-count"});
      this.completionCount = tmp1.obj;
      // itos@24
      // __alloc__@16
      // __add__@21
      // itos@24
      // __alloc__@16
      // __add__@21
      // set_text@8414
    }
    if (!completed) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("element", tmp3, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "limitedtime"});
      // set_tipText@8648
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp1 = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // getRemainingTime@20716
      // formatTime@20759
      // set_text@8414
    }
    if (canPin) {
      // get_isTutorial@20712
      if (!c.get_isTutorial()) {
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = "CancelIcon";
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("button", tmp3, alloc(<none>(alloc_array([missing expr], 1)), true), {class: "cancel"});
        // closure : onCancel@20690
        tmp.obj.onClick = reg9.onCancel;
      }
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp6 = createNew("flow", tmp2, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "info"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp7 = createNew("fmt-text", tmp6, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "lv"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp8 = createNew("element", tmp6, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "logo"});
    // get_client@1762
    // set_tipText@8648
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp9 = createNew("bitmap", tmp8, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // get_client@1762
    // getTile@13707
    var __attrib = ui.$BaseUI.current.getTile(get_client(c.inf).props.logo);
    // set_src@18779
    set_src(tmp9.obj, __attrib);
    // initStyle@3802
    tmp9.initStyle("src", __attrib);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp10 = createNew("flow", tmp6, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "rewards"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp11 = createNew("fmt-text", tmp10, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // get_game@8357
    // getRewards@20726
    while (c.getRewards(reg9.get_game().me.nameRef.corpo).length > 0) {
      if (c.getRewards(reg9.get_game().me.nameRef.corpo).length <= 0) {
        var i = null;
      }
      i = c.getRewards(reg9.get_game().me.nameRef.corpo).array[0];
      0++;
      // alloc_array@333
      if (i.item == null) {
      }
      // getCache@17608
      alloc_array([missing expr], 2)[0] = getCache(i.item);
      alloc_array([missing expr], 2)[1] = i.count;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("item-view", tmp10, alloc(<none>(alloc_array([missing expr], 2)), true), null);
    }
    if (xp1 > 0) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp10, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "xp"});
      // set_text@8414
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp12 = createNew("fmt-text", tmp6, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "loc"});
    // get_who@20709
    // set_text@8414
    // isExpired@20717
    if (!c.isExpired(this.status)) {
    }
    if (completionsMaxed) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp6, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "time"});
      // set_text@8414
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    var tmp15 = createNew("flow", tmp2, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "content glist"});
    // getItems@20719
    while (c.getItems().length > 0) {
      if (c.getItems().length <= 0) {
        i = null;
      }
      i = c.getItems().array[0];
      var index = 0;
      index++;
      if (this.status != null) {
        // fromKind@1425
        // getCurrentCount@20692
        var num = this.status.getCurrentCount(fromKind(i.item));
      }
      num = null;
      if (this.status != null) {
        // getMaxDelivery@20688
        var max = reg9.getMaxDelivery(c, i.item);
      }
      max = 0;
      if (max > 0) {
        this.canDeliver = true;
      }
      if (0 > max) {
        this.canDeliver = true;
        max = 0;
      }
      if (index > 0) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp15, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
      }
      // alloc_array@333
      if (i.item == null) {
      }
      // getCache@17608
      alloc_array([missing expr], 1)[0] = getCache(i.item);
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp1 = createNew("item-view", tmp15, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      if (num != null) {
        var __attrib1 = num;
      }
      __attrib1 = i.qty;
      // set_count@15889
      // initStyle@3802
      tmp1.initStyle("count", __attrib1);
      if (num == null) {
        var __attrib2 = null;
      }
      __attrib2 = i.qty;
      // set_max@15891
      // initStyle@3802
      tmp1.initStyle("max", __attrib2);
      // set_maxIsRequired@15892
      if (deliver) {
        if (max > 0) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp1, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "deliv"});
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp2 = createNew("number", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "values"});
          // push@64
          // set_value@19660
          // set_maxValue@19670
        }
      }
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "pin";
    new dynobj@10325()["id"] = "pin";
    // createNew@3842
    var tmp16 = createNew("bitmap", tmp2, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.pin = tmp16.obj;
    // loadCache@11798
    // toTile@7803
    __attrib1 = get_loader().loadCache("ui/comps/dot.png", hxd.res.$Image).toTile();
    // set_src@18779
    set_src(tmp16.obj, __attrib1);
    // initStyle@3802
    tmp16.initStyle("src", __attrib1);
    if (completed) {
      // addClass@3794
      this.dom.addClass("completed");
    } else {
      if (this.status != null) {
        // isExpired@20717
        if (!c.isExpired(this.status)) {
        }
        if (completionsMaxed) {
        }
        // addClass@3794
        this.dom.addClass("active");
      }
    }
    if (canPin) {
      // get_game@8357
      if (this.status != null) {
      }
      // contains@142
    }
    // set_pinned@20686
    // get_pinned@20687
    if (reg9.get_pinned()) {
      if (completed) {
        // togglePin@20689
        reg9.togglePin(false);
      }
    }
    if (canPin) {
      // closure capture
      <construct0>().0 = completed;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@20760
      this.onRightClick = (_: other) -> {
        if (reg0.1.status != null) {
          if (reg0.0) {
            // togglePin@20689
            reg0.1.togglePin(null);
          }
        }
      };
    }
  }

  function getDeliverValues(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var arr = <none>(alloc_array([missing expr], 0));
    while (this.values.length > 0) {
      if (this.values.length <= 0) {
        var numComp = null;
      }
      numComp = this.values.array[0];
      0++;
      // findParentItemView@20683
      var iv = findParentItemView(numComp);
      // getKind@6667
      // push@64
    }
    return arr;
  }

  function set_pinned(_: Bool): Bool {
    // set_visible@3102
    return b;
  }

  function get_pinned(): Bool {
    // get_game@8357
    if (this.status != null) {
    }
    // indexOf@144
    if (0 <= this.get_game().me.pinnedCorpoContracts.array.indexOf(null, null)) {
    }
    return false;
  }

  function getMaxDelivery(it: st.CorpoContract, _: <none>): Int {
    // fromKind@1425
    // getCurrentCount@20692
    var cur = this.status.getCurrentCount(fromKind(it));
    // getItems@20719
    while (c.getItems().length > 0) {
      reg9++;
      if (c.getItems().length <= 0) {
        var i = null;
      }
      i = c.getItems().array[0];
      if (i.item == it) {
        var need = i.qty - cur;
        // get_game@8357
        if (it == null) {
        }
        // getCache@17608
        // consumableCount@7141
        var have = this.get_game().me.storage.consumableCount(getCache(it));
        if (need > have) {
          return have;
        }
        return need;
      }
    }
    return 0;
  }

  function togglePin(_: other) {
    pin = if (pin != null) {
      pin;
    } else {
      // get_pinned@20687
      !this.get_pinned();
    };
    // get_game@8357
    // closure capture
    <construct0>().0 = pin;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@20761
    // pinContract@7092
    this.get_game().me.pinContract(this.status.uid, pin, (_: other, _: Bool) -> {
      // get_game@8357
      // regularUpdate@13752
      _.1.get_game().ui.pinnedContractsView.regularUpdate(0);
      // set_pinned@20686
    });
  }

  function onCancel() {
    // get_game@8357
    // closure : <none>@20762
    // removeContract@20743
    this.contract.removeContract(this.get_game().me.nameRef.corpo, this.status.startCycle, this.<none>);
  }
}

class ui.win.elt.ContractList extends ui.Window {
  var element: ent.Element;
  var contracts: hl.types.ArrayObj;
  var cycleWhenInit: Int;
  var cycleInfo: h2d.Flow;
  var cycleInfoText: ui.comp.FmtText;
  var cinf: ui.win.elt.ContractInfo;
  static var ref: domkit.CompContractList;

  static function __constructor__(element: ui.win.elt.ContractList, _: ent.Element) {
    this.element = element;
    // __constructor__@10257
    __constructor__(this);
  }

  function isActive(_: st.CorpoContractStatus): Bool {
    if (s != null) {
    }
    return false;
  }

  function allowContract(_: st.CorpoContract): Bool {
    // get_game@8357
    if (this.get_game().me.nameRef.corpo != null) {
      // get_game@8357
      // getMaxContractLevel@6729
    }
    if (null != null) {
    }
    if (c.inf.level <= null) {
    }
    return false;
  }

  function init() {
    if (this.contracts == null) {
      // alloc_array@333
      // <none>@334
      this.contracts = <none>(alloc_array([missing expr], 0));
      // set_visible@10235
      // closure : <none>@20806
      // loadContracts@9769
      this.element.loadContracts(this.<none>);
      return;
    }
    if (this.element.inf.props != null) {
    }
    var hasCycling = !null;
    // init@10236
    this.init();
    // get_game@8357
    var corpo = this.get_game().me.nameRef.corpo;
    this.cycleInfo = null;
    this.cycleInfoText = null;
    this.cinf = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("contract-list", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("contract-list", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh1 gtitle"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    if (hasCycling) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "cycle-info"});
      this.cycleInfo = tmp.obj;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "CorpoContractCycleRefresh";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "cycle-info-text"});
      this.cycleInfoText = tmp.obj;
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gscroll contracts"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
    while (this.contracts.length > 0) {
      if (this.contracts.length <= 0) {
        var c = null;
      }
      c = this.contracts.array[0];
      0++;
      // isActive@20798
      var active = this.isActive(c.s);
      // allowContract@20799
      var allow = this.allowContract(c.c);
      if (c.s != null) {
        // isComplete@20694
        var completedByUs = c.s.isComplete(corpo);
      }
      completedByUs = null;
      if (!completedByUs) {
        // isOverCompletionLimit@20718
        if (!c.c.isOverCompletionLimit(corpo)) {
          var completed = false;
        }
      }
      completed = true;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // appendClasses@3805
      tmp.appendClasses(null, {active: active, c: true, disabled: !allow});
      // alloc_array@333
      alloc_array([missing expr], 4)[0] = c.c;
      alloc_array([missing expr], 4)[1] = c.s;
      alloc_array([missing expr], 4)[2] = active;
      alloc_array([missing expr], 4)[3] = false;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("contract-info", tmp, alloc(<none>(alloc_array([missing expr], 4)), true), {id: "cinf"});
      this.cinf = tmp.obj;
      if (completed) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "completed-label"});
        // set_tipText@8648
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
        // set_text@8414
      }
      if (!completed) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "actions"});
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ghash"});
        if (!active) {
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = "AcceptCorpoContract";
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
          // closure capture
          <construct0>().0 = c.c;
          // closure capture
          <construct0>().1 = this;
          // closure : <none>@20811
          tmp.obj.onClick = (_: other) -> {
            // onAccept@20803
            reg0.1.onAccept(reg0.0);
          };
          // initStyle@3802
          tmp.initStyle("enable", allow);
          if (allow) {
          }
          // set_tipText@8648
        }
        if (active) {
          // alloc_array@333
          alloc_array([missing expr], 1)[0] = "DeliverCorpoContract";
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
          // closure capture
          <construct0>().0 = this.cinf;
          // closure capture
          <construct0>().1 = this;
          // closure : <none>@20812
          tmp.obj.onClick = (_: other) -> {
            // onSend@20804
            reg0.1.onSend(reg0.0);
          };
          var __attrib = this.cinf.canDeliver;
          // initStyle@3802
          tmp.initStyle("enable", __attrib);
        }
      }
    }
    // updateCycleTime@20802
    this.updateCycleTime();
    // addClass@3794
    this.dom.addClass("select-window");
    // set_enableClose@10232
    // set_enableModal@10234
    // get_game@8357
    // getCurrentCycle@20751
    var cycle = getCurrentCycle(this.get_game().state);
    this.cycleWhenInit = cycle.index;
  }

  function regularUpdate(_: Float) {
    // regularUpdate@10252
    this.regularUpdate(dt);
    // updateCycleTime@20802
    this.updateCycleTime();
  }

  function updateCycleTime() {
    if (this.cycleInfo == null) {
      return;
    }
    // get_game@8357
    // getCurrentCycle@20751
    var cycle = getCurrentCycle(this.get_game().state);
    if (cycle.index != this.cycleWhenInit) {
      this.contracts = null;
      // rebuild@10243
      this.rebuild();
    } else {
      var now = now();
      // getTime@418
      var remainingSeconds = 0;
      remainingSeconds = cycle.endTimeStamp - now.getTime() / 1000;
      // formatTime@20759
      // set_text@8414
    }
  }

  function onAccept(_: st.CorpoContract) {
    // closure : <none>@20813
    // acceptContract@9770
    this.element.acceptContract(c.__uid, this.<none>);
  }

  function onSend(_: ui.win.elt.ContractInfo) {
    var c = cinf.contract;
    // getDeliverValues@20685
    var values = cinf.getDeliverValues();
    // closure : <none>@20814
    // deliver@20744
    c.deliver(cinf.status.startCycle, values, this.<none>);
  }
}

static function <none>(_: other) {
  if (reg0.1.status != null) {
    if (reg0.0) {
      // togglePin@20689
      reg0.1.togglePin(null);
    }
  }
}

static function <none>(_: other, _: Bool) {
  // get_game@8357
  // regularUpdate@13752
  _.1.get_game().ui.pinnedContractsView.regularUpdate(0);
  // set_pinned@20686
}

static function <none>(b: ui.win.elt.ContractInfo, _: Bool) {
  if (reg1) {
    if (b != null) {
      if (b.parent != null) {
        b.parent.visible(b);
      }
    }
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.elt.ContractInfo {
  return new ui.win.elt.ContractInfo@13024(args.array(0), args.array(1), args.array(2), args.array(3), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(uid: ui.win.elt.ContractList, _: other): Int {
  // get_game@8357
  // get_game@8357
  var h = reg1 >> 32 ^ reg1 ^ uid.get_game().me.__uid >> 32 ^ uid.get_game().me.__uid;
  h = h ^ h >> 16;
  h = h * 2146121005;
  h = h ^ h >> 15;
  h = h * -2073254261;
  h = h ^ h >> 16;
  return h;
}

static function <none>(d: ui.win.elt.ContractList, _: other): Int {
  // isActive@20798
  if (d.isActive(reg1.s)) {
    return -1;
  }
  // allowContract@20799
  if (d.allowContract(reg1.c)) {
    return 0;
  }
  return 1;
}

static function <none>(c1: other, c2: other, _: other): Int {
  var ds = c1.1(c2) - c1.1(reg2);
  if (ds != 0) {
    return ds;
  }
  return c1.0(c2.c.__uid) - c1.0(reg2.c.__uid);
}

static function <none>(_: Function, _: Dynamic, _: Dynamic): Int {
  return reg0(reg1, reg2);
}

static function <none>(cl: ui.win.elt.ContractList, _: hl.types.ArrayObj) {
  // set_visible@10235
  while (reg1.length > 0) {
    if (reg1.length <= 0) {
      var c = null;
    }
    c = reg1.array[0];
    0++;
    new dynobj@10325()["c"] = c;
    // push@64
  }
  // get_game@8357
  var corpo = cl.get_game().me.nameRef.corpo;
  if (corpo != null) {
    if (corpo.activeContracts == null) {
    }
    while (corpo.activeContracts.array.length > 0) {
      reg5++;
      if (corpo.activeContracts.array.length <= 0) {
        var s = null;
      }
      s = corpo.activeContracts.array.array[0];
      // get_who@20709
      if (s.contract.get_who().kind != cl.element.kind) {
        continue;
      }
      // get_isTutorial@20712
      if (s.contract.get_isTutorial()) {
        // get_game@8357
        if (s.acceptedBy != cl.get_game().me) {
          continue;
        }
      }
      // isExpired@20717
      if (s.contract.isExpired(s)) {
        continue;
      }
      // isOverCompletionLimit@20718
      if (s.contract.isOverCompletionLimit(corpo)) {
        continue;
      }
      // push@64
    }
    // get_completedContractsThisCycle@6710
    while (corpo.get_completedContractsThisCycle().length > 0) {
      if (corpo.get_completedContractsThisCycle().length <= 0) {
        s = null;
      }
      s = corpo.get_completedContractsThisCycle().array[0];
      0++;
      if (s.contract.inf.npc != cl.element.kind) {
        continue;
      }
      // get_isTutorial@20712
      if (s.contract.get_isTutorial()) {
        // get_game@8357
        if (s.acceptedBy != cl.get_game().me) {
          continue;
        }
      }
      // getMaxCompletionCount@20714
      if (s.contract.getMaxCompletionCount() > 1) {
        // isOverCompletionLimit@20718
        if (!s.contract.isOverCompletionLimit(corpo)) {
          continue;
        }
      }
      // push@64
    }
  }
  // closure : <none>@20807
  var hash = cl.<none>;
  // closure : <none>@20808
  var getScore = cl.<none>;
  // closure capture
  <construct0>().0 = hash;
  // closure capture
  <construct0>().1 = getScore;
  // closure : <none>@20809
  if ((c1: other, c2: other, _: other) -> {
    var ds = c1.1(c2) - c1.1(reg2);
    if (ds != 0) {
      return ds;
    }
    return c1.0(c2.c.__uid) - c1.0(reg2.c.__uid);
  } == null) {
  } else {
    // closure : <none>@20810
  }
  // sort@68
  cl.contracts.sort((c1: other, c2: other, _: other) -> {
    var ds = c1.1(c2) - c1.1(reg2);
    if (ds != 0) {
      return ds;
    }
    return c1.0(c2.c.__uid) - c1.0(reg2.c.__uid);
  }.<none>);
  if (cl.contracts.length == 0) {
    // setReturnDialog@9670
    cl.element.setReturnDialog("NoContract");
    if (cl != null) {
      if (cl.parent != null) {
        cl.parent.visible(cl);
      }
    }
    return;
  }
  // rebuild@10243
  cl.rebuild();
}

static function <none>(_: other) {
  // onAccept@20803
  reg0.1.onAccept(reg0.0);
}

static function <none>(_: other) {
  // onSend@20804
  reg0.1.onSend(reg0.0);
}

static function <none>(ok: ui.win.elt.ContractList, _: Bool) {
  ok.contracts = null;
  // rebuild@10243
  ok.rebuild();
}

static function <none>(ok: ui.win.elt.ContractList, _: Bool) {
  ok.contracts = null;
  // rebuild@10243
  ok.rebuild();
}

