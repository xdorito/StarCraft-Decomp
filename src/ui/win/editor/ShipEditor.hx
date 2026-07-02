// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class ui.win.editor.ShipEditor extends ui.Window {
  var editor: ui.input.editor.EditorController;
  var editionStorage: other;
  var lastClick: Float;
  var displayKind: other;
  var ships: hl.types.ArrayObj;
  var picker: ui.win.ColorPicker;
  var currDrag: other;
  var currGroup: ui.input.editor.GroupData;
  var currDecal: ui.input.editor.Decal;
  var hoveredItem: other;
  var moduleSlots: hl.types.ArrayObj;
  var selectedCategory: hl.types.ArrayObj;
  var decals: hl.types.ArrayObj;
  var allowEditParts: Bool;
  var singleSelection: ui.win.editor.SingleSelection;
  var groupSelection: ui.win.editor.GroupSelection;
  var decalSelection: ui.win.editor.DecalSelection;
  var customSelection: ui.win.editor.CustomSelection;
  var isValid: Bool;
  var flipCam: h3d.Camera;
  var currAY: Float;
  var hud: h2d.Flow;
  var btToolsMode: ui.comp.Button;
  var btAssemblyMode: ui.comp.Button;
  var btCustoMode: ui.comp.Button;
  var leftContent: h2d.Flow;
  var shipName: ui.comp.FmtText;
  var renameButton: ui.comp.Button;
  var displayButtons: h2d.Flow;
  var btInventory: ui.comp.Button;
  var btShip: ui.comp.Button;
  var btDecals: ui.comp.Button;
  var catTitle: ui.comp.FmtText;
  var filteredViewContainer: h2d.Flow;
  var filteredView: ui.win.editor.comp.EditorFilteredView;
  var decalsContent: h2d.Flow;
  var decalsList: h2d.Flow;
  var decalsLibrary: h2d.Flow;
  var btCloseDecals: ui.comp.Button;
  var packsContent: h2d.Flow;
  var rightContent: h2d.Flow;
  var btDismantle: ui.comp.Button;
  var keyHelper: h2d.Flow;
  var btKeyHelper: ui.comp.Button;
  var keyContainer: h2d.Flow;
  var missionContent: h2d.Flow;
  var shipStats: ui.win.editor.ShipStats;
  var btValidate: ui.comp.Button;
  var btReset: ui.comp.Button;
  var btExit: ui.comp.Button;
  var skillContent: ui.win.ship.ShipSkillsEditor;
  var admin: h2d.Flow;
  var tfMode: ui.comp.FmtText;
  var debugContent: h2d.Flow;
  var piecesCount: ui.comp.FmtText;
  var debugTitle: ui.comp.FmtText;
  var chkSnapping: ui.comp.Checkbox;
  var chkRecal: ui.comp.Checkbox;
  var btNewBlueprint: ui.comp.Button;
  var btLoadBlueprint: ui.comp.Button;
  var btSaveBlueprint: ui.comp.Button;
  var btExportBlueprint: ui.comp.Button;
  var flowExportFbx: h2d.Flow;
  var inputContainer: h2d.Flow;
  var inputExportFbx: h2d.TextInput;
  var btExportFbx: ui.comp.Button;
  var debugHistory: h2d.Flow;
  static var ref: domkit.CompShipEditor;

  dynamic function onRebuild() {
    // clearSelection@15313
    this.clearSelection();
    // initUI@15315
    this.initUI();
    // onModelChanged@15309
    this.onModelChanged();
  }

  static function __constructor__(editor: ui.win.editor.ShipEditor, _: ui.input.editor.EditorController) {
    if (this.onRebuild == null) {
      // closure : onRebuild@15314
      this.onRebuild = this.onRebuild;
    }
    this.isValid = true;
    // alloc_array@333
    // <none>@334
    this.decals = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.selectedCategory = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.moduleSlots = <none>(alloc_array([missing expr], 0));
    this.displayKind = [unknown enum variant];
    this.lastClick = 0;
    this.editor = editor;
    // __constructor__@10257
    __constructor__(this);
    // from@19646
    // from@19646
    // from@19646
    // from@19646
    // from@19646
    // from@19646
    this.showUI = this.showUI || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]);
    // from@19646
    this.showUI = this.showUI || from([unknown enum variant]);
  }

  static function updateSkills(model: ui.input.editor.ShipModel, skillEditor: ui.comp.SkillsEditor, context: other) {
    // getSkillsForContext@20187
    var availableSkills = getSkillsForContext(model, context);
    // getPreset@20188
    var skillPreset = getPreset(model, context);
    // removeUnavailableSkills@20189
    removeUnavailableSkills(skillPreset, availableSkills);
    // setSkillPreset@15303
    model.setSkillPreset(skillPreset, context);
    // toData@15295
    var datModel = model.toData();
    if (model == null) {
    } else {
      if (model. == null) {
      }
    }
    // setup@15387
    skillEditor.setup(availableSkills, skillPreset, new logic.UnitModules@1029(datModel, model));
  }

  function get_isProto(): Bool {
    return false;
  }

  function get_s2d(): h2d.Scene {
    return ui.$BaseUI.current.s2d;
  }

  function onModelChanged() {
    // redrawModuleSlots@15310
    this.redrawModuleSlots();
    // onModelChanged@15452
    this.shipStats.onModelChanged();
    // updateEquipmentStates@15281
    this.editor.model.updateEquipmentStates(null);
    // get_exploration@15383
    // updateSkills@15754
    updateSkills(this.editor.model, this.skillContent.get_exploration(), [unknown enum variant]);
    // get_combat@15384
    // updateSkills@15754
    updateSkills(this.editor.model, this.skillContent.get_combat(), [unknown enum variant]);
    if (this.editor.currErrors.length == 0) {
    }
    this.isValid = false;
    if (!this.isValid) {
      // set_icon@10286
    } else {
      if (this.editor.model.ship != null) {
      }
      // set_icon@10286
    }
    // hasItems@15319
    if (this.hasItems()) {
      // size@2589
    }
    if (this.editor.model.equipmentStates.size() > 0) {
    }
    // set_enable@8663
    // syncMissionSteps@15323
    this.syncMissionSteps();
  }

  function redrawModuleSlots() {
    // removeChildren@8328
    this.hud.removeChildren();
    // alloc_array@333
    // <none>@334
    this.moduleSlots = <none>(alloc_array([missing expr], 0));
    // iterator@2584
    var p = this.editor.model.pieces.iterator();
    while (p.hasNext()) {
      p = p.next();
      // canEquipModule@14999
      if (p.canEquipModule()) {
        if (p.module == null) {
          var stItem = null;
        }
        stItem = p.module;
        var e = new ui.win.editor.comp.FollowPieceElt@12647(stItem, "ModuleSlot", p, this.hud);
        if (this.editor.editMode == [unknown enum variant]) {
          if (stItem != null) {
          }
        }
        e = new ui.win.editor.comp.FollowPieceElt@12647(false);
        // closure capture
        <construct0>().0 = p;
        // closure capture
        <construct0>().1 = this;
        // closure : <none>@20190
        e.onClick = (_: other) -> {
          // set_selectedGroup@14827
          // selectPiece@14829
          reg0.1.editor.selectPiece(reg0.0, null);
        };
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = false;
        // <none>@334
        var pushed = <none>(alloc_array([missing expr], 1));
        // closure : <none>@20191
        e.onPush = pushed.<none>;
        // closure : <none>@20192
        e.onRelease = pushed.<none>;
        // closure capture
        <construct0>().0 = p;
        // closure capture
        <construct0>().1 = stItem;
        // closure capture
        <construct0>().2 = this;
        // closure capture
        <construct0>().3 = pushed;
        // closure : <none>@20193
        e.onMove = (_: other) -> {
          if (reg0.3.length <= 0) {
          }
          if (reg0.3.array[0]) {
            if (reg0.1 != null) {
              // setModuleSlot@14874
              reg0.2.editor.setModuleSlot(reg0.0, null);
              // dragItem@15361
              reg0.2.dragItem(reg0.1);
            }
          }
        };
        // push@64
      }
    }
  }

  function tryAddNewSkills(_: hl.types.ArrayObj) {
    var model = this.editor.model;
    // getPreset@20188
    // filterByContext@20194
    // initNewSkills@20195
    // setSkillPreset@15303
    model.setSkillPreset(getPreset(model, [unknown enum variant]), [unknown enum variant]);
    // getPreset@20188
    // filterByContext@20194
    // initNewSkills@20195
    // setSkillPreset@15303
    model.setSkillPreset(getPreset(model, [unknown enum variant]), [unknown enum variant]);
  }

  function select(d: ui.input.editor.GroupData, _: ui.input.editor.Decal) {
    this.currGroup = g;
    this.currDecal = d;
    // set_hoveredItem@15348
  }

  function clearSelection() {
    if (this.singleSelection != null) {
      if (this.singleSelection != null) {
        if (this.singleSelection.parent != null) {
          this.singleSelection.parent.visible(this.singleSelection);
        }
      }
    }
    this.singleSelection = null;
    if (this.groupSelection != null) {
      if (this.groupSelection != null) {
        if (this.groupSelection.parent != null) {
          this.groupSelection.parent.visible(this.groupSelection);
        }
      }
    }
    this.groupSelection = null;
    if (this.decalSelection != null) {
      if (this.decalSelection != null) {
        if (this.decalSelection.parent != null) {
          this.decalSelection.parent.visible(this.decalSelection);
        }
      }
    }
    this.decalSelection = null;
    if (this.customSelection != null) {
      if (this.customSelection != null) {
        if (this.customSelection.parent != null) {
          this.customSelection.parent.visible(this.customSelection);
        }
      }
    }
    this.customSelection = null;
  }

  function initUI() {
    if (this.editor.model == null) {
      return;
    }
    // closure : onModelChanged@15309
    this.editor.onModelChangedEvent = this.onModelChanged;
    // closure : onDecalRemoved@15335
    this.editor.onDecalRemoved = this.onDecalRemoved;
    // closure : onPieceAdded@15339
    this.editor.onPieceAdded = this.onPieceAdded;
    // closure : onPieceRemoved@15336
    this.editor.onPieceRemoved = this.onPieceRemoved;
    // closure : onBeforePieceAdded@15337
    this.editor.onBeforePieceAdded = this.onBeforePieceAdded;
    // closure : onSetModuleSlot@15340
    this.editor.onSetModuleSlot = this.onSetModuleSlot;
    // closure : findFirstAvailableItemWithKind@15338
    this.editor.findFirstAvailableItemWithKind = this.findFirstAvailableItemWithKind;
    // getName@15279
    // set_text@8414
    if (this.allowEditParts) {
      if (this.editor.model != null) {
      }
      if (null != null) {
      }
    }
    if (false) {
      this.allowEditParts = false;
      // toggleClass@3797
      this.btAssemblyMode.dom.toggleClass("error", true);
      // set_tipText@8648
    }
    // set_enable@8663
    if (this.picker != null) {
      if (this.picker != null) {
        if (this.picker.parent != null) {
          this.picker.parent.visible(this.picker);
        }
      }
      this.picker = null;
    }
    // closure : <none>@20196
    this.btKeyHelper.onOver = this.<none>;
    // closure : <none>@20197
    this.btKeyHelper.onOut = this.<none>;
    // get_combat@15384
    // closure : <none>@20198
    this.skillContent.get_combat().onModified = this.<none>;
    // get_combat@15384
    // closure : <none>@20199
    this.skillContent.get_combat().onSkillItemToggled = this.<none>;
    // get_exploration@15383
    // closure : <none>@20200
    this.skillContent.get_exploration().onModified = this.<none>;
    // get_exploration@15383
    // closure : <none>@20201
    this.skillContent.get_exploration().onSkillItemToggled = this.<none>;
    // get_game@8357
    var isLastShip = if (this.get_game().me.selfCorpo.ownedShips.array.length <= 1) {
      true;
    } else {
      false;
    };
    if (!isLastShip) {
      if (this.allowEditParts) {
      }
    }
    if (this.editor.model.ship != null) {
    }
    // set_visible@3102
    // rebuildList@15358
    this.rebuildList();
  }

  function init() {
    // init@10236
    reg1.init();
    var building = this.editor.building;
    // alloc_array@333
    // <none>@334
    this.ships = <none>(alloc_array([missing expr], 0));
    // get_game@8357
    // closure : <none>@20202
    if (building.<none> == null) {
    } else {
      // closure : <none>@20203
    }
    // getEntities@4954
    while (reg1.get_game().getEntities(ent.$Ship, building.<none>.<none>, null).length > 0) {
      if (reg1.get_game().getEntities(ent.$Ship, building.<none>.<none>, null).length <= 0) {
        var s = null;
      }
      s = reg1.get_game().getEntities(ent.$Ship, building.<none>.<none>, null).array[0];
      0++;
      // push@64
    }
    // get_game@8357
    // getAttribute@6927
    if (reg1.get_game().me.getAttribute("PlayerStructureAccess") <= 0) {
      // get_game@8357
      // isItemOfTypeKnown@11357
      if (!reg1.get_game().me.progress.isItemOfTypeKnown("ShipPart")) {
        // get_game@8357
        // hasCheat@6951
      }
    }
    if (!reg1.get_game().me.hasCheat([unknown enum variant])) {
    }
    this.allowEditParts = true;
    // get_game@8357
    // getAttribute@6927
    if (reg1.get_game().me.getAttribute("PlayerShipDecoAccess") <= 0) {
      // get_game@8357
      // hasCheat@6951
    }
    var allowCustomize = if (!reg1.get_game().me.hasCheat([unknown enum variant])) {
      false;
    } else {
      true;
    };
    var editPartsTip = if (this.allowEditParts) {
      null;
    } else {
      // get_game@8357
      // getPermitAttribute@6926
      $Texts.ship_editor_requires_structure_access({permit: reg1.get_game().me.getPermitAttribute("PlayerStructureAccess").name});
    };
    var editCustomize = if (allowCustomize) {
      null;
    } else {
      // get_game@8357
      // getPermitAttribute@6926
      $Texts.ship_editor_requires_deco_access({permit: reg1.get_game().me.getPermitAttribute("PlayerShipDecoAccess").name});
    };
    this.hud = null;
    this.btToolsMode = null;
    this.btAssemblyMode = null;
    this.btCustoMode = null;
    this.leftContent = null;
    this.shipName = null;
    this.renameButton = null;
    this.displayButtons = null;
    this.btInventory = null;
    this.btShip = null;
    this.btDecals = null;
    this.catTitle = null;
    this.filteredViewContainer = null;
    this.filteredView = null;
    this.decalsContent = null;
    this.decalsList = null;
    this.decalsLibrary = null;
    this.btCloseDecals = null;
    this.packsContent = null;
    this.rightContent = null;
    this.btDismantle = null;
    this.keyHelper = null;
    this.btKeyHelper = null;
    this.keyContainer = null;
    this.missionContent = null;
    this.shipStats = null;
    this.btValidate = null;
    this.btReset = null;
    this.btExit = null;
    this.skillContent = null;
    this.admin = null;
    this.tfMode = null;
    this.debugContent = null;
    this.piecesCount = null;
    this.debugTitle = null;
    this.chkSnapping = null;
    this.chkRecal = null;
    this.btNewBlueprint = null;
    this.btLoadBlueprint = null;
    this.btSaveBlueprint = null;
    this.btExportBlueprint = null;
    this.flowExportFbx = null;
    this.inputContainer = null;
    this.inputExportFbx = null;
    this.btExportFbx = null;
    this.debugHistory = null;
    var tmp = this.dom;
    if (tmp == null) {
      // create@3841
      tmp = create("ship-editor", reg1, null);
      this.dom = tmp;
    } else {
      // get@3835
      tmp.component = get("ship-editor", null);
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "hud"});
    this.hud = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "top-content"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gwindow mode-buttons"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ghash"});
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = null;
    alloc_array([missing expr], 2)[1] = $Texts.ship_editor_tools;
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "select-button";
    new dynobj@10325()["id"] = "bt-tools-mode";
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), new dynobj@10325());
    this.btToolsMode = tmp.obj;
    // closure capture
    <construct0>().0 = [unknown enum variant];
    // closure capture
    <construct0>().1 = reg1;
    // closure : <none>@20204
    tmp.obj.onClick = (_: other) -> {
      // setEditMode@15320
      reg0.1.setEditMode(reg0.0);
    };
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = null;
    alloc_array([missing expr], 2)[1] = $Texts.ship_editor_assembly;
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "select-button";
    new dynobj@10325()["id"] = "bt-assembly-mode";
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), new dynobj@10325());
    this.btAssemblyMode = tmp.obj;
    // closure capture
    <construct0>().0 = [unknown enum variant];
    // closure capture
    <construct0>().1 = reg1;
    // closure : <none>@20205
    tmp.obj.onClick = (_: other) -> {
      // setEditMode@15320
      reg0.1.setEditMode(reg0.0);
    };
    // set_tipText@8648
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = null;
    alloc_array([missing expr], 2)[1] = $Texts.ship_editor_customization;
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "select-button";
    new dynobj@10325()["id"] = "bt-custo-mode";
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), new dynobj@10325());
    this.btCustoMode = tmp.obj;
    // closure capture
    <construct0>().0 = [unknown enum variant];
    // closure capture
    <construct0>().1 = reg1;
    // closure : <none>@20206
    tmp.obj.onClick = (_: other) -> {
      // setEditMode@15320
      reg0.1.setEditMode(reg0.0);
    };
    // initStyle@3802
    tmp.initStyle("enable", allowCustomize);
    // set_tipText@8648
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "gwincontent left-content";
    new dynobj@10325()["id"] = "left-content";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.leftContent = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh1"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "ship-name"});
    this.shipName = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "RenameShip";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "rename-button"});
    this.renameButton = tmp.obj;
    // closure : editShipName@15372
    tmp.obj.onClick = reg1.editShipName;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "display-buttons";
    new dynobj@10325()["id"] = "display-buttons";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.displayButtons = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ghash"});
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = null;
    alloc_array([missing expr], 2)[1] = $Texts.ship_editor_inventory;
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "select-button";
    new dynobj@10325()["id"] = "bt-inventory";
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), new dynobj@10325());
    this.btInventory = tmp.obj;
    // closure capture
    <construct0>().0 = [unknown enum variant];
    // closure capture
    <construct0>().1 = reg1;
    // closure : <none>@20207
    tmp.obj.onClick = (_: other) -> {
      // setDisplayMode@15321
      reg0.1.setDisplayMode(reg0.0);
    };
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = null;
    alloc_array([missing expr], 2)[1] = $Texts.ship_editor_ship;
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "select-button";
    new dynobj@10325()["id"] = "bt-ship";
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), new dynobj@10325());
    this.btShip = tmp.obj;
    // closure capture
    <construct0>().0 = [unknown enum variant];
    // closure capture
    <construct0>().1 = reg1;
    // closure : <none>@20208
    tmp.obj.onClick = (_: other) -> {
      // setDisplayMode@15321
      reg0.1.setDisplayMode(reg0.0);
    };
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = null;
    alloc_array([missing expr], 2)[1] = $Texts.ship_editor_decals;
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "select-button";
    new dynobj@10325()["id"] = "bt-decals";
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), new dynobj@10325());
    this.btDecals = tmp.obj;
    // closure capture
    <construct0>().0 = [unknown enum variant];
    // closure capture
    <construct0>().1 = reg1;
    // closure : <none>@20209
    tmp.obj.onClick = (_: other) -> {
      // setDisplayMode@15321
      reg0.1.setDisplayMode(reg0.0);
    };
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gh2"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "cat-title"});
    this.catTitle = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "filtered-view-container";
    new dynobj@10325()["id"] = "filtered-view-container";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.filteredViewContainer = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = reg1;
    // alloc_array@333
    // <none>@334
    alloc_array([missing expr], 2)[1] = <none>(alloc_array([missing expr], 0));
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("editor-filtered-view", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "filtered-view"});
    this.filteredView = tmp.obj;
    // set_selectable@15477
    // set_textFilter@15478
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "decals-content";
    new dynobj@10325()["id"] = "decals-content";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.decalsContent = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "decals-list";
    new dynobj@10325()["id"] = "decals-list";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.decalsList = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "decals-library";
    new dynobj@10325()["id"] = "decals-library";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.decalsLibrary = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "decals-buttons"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ghash"});
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "Close";
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "select-button";
    new dynobj@10325()["id"] = "bt-close-decals";
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), new dynobj@10325());
    this.btCloseDecals = tmp.obj;
    // closure : closeDecalsLibrary@15326
    tmp.obj.onClick = reg1.closeDecalsLibrary;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "packs-content";
    new dynobj@10325()["id"] = "packs-content";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.packsContent = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "right-content";
    new dynobj@10325()["id"] = "right-content";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.rightContent = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "DismantleShip";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "bt-dismantle"});
    this.btDismantle = tmp.obj;
    // closure : dismantleShip@15347
    tmp.obj.onClick = reg1.dismantleShip;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "key-helper";
    new dynobj@10325()["id"] = "key-helper";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.keyHelper = tmp.obj;
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = "KeyHelper";
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "bt-key-helper"});
    this.btKeyHelper = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "key-container", visible: "false"});
    this.keyContainer = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "key-row"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "tf-key"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "tf-desc"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "key-row"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "tf-key"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "tf-desc"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "key-row"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "tf-key"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "tf-desc"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "key-row"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "tf-key"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "tf-desc"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "key-row"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "tf-key"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "tf-desc"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "key-row"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "tf-key"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "tf-desc"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "key-row"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "tf-key"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "tf-desc"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "key-row"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "tf-key"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "tf-desc"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "key-row"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "tf-key"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "tf-desc"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "key-row"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "tf-key"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "tf-desc"});
    // set_text@8414
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "mission-content stepMessages";
    new dynobj@10325()["id"] = "mission-content";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.missionContent = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "gwincontent ship-content"});
    // alloc_array@333
    // <none>@334
    // alloc@626
    // createNew@3842
    tmp = createNew("ship-stats", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "ship-stats"});
    this.shipStats = tmp.obj;
    // get_isProto@15307
    if (!reg1.get_isProto()) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "buttons-container"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "ghash"});
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "ValidateShip";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "bt-validate"});
      this.btValidate = tmp.obj;
      // closure : validateEdition@15343
      tmp.obj.onClick = reg1.validateEdition;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "ResetShip";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "bt-reset"});
      this.btReset = tmp.obj;
      // closure : resetEdition@15345
      tmp.obj.onClick = reg1.resetEdition;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "ExitShipEditor";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "bt-exit"});
      this.btExit = tmp.obj;
      // closure : closeEdition@15346
      tmp.obj.onClick = reg1.closeEdition;
    }
    // get_isProto@15307
    if (!reg1.get_isProto()) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      new dynobj@10325()["class"] = "skill-content";
      new dynobj@10325()["id"] = "skill-content";
      // createNew@3842
      tmp = createNew("ship-skills-editor", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
      this.skillContent = tmp.obj;
    }
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "admin";
    new dynobj@10325()["id"] = "admin";
    // createNew@3842
    tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.admin = tmp.obj;
    // alloc_array@333
    // <none>@334
    // alloc@626
    new dynobj@10325()["class"] = "tf-mode";
    new dynobj@10325()["id"] = "tf-mode";
    // createNew@3842
    tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
    this.tfMode = tmp.obj;
    // get_isProto@15307
    if (!reg1.get_isProto()) {
    }
    if ($Main.PREFS.debugEditor) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      new dynobj@10325()["class"] = "debug-content";
      new dynobj@10325()["id"] = "debug-content";
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
      this.debugContent = tmp.obj;
      // get_isProto@15307
      if (reg1.get_isProto()) {
        // alloc_array@333
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "pieces-count"});
        this.piecesCount = tmp.obj;
        // set_text@8414
        // alloc_array@333
        // <none>@334
        // alloc@626
        new dynobj@10325()["class"] = "title";
        new dynobj@10325()["id"] = "debug-title";
        // createNew@3842
        tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
        this.debugTitle = tmp.obj;
        // set_text@8414
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = "Snapping [F2]";
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("checkbox", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "chk-snapping"});
        this.chkSnapping = tmp.obj;
        // set_checked@15378
        // closure : <none>@20210
        tmp.obj.onChange = (b: Bool) -> {
          ui.input.editor.$EditorController.SNAPPING = b;
        };
        // alloc_array@333
        alloc_array([missing expr], 1)[0] = "Collide Recal [F3]";
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("checkbox", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "chk-recal"});
        this.chkRecal = tmp.obj;
        // set_checked@15378
        // closure : <none>@20211
        tmp.obj.onChange = (b: Bool) -> {
          ui.input.editor.$EditorController.COLLIDE_RECAL = b;
        };
      }
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {class: "model-buttons"});
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
      // set_text@8414
      // get_isProto@15307
      if (reg1.get_isProto()) {
        // alloc_array@333
        alloc_array([missing expr], 2)[0] = null;
        alloc_array([missing expr], 2)[1] = "New";
        // <none>@334
        // alloc@626
        // createNew@3842
        tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 2)), true), {id: "bt-new-blueprint"});
        this.btNewBlueprint = tmp.obj;
        // closure : newBlueprint@15333
        tmp.obj.onClick = reg1.newBlueprint;
      }
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "LoadBlueprint";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "bt-load-blueprint"});
      this.btLoadBlueprint = tmp.obj;
      // closure : loadBlueprint@15332
      tmp.obj.onClick = reg1.loadBlueprint;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "SaveBlueprint";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "bt-save-blueprint"});
      this.btSaveBlueprint = tmp.obj;
      // closure : saveBlueprint@15331
      tmp.obj.onClick = reg1.saveBlueprint;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "ExportBlueprint";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "bt-export-blueprint"});
      this.btExportBlueprint = tmp.obj;
      // closure : exportBlueprint@14837
      tmp.obj.onClick = this.editor.exportBlueprint;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "flow-export-fbx"});
      this.flowExportFbx = tmp.obj;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "input-container"});
      this.inputContainer = tmp.obj;
      // alloc_array@333
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("input", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), {id: "input-export-fbx"});
      this.inputExportFbx = tmp.obj;
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = "ExportFBX";
      // <none>@334
      // alloc@626
      // createNew@3842
      tmp = createNew("button", tmp, alloc(<none>(alloc_array([missing expr], 1)), true), {id: "bt-export-fbx"});
      this.btExportFbx = tmp.obj;
      // closure : <none>@20212
      tmp.obj.onClick = this.<none>;
    }
    // get_isProto@15307
    if (!reg1.get_isProto()) {
      // alloc_array@333
      // <none>@334
      // alloc@626
      new dynobj@10325()["class"] = "debug-history";
      new dynobj@10325()["visible"] = "false";
      new dynobj@10325()["id"] = "debug-history";
      // createNew@3842
      tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), new dynobj@10325());
      this.debugHistory = tmp.obj;
    }
    // closure : <none>@20213
    var makeErrorTip = this.<none>;
    // closure : <none>@20215
    this.btValidate.needValidate = this.<none>;
    // closure : <none>@20216
    this.btValidate.onOver = this.<none>;
    // closure : <none>@20217
    this.btValidate.onOut = this.<none>;
    this.btValidate.getTipContent = makeErrorTip(this.btValidate.getTipContent);
    // closure : <none>@20218
    if (this.<none> == null) {
    } else {
      // closure : <none>@20219
    }
    this.filteredView.onCategoryChanged = this.<none>.<none>;
    // initDecals@15317
    reg1.initDecals();
    // initEditionStorage@15334
    reg1.initEditionStorage();
    // syncMode@15322
    reg1.syncMode();
  }

  function initDecals() {
    var scrollY = this.packsContent.scrollPosY;
    // removeChildren@8328
    this.packsContent.removeChildren();
    // set_scrollPosY@8302
    // get_game@8357
    // getCustos@11425
    var packs = reg1.get_game().me.progress.getCustos(1);
    // alloc_array@333
    // <none>@334
    var dropdowns = <none>(alloc_array([missing expr], 0));
    while (packs.length > 0) {
      if (packs.length <= 0) {
        var pack = null;
      }
      pack = packs.array[0];
      0++;
      while (dropdowns.length > 0) {
        if (dropdowns.length <= 0) {
        }
        0++;
        // toLowerCase@1
        // toLowerCase@1
        if (dropdowns.array[0].titleText.toLowerCase() == pack.name.toLowerCase()) {
          break;
        }
      }
      var dropdown = dropdowns.array[0];
      if (dropdown == null) {
        dropdown = new ui.comp.Dropdown@12678(pack.name, this.packsContent);
        // push@64
      }
      // getContent@20222
      var content = dropdown.getContent();
      while (pack.decals.length > 0) {
        var i = 0;
        i++;
        var e = new ui.win.editor.comp.DecalElt@12676([missing expr], null, null);
        // closure capture
        <construct0>().0 = pack.id;
        // closure capture
        <construct0>().1 = i;
        // closure capture
        <construct0>().2 = e;
        // closure capture
        <construct0>().3 = reg1;
        // closure : <none>@20228
        e.onPush = (_: other) -> {
          // dragDecal@15362
          reg0.3.dragDecal(reg0.0, reg0.1, reg0.2);
        };
        // closure : <none>@20229
        e.onRelease = this.<none>;
        // addChild@3103
        content.addChild(e);
      }
    }
    // set_scrollPosY@8302
  }

  function syncCategory() {
    // getCategoryName@15534
    // set_text@8414
  }

  function hasItems(): Bool {
    // get_game@8357
    // getService@12765
    var serv = this.get_game().state.getService(st.service.$ShipManager);
    if (this.editor.model.ship == null) {
      // get_game@8357
      // toData@15295
      // hasItemsCreateNewShip@17014
      return serv.hasItemsCreateNewShip(this.get_game().me, this.editor.model.toData(), this.editor.model.equipmentStates);
    }
    // get_game@8357
    // toData@15295
    // hasItemsLoadShipData@17017
    return hasItemsLoadShipData(serv, this.editor.model.ship, this.get_game().me, this.editor.model.toData(), this.editor.model.equipmentStates);
  }

  function setEditMode(_: other) {
    if (this.editor.editMode == [unknown enum variant]) {
      if (m != [unknown enum variant]) {
        this.displayKind = [unknown enum variant];
      }
    }
    if (m == [unknown enum variant]) {
      this.displayKind = [unknown enum variant];
    }
    // set_editMode@14820
    // get_game@8357
    // playSfx@13683
    // set_scrollPosY@8302
    // syncMode@15322
    this.syncMode();
  }

  function setDisplayMode(_: other) {
    this.displayKind = k;
    // set_scrollPosY@8302
    // syncMode@15322
    this.syncMode();
  }

  function syncMode() {
    var isParts = if (this.editor.editMode == [unknown enum variant]) {
      true;
    } else {
      false;
    };
    var isTools = if (this.editor.editMode == [unknown enum variant]) {
      true;
    } else {
      false;
    };
    var isCusto = if (this.editor.editMode == [unknown enum variant]) {
      true;
    } else {
      false;
    };
    // set_visible@3102
    if (this.displayKind != [unknown enum variant]) {
    }
    if (this.displayKind == [unknown enum variant]) {
    }
    // set_visible@3102
    // get_game@8357
    // getAttribute@6927
    // set_enable@8663
    if (this.btDecals.enable) {
    } else {
      // get_game@8357
      // getPermitAttribute@6926
    }
    // set_tipText@8648
    if (this.skillContent != null) {
      // set_visible@3102
    }
    // toggleClass@3797
    this.btAssemblyMode.dom.toggleClass("selected", isParts);
    // toggleClass@3797
    this.btToolsMode.dom.toggleClass("selected", isTools);
    // toggleClass@3797
    this.btCustoMode.dom.toggleClass("selected", isCusto);
    if (this.displayKind == [unknown enum variant]) {
    }
    // toggleClass@3797
    this.btInventory.dom.toggleClass("selected", false);
    if (this.displayKind == [unknown enum variant]) {
    }
    // toggleClass@3797
    this.btDecals.dom.toggleClass("selected", false);
    if (this.displayKind == [unknown enum variant]) {
    }
    // toggleClass@3797
    this.btShip.dom.toggleClass("selected", false);
    if (isCusto) {
    }
    // set_text@10293
    // getItemsCountText@15369
    // __add__@21
    // set_text@10293
    // getItemsCountText@15369
    // __add__@21
    // set_text@10293
    // rebuildList@15358
    this.rebuildList();
    // clearPicker@15376
    this.clearPicker();
    // refresh@15451
    this.shipStats.refresh();
    while (this.moduleSlots.length > 0) {
      if (this.moduleSlots.length <= 0) {
        var e = null;
      }
      e = this.moduleSlots.array[0];
      0++;
      if (isTools) {
        if (e.piece.module != null) {
        }
      }
      // set_visible@3102
    }
    // syncMissionSteps@15323
    this.syncMissionSteps();
  }

  function syncMissionSteps() {
    // removeChildren@8328
    this.missionContent.removeChildren();
    var hasSteps = false;
    // get_game@8357
    // getMissions@6966
    while (this.get_game().me.getMissions(null).length > 0) {
      if (this.get_game().me.getMissions(null).length <= 0) {
        var m = null;
      }
      m = this.get_game().me.getMissions(null).array[0];
      0++;
      // get_game@8357
      // get_game@8357
      // getActiveSteps@12881
      var groups = this.get_game().state.missionManager.getActiveSteps(m, this.get_game().me).groups;
      while (groups.length > 0) {
        if (groups.length <= 0) {
          var id = 0;
        }
        id = groups.bytes[0 << 2];
        0++;
        if (0 > id) {
          continue;
        }
        // get_inf@12920
        if (m.get_inf().steps.length <= id) {
          var step = null;
        }
        step = m.get_inf().steps.array[id];
        if (step.props.showInShipEditor) {
          // get_game@8357
          // formatText@12900
          var msg = this.get_game().state.missionManager.formatText(m, step.text, step);
          var done = false;
          if (step.props.end != null) {
            // hasEvent@12924
            if (m.hasEvent(step.props.end)) {
              done = true;
            }
          }
          var tmp = this.missionContent.dom;
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("flow", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          // appendClasses@3805
          tmp.appendClasses(null, {done: done, step: true, sub: step.props.subGoal});
          // alloc_array@333
          // <none>@334
          // alloc@626
          // createNew@3842
          tmp = createNew("fmt-text", tmp, alloc(<none>(alloc_array([missing expr], 0)), true), null);
          if (done) {
          }
          // __add__@21
          // set_text@8414
          hasSteps = true;
        }
      }
    }
  }

  function getShipStatsVisiblity(): Bool {
    // hasClass@3791
    if (this.dom.hasClass("small-window")) {
      if (this.rightContent.children.length > 1) {
        return false;
      }
    }
    if (this.editor.editMode != [unknown enum variant]) {
    }
    return false;
  }

  function openDecalsLibrary() {}

  function closeDecalsLibrary() {
    // syncMode@15322
    this.syncMode();
  }

  function syncColors(_: other) {
    if (updateHistory == null) {
    }
    if (this.customSelection != null) {
      // synColors@15563
      this.customSelection.synColors();
    }
    if (true) {
      this.editor.modified = true;
      // update@15168
      this.editor.history.update();
    }
  }

  function getModuleSlot(_: ui.input.editor.ShipPiece): ui.win.editor.comp.FollowPieceElt {
    while (this.moduleSlots.length > 0) {
      if (this.moduleSlots.length <= 0) {
        var e = null;
      }
      e = this.moduleSlots.array[0];
      0++;
      if (e.piece == p) {
        return e;
      }
    }
    return null;
  }

  function getAvailableModuleSlot(): ui.win.editor.comp.FollowPieceElt {
    var dist = 1600;
    var slot = null;
    while (this.moduleSlots.length > 0) {
      if (this.moduleSlots.length <= 0) {
        var e = null;
      }
      e = this.moduleSlots.array[0];
      0++;
      // localToGlobal@3099
      var pos = e.localToGlobal(null);
      // getSize@3090
      var size = e.getSize(null);
      // get_mouseX@3177
      // get_mouseY@3178
      var d = pos.x + size.xMax - size.xMin * 0.5 - ui.$BaseUI.current.s2d.get_mouseX() * pos.x + size.xMax - size.xMin * 0.5 - ui.$BaseUI.current.s2d.get_mouseX() + pos.y + size.yMax - size.yMin * 0.5 - ui.$BaseUI.current.s2d.get_mouseY() * pos.y + size.yMax - size.yMin * 0.5 - ui.$BaseUI.current.s2d.get_mouseY() + 0 * 0;
      dist = d;
      slot = e;
    }
    return slot;
  }

  function loadShip(_: ent.Ship) {
    if (ship == null) {
      return;
    }
    // loadShip@14833
    this.editor.loadShip(ship);
  }

  function saveBlueprint() {
    if (this.shipName.text == "") {
      return;
    }
    // saveModel@14839
    this.editor.saveModel();
  }

  function loadBlueprint() {}

  function newBlueprint() {
    // newShip@14832
    this.editor.newShip();
  }

  function initEditionStorage() {
    // get_game@8357
    // storageBypass@20237
    if (!storageBypass(this.get_game().me)) {
      if (new logic.StorageExchange@12217(this.get_game().me.storage, null, null) == null) {
      } else {
        if (new logic.StorageExchange@12217(this.get_game().me.storage, null, null). == null) {
          new logic.StorageExchange@12217(this.get_game().me.storage, null, null). = new logic.StorageExchange@12217(this.get_game().me.storage, null, null);
        }
      }
      this.editionStorage = new logic.StorageExchange@12217(this.get_game().me.storage, null, null);
    } else {
      if (new logic.StorageBypassAccess@12690(null) == null) {
      } else {
        if (new logic.StorageBypassAccess@12690(null). == null) {
          new logic.StorageBypassAccess@12690(null). = new logic.StorageBypassAccess@12690(null);
        }
      }
      this.editionStorage = new logic.StorageBypassAccess@12690(null);
    }
    // rebuildList@15358
    this.rebuildList();
  }

  function onDecalRemoved(_: ui.input.editor.Decal) {}

  function onPieceRemoved(_: ui.input.editor.ShipPiece) {
    if (piece.module != null) {
      // storeItem@15342
      this.storeItem(piece.module);
    }
    // storeItem@15342
    this.storeItem(piece.item);
  }

  function onBeforePieceAdded(_: st.ItemBase): Bool {
    if (item.inf.type == "ShipDecorative") {
      return true;
    }
    if (this.editionStorage.consumableCount(item) > 0) {
    }
    return false;
  }

  function findFirstAvailableItemWithKind(_: <none>): st.ItemBase {
    var content = this.editionStorage.getContent();
    var row = new haxe.iterators.ArrayIterator@8845(content);
    while (row.hasNext()) {
      row = row.next();
      if (row.count > 0) {
        // getKind@6667
        if (row.it.getKind() == k) {
          return row.it;
        }
      }
    }
    return null;
  }

  function onPieceAdded(_: ui.input.editor.ShipPiece) {
    // consumeItem@15341
    this.consumeItem(piece.item);
    // getSkills@15035
    // tryAddNewSkills@15311
    this.tryAddNewSkills(piece.getSkills(null));
  }

  function onSetModuleSlot(curr: st.ItemBase, _: st.ItemBase) {
    if (prev != null) {
      // storeItem@15342
      this.storeItem(prev);
    }
    if (curr != null) {
      // consumeItem@15341
      this.consumeItem(curr);
      // getSkillKinds@6674
      // tryAddNewSkills@15311
      this.tryAddNewSkills(curr.getSkillKinds());
    }
  }

  function consumeItem(_: st.ItemBase) {
    if (item.inf.type != "ShipDecorative") {
    }
  }

  function storeItem(_: st.ItemBase) {
    if (item.inf.type != "ShipDecorative") {
    }
  }

  function validateEdition() {
    // centerShip@14842
    this.editor.centerShip();
    // resetSelection@14831
    this.editor.resetSelection();
    // initEditionStorage@15334
    this.initEditionStorage();
    // get_game@8357
    // playSfx@13683
    // toData@15295
    var data = this.editor.model.toData();
    // get_game@8357
    // getService@12765
    var serv = this.get_game().state.getService(st.service.$ShipManager);
    // getExtraErrors@14863
    var forceShipStore = if (this.editor.getExtraErrors().length != 0) {
      true;
    } else {
      false;
    };
    if (this.editor.model.ship == null) {
      // doSerialize@10783
      // run@19256
      // encode@17828
      // check@14
      if (ent.b.$LandingPad.check(this.editor.building)) {
      }
      // closure : <none>@20247
      // createNewShip@17021
      createNewShip(serv, encode(run(data.doSerialize(), 7), null), this.editor.model.equipmentStates, this.editor.model.explorationSkills, this.editor.model.combatSkills, null, forceShipStore, this.<none>);
    } else {
      // doSerialize@10783
      // run@19256
      // encode@17828
      // closure : onShipValidationResponse@15344
      // loadShipData@17023
      loadShipData(serv, this.editor.model.ship, encode(run(data.doSerialize(), 7), null), this.editor.model.equipmentStates, this.editor.model.explorationSkills, this.editor.model.combatSkills, this.editor.model.hullDamage, forceShipStore, this.onShipValidationResponse);
    }
  }

  function onShipValidationResponse(_: Bool) {
    if (!success) {
      return;
    }
    this.editor.onRefreshShip(this.editor.model.ship);
    // dispose@14908
    this.editor.dispose(false);
  }

  function resetEdition() {
    // initEditionStorage@15334
    this.initEditionStorage();
    // reset@14909
    this.editor.reset();
  }

  function closeEdition() {
    // dispose@14908
    this.editor.dispose(null);
  }

  function dismantleShip() {
    if (this.editor.model.ship == null) {
      // dispose@14908
      this.editor.dispose(false);
    } else {
      // get_game@8357
      // getService@12765
      var serv = this.get_game().state.getService(st.service.$ShipManager);
      // closure : <none>@20248
      // dismantleShip@17024
      serv.dismantleShip(this.editor.model.ship, this.<none>);
    }
  }

  function set_hoveredItem(_: other): other {
    if (this.hoveredItem == item) {
      return item;
    }
    if (item != null) {
      // clearSelection@15313
      this.clearSelection();
      if (item != null) {
        if (item.constructorIndex == 0) {
          var it = item.0;
          var piece = null;
          if (this.currGroup != null) {
          }
          if (null != null) {
          }
          if (null == 1) {
            if (this.currGroup != null) {
              if (this.currGroup.pieces.length <= 0) {
              }
              // getKind@6667
            }
            // getKind@6667
            if (null == it.it.getKind()) {
            }
          }
          piece = if (false) {
            if (this.currGroup.pieces.length <= 0) {
              null;
            } else {
              this.currGroup.pieces.array[0];
            };
          } else {
            // fromItem@15056
            fromItem(this.editor, it.it, null);
          };
          this.singleSelection = new ui.win.editor.SingleSelection@2914(piece, this.rightContent);
        }
      }
    }
    this.hoveredItem = item;
    return item;
  }

  function regularUpdate(_: Float) {
    // syncMissionSteps@15323
    this.syncMissionSteps();
  }

  function update(_: Float) {
    // update@10251
    this.update(dt);
    // updateDrag@15364
    this.updateDrag();
    // set_enable@8663
    if (this.hoveredItem == null) {
      // updateSingleSelection@15351
      this.updateSingleSelection(dt);
      // updateGroupSelection@15352
      this.updateGroupSelection(dt);
      // updateDecalSelection@15353
      this.updateDecalSelection(dt);
      // updateCustomSelection@15354
      this.updateCustomSelection(dt);
    }
    if (this.editor.editMode == [unknown enum variant]) {
      // isDragging@14896
      if (this.editor.isDragging()) {
        if (this.editor.drag.hasMoved) {
        }
      }
    }
    if (this.editor.draggedModule != null) {
    }
    // hasClass@3791
    if (this.dom.hasClass("small-window")) {
    }
    if (this.rightContent.children.length > 1) {
    } else {
      if (this.editor.editMode != [unknown enum variant]) {
      }
    }
    // set_visible@3102
    // update@15456
    this.shipStats.update(dt);
    // updateFlipCamera@15355
    this.updateFlipCamera(dt);
    // updateFlipButtons@15356
    this.updateFlipButtons();
  }

  function updateSingleSelection(_: Float) {
    var singlePiece = null;
    if (this.editor.editMode != [unknown enum variant]) {
      if (this.currGroup != null) {
        if (this.currGroup.pieces.length == 1) {
          if (this.currGroup.pieces.length <= 0) {
          }
          singlePiece = this.currGroup.pieces.array[0];
        }
      }
    }
    if (singlePiece != null) {
      if (this.singleSelection != null) {
      }
      if (this.singleSelection.piece != singlePiece) {
        if (this.singleSelection != null) {
          if (this.singleSelection != null) {
            if (this.singleSelection.parent != null) {
              this.singleSelection.parent.visible(this.singleSelection);
            }
          }
        }
        this.singleSelection = new ui.win.editor.SingleSelection@2914(singlePiece, this.rightContent);
      }
    } else {
      if (this.singleSelection != null) {
        if (this.singleSelection != null) {
          if (this.singleSelection.parent != null) {
            this.singleSelection.parent.visible(this.singleSelection);
          }
        }
      }
      this.singleSelection = null;
    }
  }

  function updateGroupSelection(_: Float) {
    if (this.editor.editMode != [unknown enum variant]) {
      if (this.currGroup != null) {
      }
    }
    var isGroup = if (this.currGroup.pieces.length > 1) {
      true;
    } else {
      false;
    };
    if (isGroup) {
      if (this.groupSelection != null) {
        // groupHasChanged@15667
      }
      if (this.groupSelection.groupHasChanged()) {
        if (this.groupSelection != null) {
          if (this.groupSelection != null) {
            if (this.groupSelection.parent != null) {
              this.groupSelection.parent.visible(this.groupSelection);
            }
          }
        }
        this.groupSelection = new ui.win.editor.GroupSelection@2919(this.currGroup.pieces, this.rightContent);
      }
    } else {
      if (this.groupSelection != null) {
        if (this.groupSelection != null) {
          if (this.groupSelection.parent != null) {
            this.groupSelection.parent.visible(this.groupSelection);
          }
        }
      }
      this.groupSelection = null;
    }
  }

  function updateDecalSelection(_: Float) {
    if (this.currDecal != null) {
      if (this.decalSelection != null) {
      }
      if (this.decalSelection.decal != this.currDecal) {
        if (this.decalSelection != null) {
          if (this.decalSelection != null) {
            if (this.decalSelection.parent != null) {
              this.decalSelection.parent.visible(this.decalSelection);
            }
          }
        }
        this.decalSelection = new ui.win.editor.DecalSelection@2920(this.currDecal, this.rightContent);
      }
      if (this.decalSelection != null) {
        // update@15619
        this.decalSelection.update(dt);
      }
    } else {
      if (this.decalSelection != null) {
        if (this.decalSelection != null) {
          if (this.decalSelection.parent != null) {
            this.decalSelection.parent.visible(this.decalSelection);
          }
        }
      }
      this.decalSelection = null;
    }
  }

  function updateCustomSelection(_: Float) {
    if (this.editor.editMode == [unknown enum variant]) {
      if (this.displayKind == [unknown enum variant]) {
      }
    }
    var showColors = if (this.editor.selectedDecal == null) {
      true;
    } else {
      false;
    };
    if (showColors) {
      if (this.customSelection == null) {
        this.customSelection = new ui.win.editor.CustomSelection@2925(this.rightContent);
      }
      if (this.customSelection != null) {
        // update@15560
        this.customSelection.update(dt);
      }
    } else {
      if (this.customSelection != null) {
        if (this.customSelection != null) {
          if (this.customSelection.parent != null) {
            this.customSelection.parent.visible(this.customSelection);
          }
        }
      }
      this.customSelection = null;
    }
  }

  function updateFlipCamera(_: Float) {
    // get_game@8357
    // clone@4112
    this.flipCam = this.get_game().s3d.camera.clone();
    this.flipCam.fovY = 25;
    var v.x = this.flipCam.pos.x - this.flipCam.target.x;
    var v.y = this.flipCam.pos.y - this.flipCam.target.y;
    var v.z = this.flipCam.pos.z - this.flipCam.target.z;
    // math_atan2@16707
    var ax = math_atan2(v.y, v.x);
    // math_sqrt@15808
    var d = math_sqrt(v.x * v.x + v.y * v.y);
    // math_atan2@16707
    var ay = math_atan2(v.z, d);
    var aMin = 0.7853981633974483;
    ay = aMin * -1;
    // math_pow@620
    this.currAY = this.currAY + reg19 + 6.283185307179586 * 1 - math_pow(0.00000001, dt);
    this.currAY = ay;
    // math_cos@16700
    var k = math_cos(ay);
    d = 20;
    // math_cos@16700
    // math_sin@16701
    // math_sin@16701
    this.flipCam.pos.x = this.flipCam.target.x + d * k * math_cos(ax);
    this.flipCam.pos.y = this.flipCam.target.y + d * k * math_sin(ax);
    this.flipCam.pos.z = this.flipCam.target.z + d * math_sin(this.currAY);
    // update@4123
    this.flipCam.update();
  }

  function updateFlipButtons() {
    // get_game@8357
    var ratio = 1440 / this.get_game().s2d.height;
    var k = ratio / 8;
    var t = this.flipCam.target;
    // alloc_array@333
    alloc_array([missing expr], 4)[0] = new h3d.VectorImpl@664(t.x - 1, t.y - 1, t.z);
    alloc_array([missing expr], 4)[1] = new h3d.VectorImpl@664(t.x + 1, t.y - 1, t.z);
    alloc_array([missing expr], 4)[2] = new h3d.VectorImpl@664(t.x + 1, t.y + 1, t.z);
    alloc_array([missing expr], 4)[3] = new h3d.VectorImpl@664(t.x - 1, t.y + 1, t.z);
    // <none>@334
    var pts3D = <none>(alloc_array([missing expr], 4));
    // getProjectedCorners@15357
    var corners = this.getProjectedCorners(pts3D);
    while (corners.length > 0) {
      if (corners.length <= 0) {
        var pt = null;
      }
      pt = corners.array[0];
      0++;
      pt.x = pt.x * k;
      pt.y = pt.y * k;
    }
    // alloc_array@333
    alloc_array([missing expr], 12)[0] = new h3d.VectorImpl@664(t.x + 0.3, t.y - 0.4, t.z);
    alloc_array([missing expr], 12)[1] = new h3d.VectorImpl@664(t.x + 0.8, t.y, t.z);
    alloc_array([missing expr], 12)[2] = new h3d.VectorImpl@664(t.x + 0.3, t.y + 0.4, t.z);
    alloc_array([missing expr], 12)[3] = new h3d.VectorImpl@664(t.x - 0.3, t.y - 0.4, t.z);
    alloc_array([missing expr], 12)[4] = new h3d.VectorImpl@664(t.x - 0.8, t.y, t.z);
    alloc_array([missing expr], 12)[5] = new h3d.VectorImpl@664(t.x - 0.3, t.y + 0.4, t.z);
    alloc_array([missing expr], 12)[6] = new h3d.VectorImpl@664(t.x - 0.4, t.y + 0.3, t.z);
    alloc_array([missing expr], 12)[7] = new h3d.VectorImpl@664(t.x, t.y + 0.8, t.z);
    alloc_array([missing expr], 12)[8] = new h3d.VectorImpl@664(t.x + 0.4, t.y + 0.3, t.z);
    alloc_array([missing expr], 12)[9] = new h3d.VectorImpl@664(t.x - 0.4, t.y - 0.3, t.z);
    alloc_array([missing expr], 12)[10] = new h3d.VectorImpl@664(t.x, t.y - 0.8, t.z);
    alloc_array([missing expr], 12)[11] = new h3d.VectorImpl@664(t.x + 0.4, t.y - 0.3, t.z);
    // <none>@334
    pts3D = <none>(alloc_array([missing expr], 12));
    // getProjectedCorners@15357
    var arrows = this.getProjectedCorners(pts3D);
    while (arrows.length > 0) {
      if (arrows.length <= 0) {
        pt = null;
      }
      pt = arrows.array[0];
      0++;
      pt.x = pt.x * k;
      pt.y = pt.y * k;
    }
    if (this.singleSelection != null) {
      // updateFlipButtons@15718
      this.singleSelection.updateFlipButtons(corners, arrows);
    }
    if (this.groupSelection != null) {
      // updateFlipButtons@15665
      this.groupSelection.updateFlipButtons(corners, arrows);
    }
  }

  function getProjectedCorners(_: hl.types.ArrayObj): hl.types.ArrayObj {
    if (pts == null) {
      var t = this.flipCam.target;
      // alloc_array@333
      alloc_array([missing expr], 8)[0] = new h3d.VectorImpl@664(t.x - 1, t.y - 1, t.z + 1);
      alloc_array([missing expr], 8)[1] = new h3d.VectorImpl@664(t.x + 1, t.y - 1, t.z + 1);
      alloc_array([missing expr], 8)[2] = new h3d.VectorImpl@664(t.x + 1, t.y + 1, t.z + 1);
      alloc_array([missing expr], 8)[3] = new h3d.VectorImpl@664(t.x - 1, t.y + 1, t.z + 1);
      alloc_array([missing expr], 8)[4] = new h3d.VectorImpl@664(t.x - 1, t.y - 1, t.z - 1);
      alloc_array([missing expr], 8)[5] = new h3d.VectorImpl@664(t.x + 1, t.y - 1, t.z - 1);
      alloc_array([missing expr], 8)[6] = new h3d.VectorImpl@664(t.x + 1, t.y + 1, t.z - 1);
      alloc_array([missing expr], 8)[7] = new h3d.VectorImpl@664(t.x - 1, t.y + 1, t.z - 1);
      // <none>@334
      pts = <none>(alloc_array([missing expr], 8));
    }
    // get_game@8357
    var mid.x = this.get_game().s2d.width * 0.5;
    // get_game@8357
    var mid.y = this.get_game().s2d.height * 0.5;
    var mid.z = 0;
    // alloc_array@333
    // <none>@334
    while (pts.length > 0) {
      if (pts.length <= 0) {
        var pt = null;
      }
      pt = pts.array[0];
      0++;
      // get_game@8357
      // get_game@8357
      // project@4135
      // push@64
    }
    return <none>(alloc_array([missing expr], 0));
  }

  function rebuildList() {
    if (this.displayKind.constructorIndex == 2) {
      // removeChildren@8328
      this.decalsList.removeChildren();
      var e = new ui.win.editor.comp.DecalElt@12676([missing expr], null, null);
      // set_hideBackground@20225
      // closure : openDecalsLibrary@15325
      e.onClick = reg1.openDecalsLibrary;
      // addChild@3103
      this.decalsList.addChild(e);
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = false;
      // <none>@334
      var hasSwapped = <none>(alloc_array([missing expr], 1));
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = null;
      // <none>@334
      var currentElt = <none>(alloc_array([missing expr], 1));
      // getSortedDecals@14878
      this.decals = this.editor.getSortedDecals();
      while (this.decals.length > 0) {
        var i = 0;
        i++;
        if (this.decals.length <= i) {
          var decal = null;
        }
        decal = this.decals.array[i];
        // makeTile@15159
        var t = makeTile(decal.packId, decal.decalIndex);
        e = new ui.win.editor.comp.DecalElt@12676(t, decal.color, null);
        e.index = i;
        // closure capture
        <construct0>().0 = this;
        // closure capture
        <construct0>().1 = hasSwapped;
        // closure capture
        <construct0>().2 = decal;
        // closure : <none>@20249
        e.onClick = (_: other) -> {
          if (reg0.1.length <= 0) {
          }
          if (reg0.1.array[0]) {
            if (reg0.1.length <= 0) {
              // __expand@84
              reg0.1.__expand(0);
            }
            reg0.1.array[0] = false;
            return;
          }
          // focusOnDecal@14904
          reg0.0.editor.focusOnDecal(reg0.2);
          if (reg0.0.currDecal != reg0.2) {
            // set_selectedGroup@14827
            // set_selectedDecal@14826
          }
        };
        // closure capture
        <construct0>().0 = currentElt;
        // closure capture
        <construct0>().1 = e;
        // closure : <none>@20250
        e.onOver = (_: other) -> {
          if (reg0.0.length <= 0) {
            // __expand@84
            reg0.0.__expand(0);
          }
          reg0.0.array[0] = reg0.1;
        };
        // closure capture
        <construct0>().0 = this;
        // closure capture
        <construct0>().1 = hasSwapped;
        // closure capture
        <construct0>().2 = currentElt;
        // closure capture
        <construct0>().3 = e;
        // closure : <none>@20251
        e.onPush = (_: other) -> {
          if (reg0.2.length <= 0) {
            // __expand@84
            reg0.2.__expand(0);
          }
          reg0.2.array[0] = reg0.3;
          // getScene@3101
          // closure : <none>@20252
          // startCapture@3187
          reg0.3.interactive.getScene().startCapture((ecap: other, _: hxd.Event) -> {
            switch (reg1.kind.constructorIndex) {
              case 1:
                // getScene@3101
                // stopCapture@3188
                ecap.3.interactive.getScene().stopCapture();
                // update@15168
                ecap.0.editor.history.update();
              case 2:
                if (ecap.2.length <= 0) {
                }
                if (ecap.2.array[0] != ecap.3) {
                  if (ecap.2.length <= 0) {
                  }
                  // getChildIndex@3138
                  // addChildAt@8323
                  ecap.0.decalsList.addChildAt(ecap.3, ecap.0.decalsList.getChildIndex(ecap.2.array[0]));
                  if (ecap.2.length <= 0) {
                    // __expand@84
                    ecap.2.__expand(0);
                  }
                  ecap.2.array[0] = ecap.3;
                  // rebuildDecalsIndexes@15360
                  ecap.0.rebuildDecalsIndexes();
                  if (ecap.1.length <= 0) {
                    // __expand@84
                    ecap.1.__expand(0);
                  }
                  ecap.1.array[0] = true;
                }
            }
          }, null, null);
        };
        // addChild@3103
        this.decalsList.addChild(e);
      }
    } else {
      // getFilteredItems@15366
      // setItems@15520
      this.filteredView.setItems(reg1.getFilteredItems());
    }
  }

  function insertDecalToLayer(index: ui.input.editor.Decal, _: Int) {
    // getChildAt@3137
    var e = this.decalsList.getChildAt(decal.layerIndex + 1);
    // addChildAt@8323
    this.decalsList.addChildAt(e, index + 1);
    // rebuildDecalsIndexes@15360
    this.rebuildDecalsIndexes();
  }

  function rebuildDecalsIndexes() {
    var index = 0;
    while (this.decalsList.children.length > 0) {
      var i = 0;
      i++;
      // getChildAt@3137
      // check@14
      if (ui.win.editor.comp.$DecalElt.check(this.decalsList.getChildAt(i))) {
        var d = this.decalsList.getChildAt(i);
      }
      d = null;
      if (d != null) {
      }
      if (d.index == -1) {
        continue;
      }
      if (this.decals.length <= d.index) {
      }
      reg8++;
      // set_layerIndex@15061
    }
    this.editor.modified = true;
  }

  function dragItem(_: st.ItemBase) {
    if (this.currDrag == null) {
      var w = 24;
      var icon = new ui.comp.ItemIcon@2231(it, ui.$BaseUI.current.s2d);
      this.currDrag = Item(it, icon);
    }
    // updateDrag@15364
    this.updateDrag();
  }

  function dragDecal(decalIndex: <none>, e: Int, _: ui.win.editor.comp.DecalElt) {
    if (this.currDrag == null) {
      var w = 24;
      var bmp = new h2d.Bitmap@1107(e.icon.tile, ui.$BaseUI.current.s2d);
      // scaleToSize@8471
      bmp.tile.scaleToSize(w, w);
      bmp.tile.dx = w;
      this.currDrag = Decal(packId, decalIndex, bmp);
    }
    // updateDrag@15364
    this.updateDrag();
  }

  function stopDrag(_: other) {
    if (sync == null) {
    }
    if (this.currDrag == null) {
      return;
    }
    switch (this.currDrag.constructorIndex) {
      case 0:
        var icon = this.currDrag.1;
        if (icon != null) {
          if (icon.parent != null) {
            icon.parent.visible(icon);
          }
        }
      case 1:
        var bmp = this.currDrag.2;
        if (bmp != null) {
          if (bmp.parent != null) {
            bmp.parent.visible(bmp);
          }
        }
    }
    this.currDrag = null;
    if (true) {
      // syncMode@15322
      this.syncMode();
    }
  }

  function updateDrag() {
    if (this.currDrag == null) {
      return;
    }
    switch (this.currDrag.constructorIndex) {
      case 0:
        var item = this.currDrag.0;
        var icon = this.currDrag.1;
        if (icon != null) {
        }
        if (this.displayKind == [unknown enum variant]) {
          return;
        }
        if (this.editor.draggedModule != null) {
        }
        if (this.editor.overPiece != null) {
          // getModuleSlot@15328
          var e = this.getModuleSlot(this.editor.overPiece);
          if (e != null) {
            // hasItem@15725
            if (!e.hasItem(item)) {
              // getKind@6667
              if (item.getKind() == null) {
              } else {
                // getCache@17608
              }
              // setItem@15723
              e.setItem(getCache(item.getKind()));
              // hideItem@15724
              e.hideItem(false);
              // set_visible@3102
              // get_game@8357
              // playSfx@13683
            }
          }
        } else {
          // set_visible@3102
          // get_mouseX@3177
          icon.posChanged = true;
          icon.x = ui.$BaseUI.current.s2d.get_mouseX();
          // get_mouseY@3178
          icon.posChanged = true;
          icon.y = ui.$BaseUI.current.s2d.get_mouseY();
        }
        // isMouseOverLeftContent@15365
        if (!this.isMouseOverLeftContent()) {
          // isType@6650
          if (item.isType("ShipModule")) {
            // dragModule@14886
            this.editor.dragModule(item);
            while (this.moduleSlots.length > 0) {
              if (this.moduleSlots.length <= 0) {
                e = null;
              }
              e = this.moduleSlots.array[0];
              0++;
              // set_visible@3102
            }
          } else {
            // createAndDragPiece@14887
            // get_game@8357
            // playSfx@13683
            // stopDrag@15363
            this.stopDrag(null);
          }
        }
      case 1:
        var packId = this.currDrag.0;
        var decalIndex = this.currDrag.1;
        var bmp = this.currDrag.2;
        if (bmp == null) {
          return;
        }
        // get_mouseX@3177
        bmp.posChanged = true;
        bmp.x = ui.$BaseUI.current.s2d.get_mouseX();
        // get_mouseY@3178
        bmp.posChanged = true;
        bmp.y = ui.$BaseUI.current.s2d.get_mouseY();
        // isMouseOverLeftContent@15365
        if (!this.isMouseOverLeftContent()) {
          // createAndDragDecal@14888
          // stopDrag@15363
          this.stopDrag(false);
        }
    }
  }

  function isMouseOverLeftContent(): Bool {
    // getBounds@3089
    // get_mouseX@3177
    // get_mouseY@3178
    return false;
  }

  function getFilteredItems(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    var elements = <none>(alloc_array([missing expr], 0));
    if (this.editor.editMode == [unknown enum variant]) {
      if (this.displayKind == [unknown enum variant]) {
        // thrown@23
        throw thrown("TO REMOVE")
      }
    }
    var items = if (this.displayKind == [unknown enum variant]) {
      // getShipItems@15367
      this.getShipItems();
    } else {
      // getItems@15368
      this.getItems();
    };
    var item = new haxe.iterators.ArrayIterator@8845(items);
    while (item.hasNext()) {
      item = item.next();
      // push@64
    }
    return elements;
  }

  function getShipItems(): hl.types.ArrayObj {
    var items = _hx_new();
    // getPieces@14867
    // iterator@2584
    var p = this.editor.getPieces(null).iterator();
    while (p.hasNext()) {
      p = p.next();
      if (p.module != null) {
        // getInfo@6670
        // get_type@1433
        // isTypeEditable@15370
        if (this.isTypeEditable(get_type(p.module.getInfo()))) {
          // add@20254
          add(items, p.module, null);
        }
      }
      // get_inf@14944
      // get_type@1433
      // isTypeMatching@14417
      if (!isTypeMatching(get_type(p.get_inf()), "ShipElement")) {
        continue;
      }
      // get_inf@14944
      // get_type@1433
      // isTypeEditable@15370
      if (!this.isTypeEditable(get_type(p.get_inf()))) {
        continue;
      }
      if (this.editor.editMode == [unknown enum variant]) {
        // canCustomColor@14992
        if (!p.canCustomColor()) {
          continue;
        }
      }
      // add@20254
      add(items, p.item, null);
    }
    return items;
  }

  function getItems(): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    while (this.editionStorage.getContent().length > 0) {
      if (this.editionStorage.getContent().length <= 0) {
      }
      0++;
      // getInfo@6670
      // get_type@1433
      // isTypeMatching@14417
      if (!isTypeMatching(get_type(this.editionStorage.getContent().array[0].it.getInfo()), "ShipElement")) {
      }
      // get_type@1433
      // isTypeEditable@15370
      if (!this.isTypeEditable(get_type(this.editionStorage.getContent().array[0].it.getInfo()))) {
      }
      if (this.editionStorage.getContent().array[0].it.getInfo().visual.model == null) {
        if (this.editionStorage.getContent().array[0].it.getInfo().visual.variants != null) {
        }
        if (this.editionStorage.getContent().array[0].it.getInfo().visual.variants.length == 0) {
        }
      }
      if (true) {
        // push@64
      }
    }
    var items = <none>(alloc_array([missing expr], 0));
    // get_game@8357
    // getCustos@11425
    var custos = reg1.get_game().me.progress.getCustos(4);
    while (custos.length > 0) {
      if (custos.length <= 0) {
        var c = null;
      }
      c = custos.array[0];
      0++;
      // get_item@2136
      if (get_item(c) == null) {
        continue;
      }
      // get_item@2136
      // get_type@1433
      // isTypeEditable@15370
      if (!reg1.isTypeEditable(get_type(get_item(c)))) {
        continue;
      }
      if (c.item == null) {
        var item = null;
      }
      // getCache@17608
      item = getCache(c.item);
      // add@20254
      add(items, item, null);
    }
    return items;
  }

  function getItemsCountText(_: other): <none> {
    var count = 0;
    // alloc_array@333
    // <none>@334
    while (this.editionStorage.getContent().length > 0) {
      if (this.editionStorage.getContent().length <= 0) {
      }
      0++;
      // closure capture
      <construct0>().0 = t;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@20255
      if ((item: other, _: st.ItemAmount) -> {
        // getInfo@6670
        var inf = reg1.it.getInfo();
        // get_type@1433
        // isTypeMatching@14417
        if (!isTypeMatching(get_type(inf), "ShipElement")) {
          return false;
        }
        if (item.0 == [unknown enum variant]) {
          // get_type@1433
          // isToolPartType@14853
          if (!item.1.editor.isToolPartType(get_type(inf))) {
            return false;
          }
        }
        if (item.0 != [unknown enum variant]) {
          // get_type@1433
          // isToolPartType@14853
          if (item.1.editor.isToolPartType(get_type(inf))) {
            return false;
          }
        }
        if (inf.visual.model == null) {
          if (inf.visual.variants != null) {
          }
          if (inf.visual.variants.length == 0) {
            return false;
          }
        }
        return true;
      }(this.editionStorage.getContent().array[0])) {
        // push@64
      }
    }
    var list = <none>(alloc_array([missing expr], 0));
    while (list.length > 0) {
      if (list.length <= 0) {
        var it = null;
      }
      it = list.array[0];
      0++;
      count = count + it.count;
    }
    if (count > 0) {
      // itos@24
      // __alloc__@16
      // __add__@21
      // __add__@21
      return " [" + count + "]";
    }
    return "";
  }

  function isTypeEditable(_: other): Bool {
    // isTypeEditable@14852
    return this.editor.isTypeEditable(k);
  }

  function isTextEditing(): Bool {
    // get_game@8357
    if (null == null) {
    } else {
      // closure : <none>@20256
    }
    // getWindow@13701
    if (this.get_game().ui.getWindow(ui.win.$InputTextPopup, null.<none>) == null) {
      if (this.filteredView.nameFilter != null) {
        // hasFocus@12345
      }
    }
    if (!true) {
      if (this.decalSelection != null) {
        // hasFocus@15449
      }
    }
    if (!true) {
      if (this.singleSelection != null) {
        // hasFocus@15449
      }
    }
    if (!true) {
      if (this.groupSelection != null) {
        // hasFocus@15449
      }
    }
    if (!true) {
      if (this.customSelection != null) {
        // hasFocus@15449
        return this.customSelection.hasFocus();
      }
      return null;
    }
    return true;
  }

  function editShipName() {
    var range = $Const.NameLength;
    // get_game@8357
    // closure capture
    <construct0>().0 = range;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@20257
    // getName@15279
    // ask@13691
    ask(this.get_game().ui, "RenameShipDlg", (name: other, _: <none>) -> {
      // isValidName@20258
      if (!isValidName(reg1, name.0)) {
        // get_game@8357
        // notify@6924
        notify(name.1.get_game().me, "Ship", "InvalidName", null, null);
        return;
      }
      // get_game@8357
      // closure capture
      <construct0>().0 = reg1;
      // closure capture
      <construct0>().1 = name.1;
      // closure : <none>@20259
      // checkPurity@12852
      name.1.get_game().state.checkPurity(reg1, (check: other, _: other) -> {
        if (!reg1.isPure) {
          // get_game@8357
          // notify@6924
          notify(check.1.get_game().me, "Ship", "InvalidName", null, null);
        } else {
          check.1.editor.model.customName = check.0;
          // htmlEscape@16268
          // set_text@8414
          // onModelChanged@14861
          check.1.editor.onModelChanged();
        }
      });
    }, null, null, {inputText: this.editor.model.getName(true), maxLen: range.max});
  }

  function setDebugMode(_: Int) {
    // set_text@8414
    switch (mode) {
      case 1:
      case 2:
    }
    // __add__@21
    // set_text@8414
  }

  function showHistory() {}

  function newPicker(x: other, y: other, leftAlign: other, _: other): ui.win.ColorPicker {
    if (x == null) {
    }
    if (y == null) {
    }
    if (leftAlign == null) {
    }
    // clearPicker@15376
    this.clearPicker();
    this.picker = new ui.win.ColorPicker@2903(color);
    // closure capture
    <construct0>().0 = 0;
    // closure capture
    <construct0>().1 = 0;
    // closure capture
    <construct0>().2 = false;
    // closure capture
    <construct0>().3 = this;
    // closure : <none>@20260
    this.picker.onAfterReflow = (_: other) -> {
      if (reg0.2) {
      }
      var px = reg0.0 - 0;
      var py = reg0.1;
      // setAttribute@3808
      // setAttribute@3808
    };
    return this.picker;
  }

  function clearPicker() {
    if (this.picker != null) {
      // isRemoved@10248
      if (!this.picker.isRemoved()) {
        // isOver@3765
        if (!this.picker.interactive.isOver()) {
          this.picker.onCancel();
          // syncColors@15327
          this.syncColors(null);
          if (this.picker != null) {
            if (this.picker.parent != null) {
              this.picker.parent.visible(this.picker);
            }
          }
          this.picker = null;
        }
      }
    }
  }
}

class ui.win.editor.$DragKind extends hl.Enum {

  dynamic function Decal(_: Int, _: h2d.Bitmap): other {
    return Decal(reg0, reg1, reg2);
  }

  dynamic function Item(_: ui.comp.ItemIcon): other {
    return Item(reg0, reg1);
  }
}

class ui.win.editor.$ShipEditor extends hl.Class {
  var ref: domkit.CompShipEditor;

  dynamic function __constructor__(_: ui.input.editor.EditorController) {
    if (this.onRebuild == null) {
      // closure : onRebuild@15314
      this.onRebuild = this.onRebuild;
    }
    this.isValid = true;
    // alloc_array@333
    // <none>@334
    this.decals = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.selectedCategory = <none>(alloc_array([missing expr], 0));
    // alloc_array@333
    // <none>@334
    this.moduleSlots = <none>(alloc_array([missing expr], 0));
    this.displayKind = [unknown enum variant];
    this.lastClick = 0;
    this.editor = editor;
    // __constructor__@10257
    __constructor__(this);
    // from@19646
    // from@19646
    // from@19646
    // from@19646
    // from@19646
    // from@19646
    this.showUI = this.showUI || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]) || from([unknown enum variant]);
    // from@19646
    this.showUI = this.showUI || from([unknown enum variant]);
  }

  dynamic function updateSkills(skillEditor: ui.comp.SkillsEditor, context: other) {
    // getSkillsForContext@20187
    var availableSkills = getSkillsForContext(model, context);
    // getPreset@20188
    var skillPreset = getPreset(model, context);
    // removeUnavailableSkills@20189
    removeUnavailableSkills(skillPreset, availableSkills);
    // setSkillPreset@15303
    model.setSkillPreset(skillPreset, context);
    // toData@15295
    var datModel = model.toData();
    if (model == null) {
    } else {
      if (model. == null) {
      }
    }
    // setup@15387
    skillEditor.setup(availableSkills, skillPreset, new logic.UnitModules@1029(datModel, model));
  }
}

static function <none>(_: other) {
  // set_selectedGroup@14827
  // selectPiece@14829
  reg0.1.editor.selectPiece(reg0.0, null);
}

static function <none>(_: hl.types.ArrayObj) {
  if (reg0.length <= 0) {
    // __expand@84
    reg0.__expand(0);
  }
  reg0.array[0] = true;
}

static function <none>(_: hl.types.ArrayObj) {
  if (reg0.length <= 0) {
    // __expand@84
    reg0.__expand(0);
  }
  reg0.array[0] = false;
}

static function <none>(_: other) {
  if (reg0.3.length <= 0) {
  }
  if (reg0.3.array[0]) {
    if (reg0.1 != null) {
      // setModuleSlot@14874
      reg0.2.editor.setModuleSlot(reg0.0, null);
      // dragItem@15361
      reg0.2.dragItem(reg0.1);
    }
  }
}

static function <none>(_: ui.win.editor.ShipEditor) {}

static function <none>(_: ui.win.editor.ShipEditor) {}

static function <none>(_: ui.win.editor.ShipEditor) {
  // get_combat@15384
  // copy@78
  reg0.editor.model.combatSkills = reg0.skillContent.get_combat().presetSetup.copy();
}

static function <none>(eid: ui.win.editor.ShipEditor, skill: Int, b: <none>, done: Bool, _: Function) {
  // setItemSkillEnabled@15283
  eid.editor.model.setItemSkillEnabled(skill, b, done);
  reg4();
}

static function <none>(_: ui.win.editor.ShipEditor) {
  // get_exploration@15383
  // copy@78
  reg0.editor.model.explorationSkills = reg0.skillContent.get_exploration().presetSetup.copy();
}

static function <none>(eid: ui.win.editor.ShipEditor, skill: Int, b: <none>, done: Bool, _: Function) {
  // setItemSkillEnabled@15283
  eid.editor.model.setItemSkillEnabled(skill, b, done);
  reg4();
}

static function <none>(s: ent.Building, _: ent.Ship): Bool {
  if (reg1.status.constructorIndex == 1) {
    var b = reg1.status.0;
    if (b == s) {
    }
    return false;
  }
  return false;
}

static function <none>(_: Function, _: ent.Entity): Bool {
  return reg0(reg1);
}

static function <none>(_: other) {
  // setEditMode@15320
  reg0.1.setEditMode(reg0.0);
}

static function <none>(_: other) {
  // setEditMode@15320
  reg0.1.setEditMode(reg0.0);
}

static function <none>(_: other) {
  // setEditMode@15320
  reg0.1.setEditMode(reg0.0);
}

static function <none>(_: other) {
  // setDisplayMode@15321
  reg0.1.setDisplayMode(reg0.0);
}

static function <none>(_: other) {
  // setDisplayMode@15321
  reg0.1.setDisplayMode(reg0.0);
}

static function <none>(_: other) {
  // setDisplayMode@15321
  reg0.1.setDisplayMode(reg0.0);
}

static function <none>(b: Bool) {
  ui.input.editor.$EditorController.SNAPPING = b;
}

static function <none>(b: Bool) {
  ui.input.editor.$EditorController.COLLIDE_RECAL = b;
}

static function <none>(_: ui.win.editor.ShipEditor) {
  // exportFBX@14838
  reg0.editor.exportFBX(reg0.inputExportFbx.text);
}

static function <none>(_: other): h2d.Object {
  // alloc_array@333
  // <none>@334
  // getPieces@14867
  // iterator@2584
  var p = reg0.0.editor.getPieces(null).iterator();
  while (p.hasNext()) {
    p = p.next();
    // push@64
  }
  // checkValidPos@14881
  reg0.0.editor.checkValidPos(<none>(alloc_array([missing expr], 0)), null);
  // syncErrors@14862
  reg0.0.editor.syncErrors();
  // hasItems@15319
  var hasEnoughItems = reg0.0.hasItems();
  if (reg0.0.editor.currErrors.length == 0) {
    if (hasEnoughItems) {
      return reg0.1();
    }
  }
  // get@532
  var inf = $Data.skill.byId.get("StationEditShip");
  var tip = new ui.comp.tip.TitleTip@2945([missing expr], $Texts.ship_editor_invalid_ship_title, $Data.skill.byId.get("StationEditShip").desc, null);
  while (reg0.0.editor.currErrors.length > 0) {
    if (reg0.0.editor.currErrors.length <= 0) {
      var e = null;
    }
    e = reg0.0.editor.currErrors.array[0];
    0++;
    tip = new ui.comp.tip.TitleTip@2945(e);
  }
  if (!hasEnoughItems) {
    // addError@14181
    tip.addError(InvalidAction("StationEditShip", "MissingItems", null));
  }
  return tip;
}

static function <none>(prevElementTip: ui.win.editor.ShipEditor, _: Function): Function {
  // closure capture
  <construct0>().0 = prevElementTip;
  // closure capture
  <construct0>().1 = reg1;
  // closure : <none>@20214
  return (_: other) -> {
    // alloc_array@333
    // <none>@334
    // getPieces@14867
    // iterator@2584
    var p = reg0.0.editor.getPieces(null).iterator();
    while (p.hasNext()) {
      p = p.next();
      // push@64
    }
    // checkValidPos@14881
    reg0.0.editor.checkValidPos(<none>(alloc_array([missing expr], 0)), null);
    // syncErrors@14862
    reg0.0.editor.syncErrors();
    // hasItems@15319
    var hasEnoughItems = reg0.0.hasItems();
    if (reg0.0.editor.currErrors.length == 0) {
      if (hasEnoughItems) {
        return reg0.1();
      }
    }
    // get@532
    var inf = $Data.skill.byId.get("StationEditShip");
    var tip = new ui.comp.tip.TitleTip@2945([missing expr], $Texts.ship_editor_invalid_ship_title, $Data.skill.byId.get("StationEditShip").desc, null);
    while (reg0.0.editor.currErrors.length > 0) {
      if (reg0.0.editor.currErrors.length <= 0) {
        var e = null;
      }
      e = reg0.0.editor.currErrors.array[0];
      0++;
      tip = new ui.comp.tip.TitleTip@2945(e);
    }
    if (!hasEnoughItems) {
      // addError@14181
      tip.addError(InvalidAction("StationEditShip", "MissingItems", null));
    }
    return tip;
  };
}

static function <none>(_: ui.win.editor.ShipEditor): Bool {
  return reg0.editor.wasModified;
}

static function <none>(_: ui.win.editor.ShipEditor) {
  reg0.editor.displayInvalid = reg0.allowEditParts;
}

static function <none>(_: ui.win.editor.ShipEditor) {
  reg0.editor.displayInvalid = false;
}

static function <none>(cat: ui.win.editor.ShipEditor, _: other) {
  // syncCategory@15318
  cat.syncCategory();
}

static function <none>(_: Function, _: Dynamic) {
  reg0(reg1);
}

static function <none>(_: other) {
  // dragDecal@15362
  reg0.3.dragDecal(reg0.0, reg0.1, reg0.2);
}

static function <none>(_: ui.win.editor.ShipEditor) {
  // stopDrag@15363
  reg0.stopDrag(false);
}

static function <none>(ship: ui.win.editor.ShipEditor, _: ent.Ship) {
  ship.editor.model.ship = reg1;
  if (reg1 != null) {
  }
  // onShipValidationResponse@15344
  ship.onShipValidationResponse(false);
}

static function <none>(success: ui.win.editor.ShipEditor, _: Bool) {
  if (reg1) {
    success.editor.onRefreshShip(null);
    // dispose@14908
    success.editor.dispose(false);
  }
}

static function <none>(_: other) {
  if (reg0.1.length <= 0) {
  }
  if (reg0.1.array[0]) {
    if (reg0.1.length <= 0) {
      // __expand@84
      reg0.1.__expand(0);
    }
    reg0.1.array[0] = false;
    return;
  }
  // focusOnDecal@14904
  reg0.0.editor.focusOnDecal(reg0.2);
  if (reg0.0.currDecal != reg0.2) {
    // set_selectedGroup@14827
    // set_selectedDecal@14826
  }
}

static function <none>(_: other) {
  if (reg0.0.length <= 0) {
    // __expand@84
    reg0.0.__expand(0);
  }
  reg0.0.array[0] = reg0.1;
}

static function <none>(ecap: other, _: hxd.Event) {
  switch (reg1.kind.constructorIndex) {
    case 1:
      // getScene@3101
      // stopCapture@3188
      ecap.3.interactive.getScene().stopCapture();
      // update@15168
      ecap.0.editor.history.update();
    case 2:
      if (ecap.2.length <= 0) {
      }
      if (ecap.2.array[0] != ecap.3) {
        if (ecap.2.length <= 0) {
        }
        // getChildIndex@3138
        // addChildAt@8323
        ecap.0.decalsList.addChildAt(ecap.3, ecap.0.decalsList.getChildIndex(ecap.2.array[0]));
        if (ecap.2.length <= 0) {
          // __expand@84
          ecap.2.__expand(0);
        }
        ecap.2.array[0] = ecap.3;
        // rebuildDecalsIndexes@15360
        ecap.0.rebuildDecalsIndexes();
        if (ecap.1.length <= 0) {
          // __expand@84
          ecap.1.__expand(0);
        }
        ecap.1.array[0] = true;
      }
  }
}

static function <none>(_: other) {
  if (reg0.2.length <= 0) {
    // __expand@84
    reg0.2.__expand(0);
  }
  reg0.2.array[0] = reg0.3;
  // getScene@3101
  // closure : <none>@20252
  // startCapture@3187
  reg0.3.interactive.getScene().startCapture((ecap: other, _: hxd.Event) -> {
    switch (reg1.kind.constructorIndex) {
      case 1:
        // getScene@3101
        // stopCapture@3188
        ecap.3.interactive.getScene().stopCapture();
        // update@15168
        ecap.0.editor.history.update();
      case 2:
        if (ecap.2.length <= 0) {
        }
        if (ecap.2.array[0] != ecap.3) {
          if (ecap.2.length <= 0) {
          }
          // getChildIndex@3138
          // addChildAt@8323
          ecap.0.decalsList.addChildAt(ecap.3, ecap.0.decalsList.getChildIndex(ecap.2.array[0]));
          if (ecap.2.length <= 0) {
            // __expand@84
            ecap.2.__expand(0);
          }
          ecap.2.array[0] = ecap.3;
          // rebuildDecalsIndexes@15360
          ecap.0.rebuildDecalsIndexes();
          if (ecap.1.length <= 0) {
            // __expand@84
            ecap.1.__expand(0);
          }
          ecap.1.array[0] = true;
        }
    }
  }, null, null);
}

static function <none>(item: other, _: st.ItemAmount): Bool {
  // getInfo@6670
  var inf = reg1.it.getInfo();
  // get_type@1433
  // isTypeMatching@14417
  if (!isTypeMatching(get_type(inf), "ShipElement")) {
    return false;
  }
  if (item.0 == [unknown enum variant]) {
    // get_type@1433
    // isToolPartType@14853
    if (!item.1.editor.isToolPartType(get_type(inf))) {
      return false;
    }
  }
  if (item.0 != [unknown enum variant]) {
    // get_type@1433
    // isToolPartType@14853
    if (item.1.editor.isToolPartType(get_type(inf))) {
      return false;
    }
  }
  if (inf.visual.model == null) {
    if (inf.visual.variants != null) {
    }
    if (inf.visual.variants.length == 0) {
      return false;
    }
  }
  return true;
}

static function <none>(_: Function, _: ui.Window): Bool {
  return reg0(reg1);
}

static function <none>(check: other, _: other) {
  if (!reg1.isPure) {
    // get_game@8357
    // notify@6924
    notify(check.1.get_game().me, "Ship", "InvalidName", null, null);
  } else {
    check.1.editor.model.customName = check.0;
    // htmlEscape@16268
    // set_text@8414
    // onModelChanged@14861
    check.1.editor.onModelChanged();
  }
}

static function <none>(name: other, _: <none>) {
  // isValidName@20258
  if (!isValidName(reg1, name.0)) {
    // get_game@8357
    // notify@6924
    notify(name.1.get_game().me, "Ship", "InvalidName", null, null);
    return;
  }
  // get_game@8357
  // closure capture
  <construct0>().0 = reg1;
  // closure capture
  <construct0>().1 = name.1;
  // closure : <none>@20259
  // checkPurity@12852
  name.1.get_game().state.checkPurity(reg1, (check: other, _: other) -> {
    if (!reg1.isPure) {
      // get_game@8357
      // notify@6924
      notify(check.1.get_game().me, "Ship", "InvalidName", null, null);
    } else {
      check.1.editor.model.customName = check.0;
      // htmlEscape@16268
      // set_text@8414
      // onModelChanged@14861
      check.1.editor.onModelChanged();
    }
  });
}

static function <none>(_: other) {
  if (reg0.2) {
  }
  var px = reg0.0 - 0;
  var py = reg0.1;
  // setAttribute@3808
  // setAttribute@3808
}

