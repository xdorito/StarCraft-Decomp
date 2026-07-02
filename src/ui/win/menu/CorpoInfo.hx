// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.menu.$CorpoInfo extends hl.Class {
  var ref: domkit.CompCorpoInfo;

  dynamic function __constructor__(_: st.Corpo) {
    if (corpo == null) {
      // get_game@8357
      corpo = this.get_game().me.nameRef.corpo;
    }
    this.corpo = corpo;
    if (corpo != null) {
      // getName@6712
      this.forcedTitle = corpo.getName();
    }
    // __constructor__@15824
    __constructor__(this);
  }
}

class ui.win.menu.$CorpoAssets extends hl.Class {
  var ref: domkit.CompCorpoAssets;

  dynamic function __constructor__(parent: st.Corpo, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    var storages = c.storages;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("corpo-assets", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("corpo-assets", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gscroll"});
    if (c.currentDebt > 0) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    }
    if (c.currentDebt > 0) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist content"});
      if (c.singlePlayer != null) {
      }
      // alloc_array@333
      if ("CorpoCredits" == null) {
      } else {
        // getCache@17608
      }
      alloc_array([missing expr], 2)[0] = getCache("CorpoCredits");
      alloc_array([missing expr], 2)[1] = c.currentDebt;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "count"});
    // itos@24
    // __alloc__@16
    // __add__@21
    // getAttribute@6720
    // ftos@618
    // __alloc__@16
    // __add__@21
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "labels"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "glabel name"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "glabel location"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist content"});
    if (c.ownedShips == null) {
    }
    while (c.ownedShips.array.length > 0) {
      reg20++;
      if (c.ownedShips.array.length <= 0) {
        var s = null;
      }
      s = c.ownedShips.array.array[0];
      if (s != null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "asset"});
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "name"});
        // getName@10768
        // set_text@8414
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = s;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("space-location", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      }
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "count"});
    // itos@24
    // __alloc__@16
    // __add__@21
    // getAttribute@6720
    // ftos@618
    // __alloc__@16
    // __add__@21
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "labels"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "glabel name"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "glabel location"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist content"});
    if (c.ownedBases == null) {
    }
    while (c.ownedBases.array.length > 0) {
      reg20++;
      if (c.ownedBases.array.length <= 0) {
        var b = null;
      }
      b = c.ownedBases.array.array[0];
      if (b != null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "asset"});
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "name"});
        // getName@17154
        // set_text@8414
        // alloc_array@333
        // get_mainBuilding@17123
        alloc_array([missing expr], 1)[0] = b.get_mainBuilding();
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("space-location", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      }
    }
    if (storages.array.length > 0) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh3"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gline"});
    }
    if (storages.array.length > 0) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "labels"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "glabel name"});
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "glabel location"});
      // set_text@8414
    }
    if (storages.array.length > 0) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist content"});
      if (storages == null) {
      }
      while (storages.array.length > 0) {
        reg20++;
        if (storages.array.length <= 0) {
          s = null;
        }
        s = storages.array.array[0];
        // getCapacities@7136
        var cap = s.getCapacities();
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "asset storage"});
        // alloc_array@333
        // check@14
        if (ent.b.$Station.check(s.parentState)) {
        }
        alloc_array([missing expr], 1)[0] = null;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("space-location", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "tot"});
        // itos@24
        // __alloc__@16
        // __add__@21
        // ftos@618
        // __alloc__@16
        // __add__@21
        // set_text@8414
      }
    }
  }
}

class ui.win.menu.$CorpoCreate extends hl.Class {
  var ref: domkit.CompCorpoCreate;

  dynamic function __constructor__(_: st.Corpo) {
    this.corpo = corpo;
    // __constructor__@10257
    __constructor__(this);
  }
}

class ui.win.menu.$CorpoLog extends hl.Class {
  var ref: domkit.CompCorpoLog;

  dynamic function __constructor__(parent: st.Corpo, _: h2d.Object) {
    this.maskChatMessage = false;
    this.corpo = corpo;
    // __constructor__@15474
    __constructor__(this, parent);
  }
}

class ui.win.menu.$CorpoPage extends hl.Class {
  var showChatMessage: Bool;
  var ref: domkit.CompCorpoPage;

  dynamic function __constructor__(parent: st.Corpo, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(reg3, parent);
    this.corpo = corpo;
    // get_game@8357
    var me = reg3.get_game().me;
    // hasRight@6717
    var pendingInvites = if (hasRight(corpo, me, "CorpoCanInvite", null, null)) {
      // alloc_array@333
      // <none>@334
      if (corpo.pendingInvites == null) {
      }
      while (corpo.pendingInvites.array.length > 0) {
        reg21++;
        if (corpo.pendingInvites.array.length <= 0) {
          var p = null;
        }
        p = corpo.pendingInvites.array.array[0];
        if (p != null) {
          // isValid@21059
        }
        if (null) {
          // push@64
        }
      }
      <none>(alloc_array([missing expr], 0));
    } else {
      // alloc_array@333
      // <none>@334
      <none>(alloc_array([missing expr], 0));
    };
    // hasRight@6717
    if (!hasRight(corpo, me, "CorpoCanRemoveUser", null, null)) {
      // hasRight@6717
      if (!hasRight(corpo, me, "CorpoCanPromoteUser", null, null)) {
        // hasRight@6717
      }
    }
    var hasMemberOptions = if (!hasRight(corpo, me, "CorpoCanDemoteUser", null, null)) {
      false;
    } else {
      true;
    };
    // get_game@8357
    // isOwner@6726
    var isOwner = corpo.isOwner(reg3.get_game().me);
    // closure : <none>@21153
    if (this.<none> == null) {
    } else {
      // closure : <none>@21154
    }
    // filter@21152
    var contracts = filter(corpo.activeContracts, this.<none>.<none>);
    var soloCount = 0;
    while (contracts.length > 0) {
      if (contracts.length <= 0) {
      }
      0++;
      // get_isTutorial@20712
      if (contracts.array[0].contract.get_isTutorial()) {
        soloCount++;
      }
    }
    // itos@24
    // __alloc__@16
    // __add__@21
    // getMaxContracts@6728
    // itos@24
    // __alloc__@16
    // __add__@21
    if (soloCount == 0) {
    } else {
      // __add__@21
    }
    // __add__@21
    var contractsCount = reg23.length - soloCount + "/" + corpo.getMaxContracts() + " " + $Texts.corpo_contracts_count_solo({count: soloCount});
    if (corpo.members == null) {
    }
    this.members = corpo.members.array;
    this.infosEditBtn = null;
    this.infosValidateBtn = null;
    this.infosText = null;
    this.infosInput = null;
    this.chatMessageFilter = null;
    this.corpoLog = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("corpo-page", reg3, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("corpo-page", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "column left"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "cat resources"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "r"});
    // alloc_array@333
    if ("CorpoReputation" == null) {
    } else {
      // getCache@17608
    }
    alloc_array([missing expr], 2)[0] = getCache("CorpoReputation");
    alloc_array([missing expr], 2)[1] = corpo.reputation;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "r"});
    // alloc_array@333
    if ("LicensePoints" == null) {
    } else {
      // getCache@17608
    }
    alloc_array([missing expr], 2)[0] = getCache("LicensePoints");
    alloc_array([missing expr], 2)[1] = corpo.licensePoints;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "r"});
    if ("CorpoCredits" == null) {
    } else {
      // getCache@17608
    }
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = getCache("CorpoCredits");
    alloc_array([missing expr], 2)[1] = corpo.__credits / 100 + corpo.__credits % 100 / 100;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
    // getAttribute@6720
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "CorpoTransfer";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // closure capture
    <construct0>().0 = false;
    // closure capture
    <construct0>().1 = reg3;
    // closure : <none>@21155
    tmp.obj.onClick = (_: other) -> {
      // openTransfer@21146
      reg0.1.openTransfer(reg0.0);
    };
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "r"});
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = "CorpoUpkeep";
    // getCurrentUpkeep@6746
    alloc_array([missing expr], 2)[1] = -corpo.getCurrentUpkeep();
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("attribute", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "cat assets"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "CorpoAssetTransfer";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // closure capture
    <construct0>().0 = true;
    // closure capture
    <construct0>().1 = reg3;
    // closure : <none>@21156
    tmp.obj.onClick = (_: other) -> {
      // openTransfer@21146
      reg0.1.openTransfer(reg0.0);
    };
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = corpo;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("corpo-assets", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "column mid"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "cat custom-infos"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // hasRight@21138
    if (reg3.hasRight("CorpoCanEditInternalInfos", null)) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "infos-actions"});
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "Edit";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "infos-edit-btn"});
      this.infosEditBtn = tmp.obj;
      // closure capture
      <construct0>().0 = true;
      // closure capture
      <construct0>().1 = reg3;
      // closure : <none>@21157
      tmp.obj.onClick = (_: other) -> {
        // editInfos@21147
        reg0.1.editInfos(reg0.0);
      };
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "Validate";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "infos-validate-btn"});
      this.infosValidateBtn = tmp.obj;
      // closure capture
      <construct0>().0 = false;
      // closure capture
      <construct0>().1 = reg3;
      // closure : <none>@21158
      tmp.obj.onClick = (_: other) -> {
        // editInfos@21147
        reg0.1.editInfos(reg0.0);
      };
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gscroll infos"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "infos-text"});
    this.infosText = tmp.obj;
    if (corpo.internalInfos != null) {
    }
    // htmlEscape@16268
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("input", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "infos-input"});
    this.infosInput = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "cat contracts"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "count"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "contract-level"});
    // set_tipText@8648
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gscroll"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist contract-list"});
    while (reg23.length > 0) {
      if (reg23.length <= 0) {
        var c = null;
      }
      c = reg23.array[0];
      0++;
      // alloc_array@333
      alloc_array([missing expr], 4)[0] = c.contract;
      alloc_array([missing expr], 4)[1] = c;
      alloc_array([missing expr], 4)[2] = false;
      alloc_array([missing expr], 4)[3] = true;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("contract-info", tmp, alloc(<none>(alloc_array([missing expr], 4)), true), null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "column right"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "cat members"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "count"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // itos@24
    // __alloc__@16
    // __add__@21
    // getMaxMembers@6727
    // itos@24
    // __alloc__@16
    // __add__@21
    // set_text@8414
    if (!isOwner) {
    }
    if (hasMemberOptions) {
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
      if (isOwner) {
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = "CorpoManageGroups";
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
        // closure : openSetup@21150
        tmp.obj.onClick = reg3.openSetup;
      }
      if (hasMemberOptions) {
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = "CorpoUserOptions";
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
        // closure : toggleUserOptions@21143
        tmp.obj.onClick = reg3.toggleUserOptions;
      }
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "members-list"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
    while (this.members.length > 0) {
      if (this.members.length <= 0) {
        var m = null;
      }
      m = this.members.array[0];
      0++;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "m"});
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = m.player;
      alloc_array([missing expr], 2)[1] = true;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("player-tag", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "group"});
      // getGroup@6718
      // getName@11612
      // set_text@8414
      if (hasMemberOptions) {
        // get_game@8357
        if (m.player != reg3.get_game().me) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "opt"});
          // hasRight@21138
          if (reg3.hasRight("CorpoCanRemoveUser", m.player)) {
            // alloc_array@333
            alloc_array([missing expr], 1)[0] = "CorpoUserRemove";
            // <none>@334
            // alloc@626
            // createNew@3842
            tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
            // closure capture
            <construct0>().0 = m.player;
            // closure capture
            <construct0>().1 = reg3;
            // closure : <none>@21159
            tmp.obj.onClick = (_: other) -> {
              // removeUser@21145
              reg0.1.removeUser(reg0.0);
            };
          }
          // hasRight@21138
          if (!reg3.hasRight("CorpoCanDemoteUser", m.player)) {
            // hasRight@21138
          }
          if (reg3.hasRight("CorpoCanPromoteUser", m.player)) {
            // alloc_array@333
            alloc_array([missing expr], 1)[0] = "CorpoUserPromote";
            // <none>@334
            // alloc@626
            // createNew@3842
            tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
            // closure capture
            <construct0>().0 = m.player;
            // closure capture
            <construct0>().1 = reg3;
            // closure : <none>@21160
            tmp.obj.onClick = (_: other) -> {
              // promoteUser@21148
              reg0.1.promoteUser(reg0.0);
            };
          }
        }
      }
      // get_game@8357
      if (m.player == reg3.get_game().me) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "opt force"});
        // alloc_array@333
        if (this.members.length == 1) {
        }
        alloc_array([missing expr], 1)[0] = "CorpoLeave";
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
        // closure : leaveCorpo@21149
        tmp.obj.onClick = reg3.leaveCorpo;
      }
    }
    while (pendingInvites.length > 0) {
      if (pendingInvites.length <= 0) {
        var i = null;
      }
      i = pendingInvites.array[0];
      0++;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "i"});
      // alloc_array@333
      // get_player@21058
      alloc_array([missing expr], 1)[0] = i.get_player();
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("player-tag", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "CorpoCancelInvite";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // get_player@21058
      // closure capture
      <construct0>().0 = i.get_player();
      // closure capture
      <construct0>().1 = reg3;
      // closure : <none>@21161
      tmp.obj.onClick = (_: other) -> {
        // cancelInvite@21144
        reg0.1.cancelInvite(reg0.0);
      };
    }
    // hasRight@21138
    if (reg3.hasRight("CorpoCanInvite", null)) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "act"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "name"});
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "buttons"});
      if (pendingInvites.length > 0) {
        // alloc_array@333
        alloc_array([missing expr], 2)[0] = null;
        alloc_array([missing expr], 2)[1] = $Texts.corpo_pending_invites({count: pendingInvites.length});
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {class: "invites"});
        // closure : toggleInvites@21142
        tmp.obj.onClick = reg3.toggleInvites;
      }
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "CorpoInvite";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // closure : sendInvite@21140
      tmp.obj.onClick = reg3.sendInvite;
      // canAddMember@6713
      var __attrib = corpo.canAddMember();
      // initStyle@3802
      tmp.initStyle("enable", __attrib);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "cat log"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    if (ui.win.menu.$CorpoPage.showChatMessage) {
    }
    alloc_array([missing expr], 1)[0] = "MaskChatMessage";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "chat-message-filter"});
    this.chatMessageFilter = tmp.obj;
    // closure : toggleChatMessage@21141
    tmp.obj.onClick = reg3.toggleChatMessage;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = corpo;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("corpo-log", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "corpo-log"});
    this.corpoLog = tmp.obj;
    if (this.infosInput != null) {
      this.infosInput.multiline = true;
    }
    if (this.infosInput != null) {
      // set_visible@3102
    }
    if (this.infosValidateBtn != null) {
      // set_visible@3102
    }
    // showChatMessage@21131
    this.corpoLog.showChatMessage(ui.win.menu.$CorpoPage.showChatMessage);
  }
}

class ui.win.menu.$CorpoTransfer extends hl.Class {
  var ref: domkit.CompCorpoTransfer;

  dynamic function __constructor__(assets: st.Corpo, _: other) {
    assets = if (assets == null) {
      false;
    } else {
      assets;
    };
    this.transferGive = true;
    this.corpo = c;
    this.transferAssets = assets;
    // __constructor__@10257
    __constructor__(this);
  }
}

class ui.win.menu.$CorpoSetup extends hl.Class {
  var ref: domkit.CompCorpoSetup;

  dynamic function __constructor__(_: st.Corpo) {
    this.corpo = c;
    // getName@6712
    this.forcedTitle = this.corpo.getName();
    // alloc_array@333
    // <none>@334
    while ($Data.attribute.all.length > 0) {
      reg14++;
      if ($Data.attribute.all.length <= 0) {
        var a = null;
      }
      a = $Data.attribute.all.array[0];
      // isRightAvailable@6757
      if (this.corpo.isRightAvailable(a.id)) {
        // push@64
      }
    }
    this.rights = <none>(alloc_array([missing expr], 0));
    // __constructor__@15824
    __constructor__(this);
    // set_enableModal@10234
    // set_enableClose@10232
  }
}

class ui.win.menu.$CorpoPermits extends hl.Class {
  var ref: domkit.CompCorpoPermits;

  dynamic function __constructor__(licenses: st.Corpo, _: Bool) {
    this.licenses = licenses;
    this.corpo = corpo;
    // getName@6712
    this.forcedTitle = corpo.getName();
    // __constructor__@16555
    __constructor__(this);
  }
}

class ui.win.menu.$CorpoTabs extends hl.Class {
  var ref: domkit.CompCorpoTabs;

  dynamic function __constructor__(parent: st.Corpo, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    this.corpo = corpo;
    // getWindow@8358
    var win = this.getWindow(null);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("corpo-tabs", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("corpo-tabs", null);
    }
    // alloc_array@333
    if (corpo == null) {
    }
    alloc_array([missing expr], 1)[0] = "CorpoPageMain";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // isOfType@387
    // set_selected@10289
    // open@21346
    tmp.obj.onClick = this.open(ui.win.menu.$CorpoInfo, null);
    if (corpo != null) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "CorpoPageLicenses";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // isOfType@387
      if (isOfType(win, ui.win.menu.$CorpoPermits)) {
      }
      if (win.licenses) {
      }
      // set_selected@10289
      // open@21346
      tmp.obj.onClick = this.open(ui.win.menu.$CorpoPermits, true);
    }
    if (corpo != null) {
      // getAttribute@6720
    }
    if (null != null) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "CorpoPagePermits";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // isOfType@387
      if (isOfType(win, ui.win.menu.$CorpoPermits)) {
      }
      if (!win.licenses) {
      }
      // set_selected@10289
      // open@21346
      tmp.obj.onClick = this.open(ui.win.menu.$CorpoPermits, false);
    }
    if (corpo != null) {
      // get_game@8357
      // isOwner@6726
    }
    if (null) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "CorpoPageSetup";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // isOfType@387
      // set_selected@10289
      // open@21346
      tmp.obj.onClick = this.open(ui.win.menu.$CorpoSetup, null);
    }
    if (!$Main.CNX.takeover()) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "CorpoPageRankings";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // isOfType@387
      // set_selected@10289
      // open@21346
      tmp.obj.onClick = this.open(ui.win.menu.$CorpoRankings, null);
    }
  }
}

class ui.win.menu.$CorpoRankings extends hl.Class {
  var ref: domkit.CompCorpoRankings;

  dynamic function __constructor__(_: st.Corpo) {
    if (corpo == null) {
      // get_game@8357
      corpo = this.get_game().me.nameRef.corpo;
    }
    this.corpo = corpo;
    if (corpo != null) {
      // getRanking@6770
    }
    if (null != null) {
    } else {
      if ($Game._inst.state.quadrant.rankings.array.length <= 0) {
      }
    }
    this.rank = $Game._inst.state.quadrant.rankings.array.array[0];
    if (corpo != null) {
      // getName@6712
    }
    if (null != null) {
    }
    this.forcedTitle = $Texts.corpo_create_title;
    // __constructor__@15824
    __constructor__(this);
  }
}

class ui.win.menu.CorpoCreate extends ui.Window {
  var cost: Int;
  var corpo: st.Corpo;
  var corpoName: h2d.TextInput;
  var create: ui.comp.Button;
  static var ref: domkit.CompCorpoCreate;

  static function __constructor__(corpo: ui.win.menu.CorpoCreate, _: st.Corpo) {
    this.corpo = corpo;
    // __constructor__@10257
    __constructor__(this);
  }

  function init() {
    // init@10236
    this.init();
    if (this.corpo != null) {
    }
    this.cost = $Const.CorpoCreateCost;
    this.corpoName = null;
    this.create = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("corpo-create", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("corpo-create", null);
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
    if (this.corpo != null) {
    }
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "name ggroup"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "title"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ginput"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("input", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "corpoName"});
    this.corpoName = tmp.obj;
    // closure : checkNameChange@21048
    tmp.obj.onChange = this.checkNameChange;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "invalid"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "duplicate"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "glist warning"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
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
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = this.cost;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("cost", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // alloc_array@333
    if (this.corpo != null) {
    }
    alloc_array([missing expr], 1)[0] = "CorpoCreate";
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "create";
    new dynobj@10325()["id"] = "create";
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), new dynobj@10325());
    this.create = tmp.obj;
    // closure : onCreate@21049
    tmp.obj.onClick = this.onCreate;
    // closure : <none>@21051
    tmp.obj.confirmTextFun = this.<none>;
    // set_enableModal@10234
    // set_enableClose@10232
    // set_enable@8663
  }

  function checkNameChange() {
    // isValidName@20258
    var isValid = isValidName(this.corpoName.text, $Const.CorpoNameLength);
    // toggleClass@3797
    this.dom.toggleClass("invalid", !isValid);
    // removeClass@3796
    this.dom.removeClass("duplicate");
    // get_game@8357
    if (isValid) {
    }
    // set_enable@8663
  }

  function onCreate() {
    // closure : <none>@21052
    var onName = this.<none>;
    if (this.corpo != null) {
      // rename@6866
      this.corpo.rename(this.corpoName.text, onName);
    } else {
      // get_game@8357
      // createCorpo@7110
      this.get_game().me.createCorpo(this.corpoName.text, onName);
    }
  }
}

class ui.win.menu.CorpoInfo extends ui.win.menu.MenuWindow {
  var corpo: st.Corpo;
  var invites: hl.types.ArrayObj;
  var nocorpo: ui.comp.FmtText;
  static var ref: domkit.CompCorpoInfo;

  static function __constructor__(corpo: ui.win.menu.CorpoInfo, _: st.Corpo) {
    if (corpo == null) {
      // get_game@8357
      corpo = this.get_game().me.nameRef.corpo;
    }
    this.corpo = corpo;
    if (corpo != null) {
      // getName@6712
      this.forcedTitle = corpo.getName();
    }
    // __constructor__@15824
    __constructor__(this);
  }

  function reset() {
    // get_game@8357
    this.corpo = this.get_game().me.nameRef.corpo;
    this.invites = null;
    // rebuild@10243
    this.rebuild();
  }

  function init() {
    // init@15827
    reg1.init();
    if (this.corpo == null) {
      if (this.invites == null) {
        // alloc_array@333
        // <none>@334
        this.invites = <none>(alloc_array([missing expr], 0));
        // get_game@8357
        // closure : <none>@21091
        // loadInvites@7088
        reg1.get_game().me.loadInvites(reg1.<none>);
      }
    }
    this.nocorpo = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("corpo-info", reg1, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("corpo-info", null);
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = this.corpo;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("corpo-tabs", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    if (this.corpo != null) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = this.corpo;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("corpo-page", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    }
    if (this.corpo == null) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "nocorpo"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "nocorpo"});
      this.nocorpo = tmp.obj;
      // set_text@8414
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "CorpoCreate";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // closure : corpoCreate@21055
      tmp.obj.onClick = reg1.corpoCreate;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "invites glist"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // set_text@8414
      if (this.invites.length == 0) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
        // set_text@8414
      }
      while (this.invites.length > 0) {
        if (this.invites.length <= 0) {
          var i = null;
        }
        i = this.invites.array[0];
        0++;
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "invite"});
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = i.by;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("player-tag", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
        // set_text@8414
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = i.corpo;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("corpo-tag", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = "CorpoAcceptInvite";
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
        // closure capture
        <construct0>().0 = this;
        // closure capture
        <construct0>().1 = i;
        // closure : <none>@21092
        tmp.obj.onClick = (_: other) -> {
          // acceptInvite@21056
          reg0.0.acceptInvite(true, reg0.1.corpo);
        };
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = "CorpoDenyInvite";
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
        // closure capture
        <construct0>().0 = this;
        // closure capture
        <construct0>().1 = i;
        // closure : <none>@21093
        tmp.obj.onClick = (_: other) -> {
          // acceptInvite@21056
          reg0.0.acceptInvite(false, reg0.1.corpo);
        };
      }
    }
  }

  function corpoCreate() {}

  function acceptInvite(c: Bool, _: st.Corpo) {
    // get_game@8357
    // closure capture
    <construct0>().0 = b;
    // closure capture
    <construct0>().1 = c;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@21094
    // acceptRefuseInvite@7089
    this.get_game().me.acceptRefuseInvite(c.__uid, b, (ok: other, _: Bool) -> {
      // reset@21053
      ok.2.reset();
      if (reg1) {
        if (ok.0) {
          // getName@6712
          // message@13689
        }
      }
    });
  }

  function update(_: Float) {
    if (this.corpo != null) {
      // get_game@8357
      // isMember@6725
      if (!this.corpo.isMember(this.get_game().me)) {
        // reset@21053
        this.reset();
        return;
      }
    }
    // update@10251
    this.update(dt);
  }
}

class ui.win.menu.CorpoLog extends ui.comp.DynElement {
  var corpo: st.Corpo;
  var maskChatMessage: Bool;
  var content: h2d.Flow;
  var chatMessage: h2d.TextInput;
  static var ref: domkit.CompCorpoLog;

  static function __constructor__(corpo: ui.win.menu.CorpoLog, parent: st.Corpo, _: h2d.Object) {
    this.maskChatMessage = false;
    this.corpo = corpo;
    // __constructor__@15474
    __constructor__(this, parent);
  }

  function init() {
    // init@15471
    reg1.init();
    this.content = null;
    this.chatMessage = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("corpo-log", reg1, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("corpo-log", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "content gscroll";
    new dynobj@10325()["id"] = "content";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.content = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
    while (this.corpo.activityLog.length > 0) {
      if (this.corpo.activityLog.length <= 0) {
        var l = null;
      }
      l = this.corpo.activityLog.array[0];
      0++;
      if (this.maskChatMessage) {
      }
      if (l.msg.constructorIndex != 4) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
        // formatLog@21127
        // set_text@8414
      }
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "chat"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ginput"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("input", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "chatMessage"});
    this.chatMessage = tmp.obj;
    // closure : onInputKey@21128
    tmp.obj.onKeyDown = reg1.onInputKey;
    // closure : onInputChange@21129
    tmp.obj.onChange = reg1.onInputChange;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "CorpoSendMessage";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // closure : sendMessage@21130
    tmp.obj.onClick = reg1.sendMessage;
    // closure : <none>@21133
    // registerCheckRebuild@15472
    var onAfterReflow = this.content.onAfterReflow;
    // closure capture
    <construct0>().0 = this;
    // closure capture
    <construct0>().1 = onAfterReflow;
    // closure : <none>@21134
    this.content.onAfterReflow = (_: other) -> {
      // scrollToBottom@21125
      reg0.0.scrollToBottom();
      reg0.1();
      reg0.0.content.onAfterReflow = reg0.1;
    };
  }

  function scrollToBottom() {
    // set_scrollPosY@8302
  }

  function rebuild() {
    var prevMsg = this.chatMessage;
    var prevFocus = if (this.chatMessage != null) {
      // hasFocus@12345
      this.chatMessage.hasFocus();
    } else {
      null;
    };
    // rebuild@15473
    this.rebuild();
    if (prevFocus == null) {
    }
    // loadState@12322
    this.chatMessage.loadState(prevMsg, prevFocus);
  }

  function formatLog(_: other): <none> {
    var texts = $Texts.corpo_logs;
    switch (l.msg.constructorIndex) {
      case 0:
        var text = texts.memberjoined;
      case 1:
        text = texts.memberleft;
      case 2:
        var uid = l.msg.0;
        // get@1754
        text = texts.contract({name: get(uid).title});
      case 3:
        uid = l.msg.0;
        // get@1754
        text = texts.contract_fail({name: get(uid).title});
      case 4:
        var msg = l.msg.0;
        // htmlEscape@16268
        text = texts.chat({msg: htmlEscape(msg, null)});
    }
    // fromTime@431
    var time = fromTime(l.time);
    // getTime@418
    var fmt = "[%m-%d %H:%M]";
    fmt = "[%H:%M]";
    // format@2503
    // __add__@21
    // __add__@21
    if (l.who == null) {
    } else {
      // getName@6895
      // __add__@21
    }
    // __add__@21
    // __add__@21
    return "<small>" + format(time, fmt) + "</small> " + l.who.getName() + " " + text;
  }

  function onInputKey(_: hxd.Event) {
    if (e.keyCode != 13) {
    }
    if (e.keyCode == 108) {
      // sendMessage@21130
      this.sendMessage();
      e.keyCode = -1;
    }
    if (e.keyCode == 27) {
      e.propagate = false;
    }
    if (e.keyCode == 9) {
      e.keyCode = -1;
      // random@386
      // itos@24
      // __alloc__@16
      // __add__@21
      // chat@6856
      this.corpo.chat("" + random(10000));
    }
  }

  function onInputChange() {
    // getMaxCharacters@13774
    var max = getMaxCharacters([unknown enum variant]);
    if (this.chatMessage.text.length > max) {
      // substring@9
      // set_text@12331
    }
  }

  function sendMessage() {
    // cleanMessage@13773
    var text = cleanMessage(this.chatMessage.text, [unknown enum variant]);
    if (text.length > 0) {
      // chat@6856
      this.corpo.chat(text);
      // get_game@8357
      // rpcSendChatMessage@7119
      this.get_game().me.rpcSendChatMessage(this.chatMessage.text, [unknown enum variant]);
    }
    // set_text@12331
    // scrollToBottom@21125
    this.scrollToBottom();
  }

  function showChatMessage(_: Bool) {
    this.maskChatMessage = !b;
    // rebuild@21126
    this.rebuild();
  }
}

class ui.win.menu.CorpoPage extends ui.comp.Element {
  var corpo: st.Corpo;
  var members: hl.types.ArrayObj;
  var infosEditBtn: ui.comp.Button;
  var infosValidateBtn: ui.comp.Button;
  var infosText: ui.comp.FmtText;
  var infosInput: h2d.TextInput;
  var chatMessageFilter: ui.comp.Button;
  var corpoLog: ui.win.menu.CorpoLog;
  static var showChatMessage: Bool;
  static var ref: domkit.CompCorpoPage;

  static function __constructor__(corpo: ui.win.menu.CorpoPage, parent: st.Corpo, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(reg3, parent);
    this.corpo = corpo;
    // get_game@8357
    var me = reg3.get_game().me;
    // hasRight@6717
    var pendingInvites = if (hasRight(corpo, me, "CorpoCanInvite", null, null)) {
      // alloc_array@333
      // <none>@334
      if (corpo.pendingInvites == null) {
      }
      while (corpo.pendingInvites.array.length > 0) {
        reg21++;
        if (corpo.pendingInvites.array.length <= 0) {
          var p = null;
        }
        p = corpo.pendingInvites.array.array[0];
        if (p != null) {
          // isValid@21059
        }
        if (null) {
          // push@64
        }
      }
      <none>(alloc_array([missing expr], 0));
    } else {
      // alloc_array@333
      // <none>@334
      <none>(alloc_array([missing expr], 0));
    };
    // hasRight@6717
    if (!hasRight(corpo, me, "CorpoCanRemoveUser", null, null)) {
      // hasRight@6717
      if (!hasRight(corpo, me, "CorpoCanPromoteUser", null, null)) {
        // hasRight@6717
      }
    }
    var hasMemberOptions = if (!hasRight(corpo, me, "CorpoCanDemoteUser", null, null)) {
      false;
    } else {
      true;
    };
    // get_game@8357
    // isOwner@6726
    var isOwner = corpo.isOwner(reg3.get_game().me);
    // closure : <none>@21153
    if (this.<none> == null) {
    } else {
      // closure : <none>@21154
    }
    // filter@21152
    var contracts = filter(corpo.activeContracts, this.<none>.<none>);
    var soloCount = 0;
    while (contracts.length > 0) {
      if (contracts.length <= 0) {
      }
      0++;
      // get_isTutorial@20712
      if (contracts.array[0].contract.get_isTutorial()) {
        soloCount++;
      }
    }
    // itos@24
    // __alloc__@16
    // __add__@21
    // getMaxContracts@6728
    // itos@24
    // __alloc__@16
    // __add__@21
    if (soloCount == 0) {
    } else {
      // __add__@21
    }
    // __add__@21
    var contractsCount = reg23.length - soloCount + "/" + corpo.getMaxContracts() + " " + $Texts.corpo_contracts_count_solo({count: soloCount});
    if (corpo.members == null) {
    }
    this.members = corpo.members.array;
    this.infosEditBtn = null;
    this.infosValidateBtn = null;
    this.infosText = null;
    this.infosInput = null;
    this.chatMessageFilter = null;
    this.corpoLog = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("corpo-page", reg3, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("corpo-page", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "column left"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "cat resources"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "r"});
    // alloc_array@333
    if ("CorpoReputation" == null) {
    } else {
      // getCache@17608
    }
    alloc_array([missing expr], 2)[0] = getCache("CorpoReputation");
    alloc_array([missing expr], 2)[1] = corpo.reputation;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "r"});
    // alloc_array@333
    if ("LicensePoints" == null) {
    } else {
      // getCache@17608
    }
    alloc_array([missing expr], 2)[0] = getCache("LicensePoints");
    alloc_array([missing expr], 2)[1] = corpo.licensePoints;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "r"});
    if ("CorpoCredits" == null) {
    } else {
      // getCache@17608
    }
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = getCache("CorpoCredits");
    alloc_array([missing expr], 2)[1] = corpo.__credits / 100 + corpo.__credits % 100 / 100;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
    // getAttribute@6720
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "CorpoTransfer";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // closure capture
    <construct0>().0 = false;
    // closure capture
    <construct0>().1 = reg3;
    // closure : <none>@21155
    tmp.obj.onClick = (_: other) -> {
      // openTransfer@21146
      reg0.1.openTransfer(reg0.0);
    };
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "r"});
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = "CorpoUpkeep";
    // getCurrentUpkeep@6746
    alloc_array([missing expr], 2)[1] = -corpo.getCurrentUpkeep();
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("attribute", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "cat assets"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "CorpoAssetTransfer";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // closure capture
    <construct0>().0 = true;
    // closure capture
    <construct0>().1 = reg3;
    // closure : <none>@21156
    tmp.obj.onClick = (_: other) -> {
      // openTransfer@21146
      reg0.1.openTransfer(reg0.0);
    };
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = corpo;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("corpo-assets", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "column mid"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "cat custom-infos"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // hasRight@21138
    if (reg3.hasRight("CorpoCanEditInternalInfos", null)) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "infos-actions"});
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "Edit";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "infos-edit-btn"});
      this.infosEditBtn = tmp.obj;
      // closure capture
      <construct0>().0 = true;
      // closure capture
      <construct0>().1 = reg3;
      // closure : <none>@21157
      tmp.obj.onClick = (_: other) -> {
        // editInfos@21147
        reg0.1.editInfos(reg0.0);
      };
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "Validate";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "infos-validate-btn"});
      this.infosValidateBtn = tmp.obj;
      // closure capture
      <construct0>().0 = false;
      // closure capture
      <construct0>().1 = reg3;
      // closure : <none>@21158
      tmp.obj.onClick = (_: other) -> {
        // editInfos@21147
        reg0.1.editInfos(reg0.0);
      };
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gscroll infos"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "infos-text"});
    this.infosText = tmp.obj;
    if (corpo.internalInfos != null) {
    }
    // htmlEscape@16268
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("input", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "infos-input"});
    this.infosInput = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "cat contracts"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "count"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "contract-level"});
    // set_tipText@8648
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gscroll"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist contract-list"});
    while (reg23.length > 0) {
      if (reg23.length <= 0) {
        var c = null;
      }
      c = reg23.array[0];
      0++;
      // alloc_array@333
      alloc_array([missing expr], 4)[0] = c.contract;
      alloc_array([missing expr], 4)[1] = c;
      alloc_array([missing expr], 4)[2] = false;
      alloc_array([missing expr], 4)[3] = true;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("contract-info", tmp, alloc(<none>(alloc_array([missing expr], 4)), true), null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "column right"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "cat members"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "count"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // itos@24
    // __alloc__@16
    // __add__@21
    // getMaxMembers@6727
    // itos@24
    // __alloc__@16
    // __add__@21
    // set_text@8414
    if (!isOwner) {
    }
    if (hasMemberOptions) {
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
      if (isOwner) {
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = "CorpoManageGroups";
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
        // closure : openSetup@21150
        tmp.obj.onClick = reg3.openSetup;
      }
      if (hasMemberOptions) {
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = "CorpoUserOptions";
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
        // closure : toggleUserOptions@21143
        tmp.obj.onClick = reg3.toggleUserOptions;
      }
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "members-list"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
    while (this.members.length > 0) {
      if (this.members.length <= 0) {
        var m = null;
      }
      m = this.members.array[0];
      0++;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "m"});
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = m.player;
      alloc_array([missing expr], 2)[1] = true;
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("player-tag", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "group"});
      // getGroup@6718
      // getName@11612
      // set_text@8414
      if (hasMemberOptions) {
        // get_game@8357
        if (m.player != reg3.get_game().me) {
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "opt"});
          // hasRight@21138
          if (reg3.hasRight("CorpoCanRemoveUser", m.player)) {
            // alloc_array@333
            alloc_array([missing expr], 1)[0] = "CorpoUserRemove";
            // <none>@334
            // alloc@626
            // createNew@3842
            tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
            // closure capture
            <construct0>().0 = m.player;
            // closure capture
            <construct0>().1 = reg3;
            // closure : <none>@21159
            tmp.obj.onClick = (_: other) -> {
              // removeUser@21145
              reg0.1.removeUser(reg0.0);
            };
          }
          // hasRight@21138
          if (!reg3.hasRight("CorpoCanDemoteUser", m.player)) {
            // hasRight@21138
          }
          if (reg3.hasRight("CorpoCanPromoteUser", m.player)) {
            // alloc_array@333
            alloc_array([missing expr], 1)[0] = "CorpoUserPromote";
            // <none>@334
            // alloc@626
            // createNew@3842
            tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
            // closure capture
            <construct0>().0 = m.player;
            // closure capture
            <construct0>().1 = reg3;
            // closure : <none>@21160
            tmp.obj.onClick = (_: other) -> {
              // promoteUser@21148
              reg0.1.promoteUser(reg0.0);
            };
          }
        }
      }
      // get_game@8357
      if (m.player == reg3.get_game().me) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "opt force"});
        // alloc_array@333
        if (this.members.length == 1) {
        }
        alloc_array([missing expr], 1)[0] = "CorpoLeave";
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
        // closure : leaveCorpo@21149
        tmp.obj.onClick = reg3.leaveCorpo;
      }
    }
    while (pendingInvites.length > 0) {
      if (pendingInvites.length <= 0) {
        var i = null;
      }
      i = pendingInvites.array[0];
      0++;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "i"});
      // alloc_array@333
      // get_player@21058
      alloc_array([missing expr], 1)[0] = i.get_player();
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("player-tag", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "CorpoCancelInvite";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // get_player@21058
      // closure capture
      <construct0>().0 = i.get_player();
      // closure capture
      <construct0>().1 = reg3;
      // closure : <none>@21161
      tmp.obj.onClick = (_: other) -> {
        // cancelInvite@21144
        reg0.1.cancelInvite(reg0.0);
      };
    }
    // hasRight@21138
    if (reg3.hasRight("CorpoCanInvite", null)) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "act"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "name"});
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "buttons"});
      if (pendingInvites.length > 0) {
        // alloc_array@333
        alloc_array([missing expr], 2)[0] = null;
        alloc_array([missing expr], 2)[1] = $Texts.corpo_pending_invites({count: pendingInvites.length});
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {class: "invites"});
        // closure : toggleInvites@21142
        tmp.obj.onClick = reg3.toggleInvites;
      }
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "CorpoInvite";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // closure : sendInvite@21140
      tmp.obj.onClick = reg3.sendInvite;
      // canAddMember@6713
      var __attrib = corpo.canAddMember();
      // initStyle@3802
      tmp.initStyle("enable", __attrib);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "cat log"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    if (ui.win.menu.$CorpoPage.showChatMessage) {
    }
    alloc_array([missing expr], 1)[0] = "MaskChatMessage";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "chat-message-filter"});
    this.chatMessageFilter = tmp.obj;
    // closure : toggleChatMessage@21141
    tmp.obj.onClick = reg3.toggleChatMessage;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = corpo;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("corpo-log", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "corpo-log"});
    this.corpoLog = tmp.obj;
    if (this.infosInput != null) {
      this.infosInput.multiline = true;
    }
    if (this.infosInput != null) {
      // set_visible@3102
    }
    if (this.infosValidateBtn != null) {
      // set_visible@3102
    }
    // showChatMessage@21131
    this.corpoLog.showChatMessage(ui.win.menu.$CorpoPage.showChatMessage);
  }

  function hasRight(t: <none>, _: st.Player): Bool {
    // get_game@8357
    // hasRight@6717
    return hasRight(this.corpo, this.get_game().me, r, t, null);
  }

  function rebuild() {
    // getWindow@8358
    this.getWindow(null).lineHeight();
  }

  function sendInvite() {
    // get_game@8357
    // closure : <none>@21162
    // ask@13691
    ask(this.get_game().ui, "SearchUserName", this.<none>, null, null, null);
  }

  function toggleChatMessage() {
    ui.win.menu.$CorpoPage.showChatMessage = !ui.win.menu.$CorpoPage.showChatMessage;
    // showChatMessage@21131
    this.corpoLog.showChatMessage(ui.win.menu.$CorpoPage.showChatMessage);
    if (ui.win.menu.$CorpoPage.showChatMessage) {
    }
    // set_icon@10286
  }

  function toggleInvites() {
    // toggleClass@3797
    this.dom.toggleClass("show-invites", null);
  }

  function toggleUserOptions() {
    // toggleClass@3797
    this.dom.toggleClass("show-user-options", null);
  }

  function cancelInvite(_: st.Player) {
    // closure : <none>@21164
    // cancelInvite@6861
    this.corpo.cancelInvite(p, this.<none>);
  }

  function removeUser(_: st.Player) {
    // closure : <none>@21165
    // removeUser@6862
    this.corpo.removeUser(p, this.<none>);
  }

  function openTransfer(_: Bool) {}

  function editInfos(_: Bool) {
    if (edit) {
      // set_visible@3102
      // set_visible@3102
      // set_visible@3102
      // set_visible@3102
      if (this.corpo.internalInfos != null) {
      }
      // set_text@12331
      if (this.infosInput.text.length > 0) {
        this.infosInput.selectionRange = {length: this.infosInput.text.length, start: 0};
      }
      // focus@12341
      this.infosInput.focus();
    } else {
      // closure : <none>@21172
      // editInternalInfos@6858
      this.corpo.editInternalInfos(this.infosInput.text, this.<none>);
    }
  }

  function promoteUser(_: st.Player) {
    // get_game@8357
    // getGroup@6718
    var my = this.corpo.getGroup(reg2.get_game().me);
    // getGroup@6718
    var group = this.corpo.getGroup(p);
    // get_game@8357
    // hasRight@6717
    var startGid = if (hasRight(this.corpo, reg2.get_game().me, "CorpoCanPromoteUser", p, null)) {
      my.index;
    } else {
      group.index;
    };
    // get_game@8357
    // hasRight@6717
    var endGid = if (hasRight(this.corpo, reg2.get_game().me, "CorpoCanDemoteUser", p, null)) {
      this.corpo.groups.array.length - 1;
    } else {
      group.index;
    };
    // slice@67
    var groups = this.corpo.groups.array.slice(startGid, endGid + 1);
    // get_game@8357
    // alloc_array@333
    // <none>@334
    while (groups.length > 0) {
      if (groups.length <= 0) {
        var g = null;
      }
      g = groups.array[0];
      0++;
      // getName@11612
      // push@64
    }
    // closure capture
    <construct0>().0 = p;
    // closure capture
    <construct0>().1 = group;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@21173
    if ((value: other, _: Int) -> {
      if (reg1 == value.1.index) {
        return;
      }
      // closure : <none>@21174
      // changeUserGroup@6863
      value.2.corpo.changeUserGroup(value.0, reg1, (ok: other, _: Bool) -> {
        // rebuild@21139
        ok.2.rebuild();
      });
    } == null) {
    } else {
      // closure : <none>@21175
    }
    // chooseValue@13692
    chooseValue(reg2.get_game().ui, "CorpoChangeMemberGroup", <none>(alloc_array([missing expr], 0)), (value: other, _: Int) -> {
      if (reg1 == value.1.index) {
        return;
      }
      // closure : <none>@21174
      // changeUserGroup@6863
      value.2.corpo.changeUserGroup(value.0, reg1, (ok: other, _: Bool) -> {
        // rebuild@21139
        ok.2.rebuild();
      });
    }.<none>, null);
  }

  function leaveCorpo() {
    // closure : <none>@21176
    // leave@6865
    this.corpo.leave(this.<none>);
  }

  function openSetup() {
    // getWindow@8358
    if (this.getWindow(null) != null) {
      if (this.getWindow(null) != null) {
        if (this.getWindow(null).parent != null) {
          this.getWindow(null).parent.visible(this.getWindow(null));
        }
      }
    }
  }
}

class ui.win.menu.CorpoTransfer extends ui.Window {
  var corpo: st.Corpo;
  var transferGive: Bool;
  var transferAssets: Bool;
  var members: hl.types.ArrayObj;
  var assets: hl.types.ArrayObj;
  var creditsTransfer: ui.comp.Number;
  var asset: ui.comp.Select;
  var sendTarget: ui.comp.Select;
  var okButton: ui.comp.Button;
  static var ref: domkit.CompCorpoTransfer;

  static function __constructor__(c: ui.win.menu.CorpoTransfer, assets: st.Corpo, _: other) {
    assets = if (assets == null) {
      false;
    } else {
      assets;
    };
    this.transferGive = true;
    this.corpo = c;
    this.transferAssets = assets;
    // __constructor__@10257
    __constructor__(this);
  }

  function initAssets(_: st.Corpo) {
    // alloc_array@333
    // <none>@334
    this.assets = <none>(alloc_array([missing expr], 0));
    if (corpo.ownedShips == null) {
    }
    while (corpo.ownedShips.array.length > 0) {
      reg10++;
      if (corpo.ownedShips.array.length <= 0) {
        var s = null;
      }
      s = corpo.ownedShips.array.array[0];
      // getName@10768
      // push@64
    }
    if (corpo.ownedBases == null) {
    }
    while (corpo.ownedBases.array.length > 0) {
      reg10++;
      if (corpo.ownedBases.array.length <= 0) {
        var b = null;
      }
      b = corpo.ownedBases.array.array[0];
      // getName@17154
      // push@64
    }
  }

  function init() {
    // init@10236
    this.init();
    if (this.transferGive) {
      // get_game@8357
    }
    // initAssets@21166
    this.initAssets(this.corpo);
    if (this.transferAssets) {
    }
    // get_game@8357
    // hasRight@6717
    var canSend = hasRight(this.corpo, this.get_game().me, "CorpoCanTransferCredits", null, null);
    var sendTip = if (canSend) {
      null;
    } else {
      if (this.transferAssets) {
        $Texts.corpo_send_assets_required_rights;
      } else {
        $Texts.corpo_send_required_rights;
      };
    };
    if (this.corpo.members == null) {
    }
    this.members = this.corpo.members.array;
    this.creditsTransfer = null;
    this.asset = null;
    this.sendTarget = null;
    this.okButton = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("corpo-transfer", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("corpo-transfer", null);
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
    if (this.transferAssets) {
    }
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "tabs"});
    // alloc_array@333
    if (this.transferAssets) {
    }
    alloc_array([missing expr], 1)[0] = "CorpoTransferGive";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // set_selected@10289
    // closure : <none>@21418
    tmp.obj.onClick = this.<none>;
    // alloc_array@333
    if (this.transferAssets) {
    }
    alloc_array([missing expr], 1)[0] = "CorpoTransferSend";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // set_selected@10289
    // initStyle@3802
    tmp.initStyle("enable", canSend);
    // set_tipText@8648
    // closure : <none>@21419
    tmp.obj.onClick = this.<none>;
    if (!this.transferAssets) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "l amount"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("number", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "creditsTransfer"});
      this.creditsTransfer = tmp.obj;
      if (this.transferGive) {
      }
      // alloc_array@333
      if ("CorpoCredits" == null) {
      } else {
        // getCache@17608
      }
      alloc_array([missing expr], 1)[0] = getCache("CorpoCredits");
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("item-icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    }
    if (this.transferAssets) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "l assets"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      new dynobj@10325()["class"] = "asset";
      new dynobj@10325()["id"] = "asset";
      // createNew@3842
      tmp = createNew("select", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
      this.asset = tmp.obj;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "p"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // set_text@8414
      while (this.assets.length > 0) {
        if (this.assets.length <= 0) {
          var a = null;
        }
        a = this.assets.array[0];
        0++;
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "p"});
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = a.icon;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("icon", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
        // set_text@8414
      }
    }
    if (!this.transferGive) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "l target"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      new dynobj@10325()["class"] = "sendTarget";
      new dynobj@10325()["id"] = "sendTarget";
      // createNew@3842
      tmp = createNew("select", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
      this.sendTarget = tmp.obj;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "p"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // set_text@8414
      while (this.members.length > 0) {
        if (this.members.length <= 0) {
          var m = null;
        }
        m = this.members.array[0];
        0++;
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "p"});
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = m.player;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("player-tag", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      }
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "actions"});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Ok";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "okButton"});
    this.okButton = tmp.obj;
    // closure : confirmTransfer@21169
    tmp.obj.confirmTextFun = this.confirmTransfer;
    // closure : doTransfer@21168
    tmp.obj.onClick = this.doTransfer;
    // set_enableModal@10234
    // set_enableClose@10232
    // addClass@3794
    this.dom.addClass("select-window");
    if (this.sendTarget != null) {
      // set_index@18921
    }
    if (this.creditsTransfer != null) {
      if (this.transferGive) {
        // get_game@8357
      }
      // set_maxValue@19670
    }
  }

  function doTransfer() {
    var target = if (this.transferGive) {
      // get_game@8357
      this.get_game().me;
    } else {
      if (this.members.length <= this.sendTarget.index - 1) {
      }
      if (this.members.array[this.sendTarget.index - 1] != null) {
        this.members.array[this.sendTarget.index - 1].player;
      } else {
        null;
      };
    };
    if (target == null) {
      return;
    }
    if (this.transferAssets) {
      var asset = if (this.assets.length <= this.asset.index - 1) {
        null;
      } else {
        this.assets.array[this.asset.index - 1];
      };
      if (asset == null) {
        return;
      }
      if (this.transferGive) {
        target = null;
      }
      // get_game@8357
      // checkTransferAsset@6760
      var err = this.corpo.checkTransferAsset(asset.obj, this.get_game().me, target);
      if (err != null) {
        // get_game@8357
        // notifyError@6920
        this.get_game().me.notifyError(err);
        return;
      }
      // set_enable@8663
      // closure : <none>@21420
      // rpcTransferAsset@6872
      this.corpo.rpcTransferAsset(asset.obj, target, this.<none>);
    } else {
      if (this.transferGive) {
      }
      // closure : <none>@21421
      // transferCredits@6871
      this.corpo.transferCredits(this.creditsTransfer.value * -1, target, this.<none>);
    }
  }

  function confirmTransfer(): <none> {
    var target = null;
    if (!this.transferGive) {
      if (this.members.length <= this.sendTarget.index - 1) {
      }
      if (this.members.array[this.sendTarget.index - 1] != null) {
      }
      target = null;
      if (target == null) {
        return null;
      }
    }
    if (this.transferAssets) {
      var asset = if (this.assets.length <= this.asset.index - 1) {
        null;
      } else {
        this.assets.array[this.asset.index - 1];
      };
      if (asset == null) {
        return null;
      }
      if (this.transferGive) {
        return $Texts.corpo_transfer_confirm_give_asset({name: asset.name});
      }
      // getName@6895
      return $Texts.corpo_transfer_confirm_asset({name: asset.name, user: target.getName()});
    }
    var v = this.creditsTransfer.value;
    if (this.transferGive) {
      return $Texts.corpo_transfer_confirm_give({amount: v});
    }
    // getName@6895
    return $Texts.corpo_transfer_confirm({amount: v, user: target.getName()});
  }
}

class ui.win.menu.CorpoSetup extends ui.win.menu.MenuWindow {
  var corpo: st.Corpo;
  var currentGroup: Int;
  var rights: hl.types.ArrayObj;
  var groupSelect: ui.comp.Select;
  var groupName: h2d.TextInput;
  var checkRights: hl.types.ArrayObj;
  var descEditBtn: ui.comp.Button;
  var descValidateBtn: ui.comp.Button;
  var descText: ui.comp.FmtText;
  var descInput: h2d.TextInput;
  static var ref: domkit.CompCorpoSetup;

  static function __constructor__(c: ui.win.menu.CorpoSetup, _: st.Corpo) {
    this.corpo = c;
    // getName@6712
    this.forcedTitle = this.corpo.getName();
    // alloc_array@333
    // <none>@334
    while ($Data.attribute.all.length > 0) {
      reg14++;
      if ($Data.attribute.all.length <= 0) {
        var a = null;
      }
      a = $Data.attribute.all.array[0];
      // isRightAvailable@6757
      if (this.corpo.isRightAvailable(a.id)) {
        // push@64
      }
    }
    this.rights = <none>(alloc_array([missing expr], 0));
    // __constructor__@15824
    __constructor__(this);
    // set_enableModal@10234
    // set_enableClose@10232
  }

  function getBaseWindow(): hl.Class {
    return ui.win.menu.$CorpoInfo;
  }

  function openRename() {
    // closure : <none>@21383
    new ui.win.menu.CorpoCreate@13381(this.corpo).onClose = this.<none>;
  }

  function init() {
    // init@15827
    this.init();
    var group = if (this.corpo.groups.array.length <= this.currentGroup) {
      null;
    } else {
      this.corpo.groups.array.array[this.currentGroup];
    };
    if (group == null) {
      this.currentGroup = 0;
      if (this.corpo.groups.array.length <= 0) {
      }
      group = this.corpo.groups.array.array[0];
    }
    this.groupSelect = null;
    this.groupName = null;
    // alloc_array@333
    // <none>@334
    this.checkRights = <none>(alloc_array([missing expr], 0));
    this.descEditBtn = null;
    this.descValidateBtn = null;
    this.descText = null;
    this.descInput = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("corpo-setup", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("corpo-setup", null);
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = this.corpo;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("corpo-tabs", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "page-content"});
    // getAttribute@6720
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "groups"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("select", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "groupSelect"});
    this.groupSelect = tmp.obj;
    // closure : <none>@21384
    tmp.obj.onChange = this.<none>;
    if (this.corpo.groups == null) {
    }
    while (this.corpo.groups.array.length > 0) {
      reg7++;
      if (this.corpo.groups.array.length <= 0) {
        var g = null;
      }
      g = this.corpo.groups.array.array[0];
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "g"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // getName@11612
      // set_text@8414
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gbiglist"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "name"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ginput"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("input", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "groupName"});
    this.groupName = tmp.obj;
    if (group.name != null) {
    } else {
      // getName@11612
    }
    // set_text@12331
    while (this.rights.length > 0) {
      if (this.rights.length <= 0) {
        var r = null;
      }
      r = this.rights.array[0];
      0++;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("element", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "right"});
      // set_tipText@8648
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // set_text@8414
      // alloc_array@333
      alloc_array([missing expr], 2)[0] = null;
      // hasRight@11613
      alloc_array([missing expr], 2)[1] = group.hasRight(r.id);
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("checkbox", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "checkRights"});
      // push@64
      if (group.index > 0) {
        var __attrib = true;
      }
      __attrib = false;
      // initStyle@3802
      tmp.initStyle("enable", __attrib);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gactions"});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "CorpoModifyGroup";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // closure : modifyGroup@21181
    tmp.obj.onClick = this.modifyGroup;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "CorpoPromoteGroup";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // closure capture
    <construct0>().0 = true;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@21385
    tmp.obj.onClick = (_: other) -> {
      // promoteGroup@21183
      reg0.1.promoteGroup(reg0.0);
    };
    __attrib = if (group.index > 1) {
      true;
    } else {
      false;
    };
    // set_visible@18257
    set_visible(tmp.obj, __attrib);
    // initStyle@3802
    tmp.initStyle("visible", __attrib);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "CorpoDemoteGroup";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // closure capture
    <construct0>().0 = false;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@21386
    tmp.obj.onClick = (_: other) -> {
      // promoteGroup@21183
      reg0.1.promoteGroup(reg0.0);
    };
    if (group.index > 0) {
    }
    __attrib = if (this.corpo.groups.array.length - 1 > group.index) {
      true;
    } else {
      false;
    };
    // set_visible@18257
    set_visible(tmp.obj, __attrib);
    // initStyle@3802
    tmp.initStyle("visible", __attrib);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Delete";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // closure : deleteGroup@21182
    tmp.obj.onClick = this.deleteGroup;
    __attrib = if (group.index > 0) {
      true;
    } else {
      false;
    };
    // set_visible@18257
    set_visible(tmp.obj, __attrib);
    // initStyle@3802
    tmp.initStyle("visible", __attrib);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Add";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // closure : createGroup@21184
    tmp.obj.onClick = this.createGroup;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "public-desc"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "desc-actions"});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Edit";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "desc-edit-btn"});
    this.descEditBtn = tmp.obj;
    // closure capture
    <construct0>().0 = true;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@21387
    tmp.obj.onClick = (_: other) -> {
      // editDesc@21185
      reg0.1.editDesc(reg0.0);
    };
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Validate";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "desc-validate-btn"});
    this.descValidateBtn = tmp.obj;
    // closure capture
    <construct0>().0 = false;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@21388
    tmp.obj.onClick = (_: other) -> {
      // editDesc@21185
      reg0.1.editDesc(reg0.0);
    };
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gscroll desc"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "desc-text"});
    this.descText = tmp.obj;
    if (this.corpo.publicDescription != null) {
    }
    // htmlEscape@16268
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("input", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "desc-input"});
    this.descInput = tmp.obj;
    if (this.groupSelect != null) {
      // set_index@18921
    }
    if (this.descInput != null) {
      this.descInput.multiline = true;
    }
    if (this.descInput != null) {
      // set_visible@3102
    }
    if (this.descValidateBtn != null) {
      // set_visible@3102
    }
  }

  function selectGroup() {
    this.currentGroup = this.groupSelect.index;
    // rebuild@10243
    this.rebuild();
  }

  function modifyGroup() {
    var name = this.groupName.text;
    var group = if (this.corpo.groups.array.length <= this.currentGroup) {
      null;
    } else {
      this.corpo.groups.array.array[this.currentGroup];
    };
    var currentName = if (group.name != null) {
      group.name;
    } else {
      // getName@11612
      group.getName();
    };
    if (name == currentName) {
      name = null;
    }
    // alloc_array@333
    // <none>@334
    var rights = <none>(alloc_array([missing expr], 0));
    while (this.checkRights.length > 0) {
      if (this.checkRights.length <= 0) {
        var r = null;
      }
      r = this.checkRights.array[0];
      var i = 0;
      i++;
      if (r.checked) {
        if (this.rights.length <= i) {
        }
        // push@64
      }
    }
    // closure : <none>@21389
    // editGroup@6870
    this.corpo.editGroup(this.currentGroup, {name: name, rights: rights}, this.<none>);
  }

  function deleteGroup() {
    // closure : <none>@21390
    // deleteGroup@6867
    this.corpo.deleteGroup(this.currentGroup, this.<none>);
  }

  function promoteGroup(_: Bool) {
    // closure capture
    <construct0>().0 = up;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@21391
    // promoteGroup@6869
    this.corpo.promoteGroup(this.currentGroup, up, (ok: other, _: Bool) -> {
      if (reg1) {
        if (ok.0) {
          ok.1.currentGroup--;
          ok.1.currentGroup = ok.1.currentGroup;
        } else {
          ok.1.currentGroup++;
          ok.1.currentGroup = ok.1.currentGroup;
        }
      }
      // rebuild@10243
      ok.1.rebuild();
    });
  }

  function createGroup() {
    // get_game@8357
    // closure : <none>@21392
    new dynobj@10325()["maxLen"] = $Const.CorpoNameLength.max;
    // ask@13691
    ask(this.get_game().ui, "CorpoCreateGroup", this.<none>, null, null, new dynobj@10325());
  }

  function editDesc(_: Bool) {
    if (edit) {
      // set_visible@3102
      // set_visible@3102
      // set_visible@3102
      // set_visible@3102
      if (this.corpo.publicDescription != null) {
      }
      // set_text@12331
      if (this.descInput.text.length > 0) {
        this.descInput.selectionRange = {length: this.descInput.text.length, start: 0};
      }
      // focus@12341
      this.descInput.focus();
    } else {
      // closure : <none>@21394
      // editPublicDescription@6859
      this.corpo.editPublicDescription(this.descInput.text, this.<none>);
    }
  }
}

class ui.win.menu.CorpoPermits extends ui.win.menu.Permits {
  var corpo: st.Corpo;
  var licenses: Bool;
  static var ref: domkit.CompCorpoPermits;

  static function __constructor__(corpo: ui.win.menu.CorpoPermits, licenses: st.Corpo, _: Bool) {
    this.licenses = licenses;
    this.corpo = corpo;
    // getName@6712
    this.forcedTitle = corpo.getName();
    // __constructor__@16555
    __constructor__(this);
  }

  function init() {
    // init@21224
    this.init();
    var moneyId = if (this.licenses) {
      "LicensePoints";
    } else {
      "CorpoCredits";
    };
    var count = if (this.licenses) {
      this.corpo.licensePoints;
    } else {
      this.corpo.__credits / 100 + this.corpo.__credits % 100 / 100;
    };
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("corpo-permits", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("corpo-permits", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "corpo-money"});
    // alloc_array@333
    if (moneyId == null) {
    } else {
      // getCache@17608
    }
    alloc_array([missing expr], 2)[0] = getCache(moneyId);
    alloc_array([missing expr], 2)[1] = count;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), null);
    // removeChildren@8328
    this.tabsFlow.removeChildren();
  }

  function isCorpoPermits(): Bool {
    return true;
  }

  function getBaseWindow(): hl.Class {
    return ui.win.menu.$CorpoInfo;
  }

  function hasPermit(_: <none>): Bool {
    // hasLicense@6767
    return this.corpo.hasLicense(k);
  }

  function getUnlockButton(_: <none>): other {
    if (!this.licenses) {
      // hasPermit@21338
      if (this.hasPermit(k)) {
        var isReq = false;
        if (this.corpo.unlocked == null) {
        }
        while (this.corpo.unlocked.array.length > 0) {
          reg9++;
          if (this.corpo.unlocked.array.length <= 0) {
            var p = 0;
          }
          p = this.corpo.unlocked.array.bytes[0 << 3];
          // get@1917
          while (get(p).requires.length > 0) {
            reg10++;
            if (get(p).requires.length <= 0) {
              var req = null;
            }
            req = get(p).requires.array[0];
            if (req.permit == k) {
              return null;
            }
          }
        }
      }
    }
    if (this.licenses) {
    } else {
      // hasPermit@21338
      if (this.hasPermit(k)) {
      }
    }
    // get@532
    return $Data.icon.byId.get("CorpoPermitBuy");
  }

  function getUnlockCost(_: <none>): Int {
    // getUnlockCost@21263
    if (!this.licenses) {
      // hasPermit@21338
    }
    if (!this.hasPermit(k)) {
    }
    return this.getUnlockCost(k) * -$Const.CorpoPermitRefundFactor;
  }

  function getUpkeep(_: <none>): Int {
    if (this.licenses) {
      return 0;
    }
    // get@532
    // getUpkeepCost@6747
    return this.corpo.getUpkeepCost($Data.permit.byId.get(k));
  }

  function buildKnownTabs() {
    // alloc_bytes@14396
    if (this.licenses) {
    }
    alloc_bytes(4)[0 << 2] = 6;
    0++;
    // allocI32@53
    this.knownTabs = allocI32(alloc_bytes(4), 1);
  }

  function checkRequirements(checkCost: other, _: other): hl.types.ArrayObj {
    checkCost = if (checkCost == null) {
      false;
    } else {
      checkCost;
    };
    // get_game@8357
    // checkLicenseRequirement@6768
    var error = this.corpo.checkLicenseRequirement(this.get_game().me, p);
    var errors = if (error == null) {
      // alloc_array@333
      // <none>@334
      <none>(alloc_array([missing expr], 0));
    } else {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = error;
      // <none>@334
      <none>(alloc_array([missing expr], 1));
    };
    if (checkCost) {
      if (p.group == 6) {
        // hasLicense@6767
        if (!this.corpo.hasLicense(p.id)) {
        }
      }
      if (false) {
        // push@64
      }
      if (p.group == 5) {
        if (p.cost > this.corpo.licensePoints) {
          // push@64
        }
      }
    }
    return errors;
  }

  function tryUnlock(_: <none>) {
    // closure : <none>@21349
    // unlockLicense@6873
    this.corpo.unlockLicense(k, this.<none>);
  }
}

class ui.win.menu.CorpoTabs extends ui.comp.Element {
  var corpo: st.Corpo;
  static var ref: domkit.CompCorpoTabs;

  static function __constructor__(corpo: ui.win.menu.CorpoTabs, parent: st.Corpo, _: h2d.Object) {
    // __constructor__@8666
    __constructor__(this, parent);
    this.corpo = corpo;
    // getWindow@8358
    var win = this.getWindow(null);
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("corpo-tabs", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("corpo-tabs", null);
    }
    // alloc_array@333
    if (corpo == null) {
    }
    alloc_array([missing expr], 1)[0] = "CorpoPageMain";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // isOfType@387
    // set_selected@10289
    // open@21346
    tmp.obj.onClick = this.open(ui.win.menu.$CorpoInfo, null);
    if (corpo != null) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "CorpoPageLicenses";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // isOfType@387
      if (isOfType(win, ui.win.menu.$CorpoPermits)) {
      }
      if (win.licenses) {
      }
      // set_selected@10289
      // open@21346
      tmp.obj.onClick = this.open(ui.win.menu.$CorpoPermits, true);
    }
    if (corpo != null) {
      // getAttribute@6720
    }
    if (null != null) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "CorpoPagePermits";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // isOfType@387
      if (isOfType(win, ui.win.menu.$CorpoPermits)) {
      }
      if (!win.licenses) {
      }
      // set_selected@10289
      // open@21346
      tmp.obj.onClick = this.open(ui.win.menu.$CorpoPermits, false);
    }
    if (corpo != null) {
      // get_game@8357
      // isOwner@6726
    }
    if (null) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "CorpoPageSetup";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // isOfType@387
      // set_selected@10289
      // open@21346
      tmp.obj.onClick = this.open(ui.win.menu.$CorpoSetup, null);
    }
    if (!$Main.CNX.takeover()) {
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "CorpoPageRankings";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      // isOfType@387
      // set_selected@10289
      // open@21346
      tmp.obj.onClick = this.open(ui.win.menu.$CorpoRankings, null);
    }
  }

  function open(flag: hl.Class, _: other): Function {
    // closure capture
    <construct0>().0 = cl;
    // closure capture
    <construct0>().1 = flag;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@21411
    return (_: other) -> {
      // getWindow@8358
      if (reg0.2.getWindow(null) != null) {
        if (reg0.2.getWindow(null).parent != null) {
          reg0.2.getWindow(null).parent.visible(reg0.2.getWindow(null));
        }
      }
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = reg0.2.corpo;
      // <none>@334
      // alloc@626
      var args = alloc(<none>(alloc_array([missing expr], 1)), true);
      if (reg0.1 != null) {
        // push@559
      }
      // createInstance@16368
    };
  }
}

class ui.win.menu.CorpoRankings extends ui.win.menu.MenuWindow {
  var corpo: st.Corpo;
  var rank: st.CorpoRanking;
  var page: Int;
  static var ref: domkit.CompCorpoRankings;

  static function __constructor__(corpo: ui.win.menu.CorpoRankings, _: st.Corpo) {
    if (corpo == null) {
      // get_game@8357
      corpo = this.get_game().me.nameRef.corpo;
    }
    this.corpo = corpo;
    if (corpo != null) {
      // getRanking@6770
    }
    if (null != null) {
    } else {
      if ($Game._inst.state.quadrant.rankings.array.length <= 0) {
      }
    }
    this.rank = $Game._inst.state.quadrant.rankings.array.array[0];
    if (corpo != null) {
      // getName@6712
    }
    if (null != null) {
    }
    this.forcedTitle = $Texts.corpo_create_title;
    // __constructor__@15824
    __constructor__(this);
  }

  function getBaseWindow(): hl.Class {
    return ui.win.menu.$CorpoInfo;
  }

  function init() {
    // init@15827
    this.init();
    var K = $Const.RankingResultPerPage;
    this.rank.__host = null;
    // cleanup@21357
    this.rank.cleanup();
    this.rank.__host = this.rank.__host;
    // slice@67
    var ranked = this.rank.ranks.array.slice(this.page * K, K);
    while (K > ranked.length) {
      // push@64
    }
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("corpo-rankings", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("corpo-rankings", null);
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = this.corpo;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("corpo-tabs", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ggroup desc"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gtable rank"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ghead"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "rank"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "reput"});
    // alloc_array@333
    if ("CorpoReputation" == null) {
    } else {
      // getCache@17608
    }
    alloc_array([missing expr], 1)[0] = getCache("CorpoReputation");
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("item-view", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "name"});
    while (ranked.length > 0) {
      if (ranked.length <= 0) {
        var c = null;
      }
      c = ranked.array[0];
      var i = 0;
      i++;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      if (c == null) {
      }
      // appendClasses@3805
      tmp.appendClasses(null, {empty: false, gtd: true});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "rank"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // itos@24
      // __alloc__@16
      // __add__@21
      // set_text@8414
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "reput"});
      if (c != null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
        // itos@24
        // __alloc__@16
        // __add__@21
        // set_text@8414
      }
      if (c != null) {
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = c;
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("corpo-tag", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), null);
      }
      if (c == null) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "name"});
        // set_text@8414
      }
    }
  }
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.CorpoAssets {
  return new ui.win.menu.CorpoAssets@13081(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: ui.win.menu.CorpoCreate): <none> {
  // htmlEscape@16268
  return $Texts.corpo_name_confirm({name: htmlEscape(reg0.corpoName.text, null)});
}

static function <none>(_: Function, _: ui.Window): Bool {
  return reg0(reg1);
}

static function <none>(b: ui.win.menu.CorpoCreate, _: Bool) {
  if (reg1) {
    if (b != null) {
      if (b.parent != null) {
        b.parent.visible(b);
      }
    }
    // get_game@8357
    if (null == null) {
    } else {
      // closure : <none>@21085
    }
    // getWindow@13701
    if (b.get_game().ui.getWindow(ui.win.menu.$CorpoInfo, null.<none>) != null) {
      if (b.get_game().ui.getWindow(ui.win.menu.$CorpoInfo, null.<none>) != null) {
        if (b.get_game().ui.getWindow(ui.win.menu.$CorpoInfo, null.<none>).parent != null) {
          b.get_game().ui.getWindow(ui.win.menu.$CorpoInfo, null.<none>).parent.visible(b.get_game().ui.getWindow(ui.win.menu.$CorpoInfo, null.<none>));
        }
      }
    }
    // get_game@8357
    // openMenu@13728
    return;
  }
  // addClass@3794
  b.dom.addClass("duplicate");
}

static function <none>(il: ui.win.menu.CorpoInfo, _: hl.types.ArrayObj) {
  il.invites = reg1;
  if (il.invites.length > 0) {
    // rebuild@10243
    il.rebuild();
  }
}

static function <none>(_: other) {
  // acceptInvite@21056
  reg0.0.acceptInvite(true, reg0.1.corpo);
}

static function <none>(_: other) {
  // acceptInvite@21056
  reg0.0.acceptInvite(false, reg0.1.corpo);
}

static function <none>(ok: other, _: Bool) {
  // reset@21053
  ok.2.reset();
  if (reg1) {
    if (ok.0) {
      // getName@6712
      // message@13689
    }
  }
}

static function <none>(_: ui.win.menu.CorpoLog): other {
  if (reg0.corpo.activityLog.length <= 0) {
  }
  return reg0.corpo.activityLog.array[0];
}

static function <none>(_: other) {
  // scrollToBottom@21125
  reg0.0.scrollToBottom();
  reg0.1();
  reg0.0.content.onAfterReflow = reg0.1;
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.CorpoLog {
  return new ui.win.menu.CorpoLog@13436(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(c: ui.win.menu.CorpoPage, _: st.CorpoContractStatus): Bool {
  // get_isTutorial@20712
  if (reg1.contract.get_isTutorial()) {
    // get_game@8357
  }
  if (reg1.acceptedBy != c.get_game().me) {
  }
  return true;
}

static function <none>(_: Function, _: Dynamic): Bool {
  return reg0(reg1);
}

static function <none>(_: other) {
  // openTransfer@21146
  reg0.1.openTransfer(reg0.0);
}

static function <none>(_: other) {
  // openTransfer@21146
  reg0.1.openTransfer(reg0.0);
}

static function <none>(_: other) {
  // editInfos@21147
  reg0.1.editInfos(reg0.0);
}

static function <none>(_: other) {
  // editInfos@21147
  reg0.1.editInfos(reg0.0);
}

static function <none>(_: other) {
  // removeUser@21145
  reg0.1.removeUser(reg0.0);
}

static function <none>(_: other) {
  // promoteUser@21148
  reg0.1.promoteUser(reg0.0);
}

static function <none>(_: other) {
  // cancelInvite@21144
  reg0.1.cancelInvite(reg0.0);
}

static function <none>(ok: ui.win.menu.CorpoPage, _: Bool) {
  if (reg1) {
    // get_game@8357
    // message@13689
  }
  // rebuild@21139
  ok.rebuild();
}

static function <none>(name: ui.win.menu.CorpoPage, _: <none>) {
  // closure : <none>@21163
  // addInvite@6860
  name.corpo.addInvite(reg1, name.<none>);
}

static function <none>(_: ui.win.menu.CorpoPage, _: Bool) {
  // rebuild@21139
  _.rebuild();
}

static function <none>(_: ui.win.menu.CorpoPage, _: Bool) {
  // rebuild@21139
  _.rebuild();
}

static function <none>(_: ui.win.menu.CorpoPage, _: Bool) {
  // rebuild@21139
  _.rebuild();
}

static function <none>(ok: other, _: Bool) {
  // rebuild@21139
  ok.2.rebuild();
}

static function <none>(value: other, _: Int) {
  if (reg1 == value.1.index) {
    return;
  }
  // closure : <none>@21174
  // changeUserGroup@6863
  value.2.corpo.changeUserGroup(value.0, reg1, (ok: other, _: Bool) -> {
    // rebuild@21139
    ok.2.rebuild();
  });
}

static function <none>(_: Function, _: Dynamic) {
  reg0(reg1);
}

static function <none>(_: ui.win.menu.CorpoPage, _: Bool) {
  // getWindow@8358
  // reset@21053
  _.getWindow(null).reset();
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.CorpoPage {
  return new ui.win.menu.CorpoPage@13451(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(ok: ui.win.menu.CorpoPermits, _: Bool) {
  // rebuild@21225
  ok.rebuild();
}

static function <none>(_: ui.win.menu.CorpoSetup) {
  if (reg0 != null) {
    if (reg0.parent != null) {
      reg0.parent.visible(reg0);
    }
  }
}

static function <none>(_: ui.win.menu.CorpoSetup, _: Int) {
  // selectGroup@21180
  _.selectGroup();
}

static function <none>(_: other) {
  // promoteGroup@21183
  reg0.1.promoteGroup(reg0.0);
}

static function <none>(_: other) {
  // promoteGroup@21183
  reg0.1.promoteGroup(reg0.0);
}

static function <none>(_: other) {
  // editDesc@21185
  reg0.1.editDesc(reg0.0);
}

static function <none>(_: other) {
  // editDesc@21185
  reg0.1.editDesc(reg0.0);
}

static function <none>(_: ui.win.menu.CorpoSetup, _: Bool) {
  // rebuild@10243
  _.rebuild();
}

static function <none>(_: ui.win.menu.CorpoSetup, _: Bool) {
  // rebuild@10243
  _.rebuild();
}

static function <none>(ok: other, _: Bool) {
  if (reg1) {
    if (ok.0) {
      ok.1.currentGroup--;
      ok.1.currentGroup = ok.1.currentGroup;
    } else {
      ok.1.currentGroup++;
      ok.1.currentGroup = ok.1.currentGroup;
    }
  }
  // rebuild@10243
  ok.1.rebuild();
}

static function <none>(ok: ui.win.menu.CorpoSetup, _: Bool) {
  if (reg1) {
    ok.currentGroup = ok.corpo.groups.array.length - 1;
  }
  // rebuild@10243
  ok.rebuild();
}

static function <none>(name: ui.win.menu.CorpoSetup, _: <none>) {
  // closure : <none>@21393
  // createGroup@6868
  name.corpo.createGroup(reg1, name.<none>);
}

static function <none>(_: ui.win.menu.CorpoSetup, _: Bool) {
  // rebuild@10243
  _.rebuild();
}

static function <none>(_: other) {
  // getWindow@8358
  if (reg0.2.getWindow(null) != null) {
    if (reg0.2.getWindow(null).parent != null) {
      reg0.2.getWindow(null).parent.visible(reg0.2.getWindow(null));
    }
  }
  // alloc_array@333
  alloc_array([missing expr], 1)[0] = reg0.2.corpo;
  // <none>@334
  // alloc@626
  var args = alloc(<none>(alloc_array([missing expr], 1)), true);
  if (reg0.1 != null) {
    // push@559
  }
  // createInstance@16368
}

static function <none>(args: hl.types.ArrayDyn, parent: h2d.Object): ui.win.menu.CorpoTabs {
  return new ui.win.menu.CorpoTabs@13561(args.array(0), parent);
}

static function <none>(_: Function, _: hl.types.ArrayDyn, _: Dynamic): Dynamic {
  return reg0(reg1, reg2);
}

static function <none>(_: ui.win.menu.CorpoTransfer) {
  reg0.transferGive = true;
  // rebuild@10243
  reg0.rebuild();
}

static function <none>(_: ui.win.menu.CorpoTransfer) {
  reg0.transferGive = false;
  // rebuild@10243
  reg0.rebuild();
}

static function <none>(ok: ui.win.menu.CorpoTransfer, _: Bool) {
  if (!reg1) {
    // get_game@8357
    // notifyError@6920
    ok.get_game().me.notifyError(InvalidAction("GenericMessage", "OperationFailed", null));
  }
  if (ok != null) {
    if (ok.parent != null) {
      ok.parent.visible(ok);
    }
  }
  // get_game@8357
  if (null == null) {
  } else {
    // closure : <none>@21085
  }
  // getWindow@13701
  if (ok.get_game().ui.getWindow(ui.win.menu.$CorpoInfo, null.<none>) != null) {
    // rebuild@10243
    ok.get_game().ui.getWindow(ui.win.menu.$CorpoInfo, null.<none>).rebuild();
  }
}

static function <none>(ok: ui.win.menu.CorpoTransfer, _: Bool) {
  if (ok != null) {
    if (ok.parent != null) {
      ok.parent.visible(ok);
    }
  }
  // get_game@8357
  if (null == null) {
  } else {
    // closure : <none>@21085
  }
  // getWindow@13701
  if (ok.get_game().ui.getWindow(ui.win.menu.$CorpoInfo, null.<none>) != null) {
    // rebuild@10243
    ok.get_game().ui.getWindow(ui.win.menu.$CorpoInfo, null.<none>).rebuild();
  }
}

