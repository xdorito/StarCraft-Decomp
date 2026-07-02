// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.b.$TechnologyXp extends hl.Class {
  var ref: domkit.CompTechnologyXp;

  dynamic function __constructor__(_: ent.SpaceBase) {
    this.spaceBase = sb;
    // __constructor__@10257
    __constructor__(this);
    // set_enableClose@10232
    // set_enableModal@10234
  }
}

class ui.win.b.TechnologyXp extends ui.Window {
  var spaceBase: ent.SpaceBase;
  var progressTechXP: ui.comp.ProgressBar;
  var claimTxt: ui.comp.FmtText;
  var claimGroup: h2d.Flow;
  var claimButton: ui.comp.Button;
  var fullGroup: h2d.Flow;
  static var ref: domkit.CompTechnologyXp;

  static function __constructor__(sb: ui.win.b.TechnologyXp, _: ent.SpaceBase) {
    this.spaceBase = sb;
    // __constructor__@10257
    __constructor__(this);
    // set_enableClose@10232
    // set_enableModal@10234
  }

  function init() {
    // init@10236
    this.init();
    this.progressTechXP = null;
    this.claimTxt = null;
    this.claimGroup = null;
    this.claimButton = null;
    this.fullGroup = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("technology-xp", this, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("technology-xp", null);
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
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ggroup main-group"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "desc"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("progress-bar", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "progressTechXP"});
    this.progressTechXP = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "claimTxt"});
    this.claimTxt = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "ggroup";
    new dynobj@10325()["id"] = "claimGroup";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.claimGroup = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ghash"});
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = null;
    alloc_array([missing expr], 2)[1] = $Texts.ui_techXP.claim_xp;
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "claimButton"});
    this.claimButton = tmp.obj;
    // closure : onClaim@27410
    tmp.obj.onClick = this.onClaim;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "ggroup";
    new dynobj@10325()["id"] = "fullGroup";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.fullGroup = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
    // set_text@8414
    // getAttribute@17130
    var maxXP = this.spaceBase.getAttribute("MaxTechXP");
    var totXP = if (this.spaceBase.totalTechXP > maxXP) {
      maxXP;
    } else {
      this.spaceBase.totalTechXP;
    };
    var claimXP = this.spaceBase.totalTechXP - this.spaceBase.claimedTechXP;
    // set_value@8689
    // set_preview@8690
    // itos@24
    // __alloc__@16
    // __add__@21
    // itos@24
    // __alloc__@16
    // __add__@21
    // set_fixedText@8687
    var maxReached = if (reg35 <= reg35) {
      true;
    } else {
      false;
    };
    if (maxReached) {
    }
    if (claimXP == 0) {
    }
    if (claimXP > 0) {
      // get_game@8357
      // hasAccess@17156
    }
    if (this.spaceBase.hasAccess(this.get_game().me)) {
    }
    // set_enable@8663
    // set_visible@3102
    if (claimXP > 0) {
    }
    // set_text@8414
    if (claimXP > 0) {
    }
    // toggleClass@3797
    this.dom.toggleClass("canClaim", false);
  }

  function onClaim() {
    // closure : <none>@27412
    // claimTechXp@17240
    this.spaceBase.claimTechXp(this.<none>);
  }
}

static function <none>(_: ui.win.b.TechnologyXp, _: Bool) {
  // rebuild@10243
  _.rebuild();
}

