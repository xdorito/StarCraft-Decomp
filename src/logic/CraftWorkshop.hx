// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class logic.$CraftWorkshop extends hl.Class {

  dynamic function __constructor__(element: <none>, storageElement: ent.Element, _: ent.Element) {
    if (this.onCraftFinished == null) {
      // closure : onCraftFinished@21620
      this.onCraftFinished = this.onCraftFinished;
    }
    if (this.onCraftError == null) {
      // closure : onCraftError@21621
      this.onCraftError = this.onCraftError;
    }
    if (this.onLocationStorageRetrieved == null) {
      // closure : onLocationStorageRetrieved@21622
      this.onLocationStorageRetrieved = this.onLocationStorageRetrieved;
    }
    this.kind = kind;
    this.element = element;
    this.storageElement = storageElement;
    // retrieveLocationStorage@21619
    this.retrieveLocationStorage();
  }
}

class logic.CraftWorkshop extends lib.GameAccess {
  var kind: <none>;
  var element: ent.Element;
  var storageElement: ent.Element;
  var currentCraft: <none>;
  var lastCraft: <none>;
  var locationStorage: st.Storage;
  var craftEndTime: Float;
  var startCraftTime: Float;

  dynamic function onCraftError(_: <none>) {}

  dynamic function onCraftFinished(_: <none>) {}

  dynamic function onLocationStorageRetrieved(_: st.Storage) {}

  static function __constructor__(kind: logic.CraftWorkshop, element: <none>, storageElement: ent.Element, _: ent.Element) {
    if (this.onCraftFinished == null) {
      // closure : onCraftFinished@21620
      this.onCraftFinished = this.onCraftFinished;
    }
    if (this.onCraftError == null) {
      // closure : onCraftError@21621
      this.onCraftError = this.onCraftError;
    }
    if (this.onLocationStorageRetrieved == null) {
      // closure : onLocationStorageRetrieved@21622
      this.onLocationStorageRetrieved = this.onLocationStorageRetrieved;
    }
    this.kind = kind;
    this.element = element;
    this.storageElement = storageElement;
    // retrieveLocationStorage@21619
    this.retrieveLocationStorage();
  }

  function retrieveLocationStorage() {
    var b = this.element.parentState.<field93>();
    // isOfType@387
    if (isOfType(b, ent.b.$Station)) {
      this.onLocationStorageRetrieved(null);
      return;
    }
    var conf = b.<field100>();
    if (conf != null) {
      while (conf.length > 0) {
        if (conf.length <= 0) {
          var c = null;
        }
        c = conf.array[0];
        0++;
        if (c.allowInput == [unknown enum variant]) {
        }
        if (c.allowOutput != [unknown enum variant]) {
          this.locationStorage = c.s;
          this.onLocationStorageRetrieved(this.locationStorage);
          return;
        }
      }
    }
  }

  function get_availableStorage(): other {
    if (this.element.parentState == null) {
    } else {
      if (this.element.parentState. == null) {
      }
    }
    // getContent@7134
    var content = $Game._inst.me.storage.getContent();
    if (this.locationStorage != null) {
      // getContent@7134
      // concat@21685
      content = concat(content, this.locationStorage.getContent());
    }
    if (new st.Temporary@12344([unknown enum variant], this.element.parentState) == null) {
    } else {
      if (new st.Temporary@12344([unknown enum variant], this.element.parentState). == null) {
        new st.Temporary@12344([unknown enum variant], this.element.parentState). = new st.Temporary@12344([unknown enum variant], this.element.parentState);
      }
    }
    // storeAll@22109
    if (new st.Temporary@12344([unknown enum variant], this.element.parentState) == null) {
    } else {
      if (new st.Temporary@12344([unknown enum variant], this.element.parentState). == null) {
        new st.Temporary@12344([unknown enum variant], this.element.parentState). = new st.Temporary@12344([unknown enum variant], this.element.parentState);
      }
    }
    return new st.Temporary@12344([unknown enum variant], this.element.parentState);
  }

  function startCraft(_: <none>) {
    this.currentCraft = craftKind;
    this.lastCraft = craftKind;
    this.startCraftTime = $Game._inst.state.time;
    // get@532
    var craftInf = $Data.craft.byId.get(craftKind);
    // getManualTime@20628
    this.craftEndTime = this.startCraftTime + getManualTime(craftInf);
  }

  function cancelCraft() {
    this.currentCraft = null;
  }

  function isCrafting(): Bool {
    if (this.currentCraft != null) {
    }
    return false;
  }

  function update(_: Float) {
    if (this.currentCraft != null) {
      var craftFinished = this.currentCraft;
      // closure capture
      <construct0>().0 = craftFinished;
      // closure capture
      <construct0>().1 = this;
      // closure : <none>@37239
      // playerCraftFinished@9767
      this.element.playerCraftFinished(this.currentCraft, this.locationStorage, (b: other, _: Bool) -> {
        if (reg1) {
          b.1.onCraftFinished(b.0);
        } else {
          b.1.onCraftError(b.0);
        }
      });
      this.currentCraft = null;
    }
  }

  function getCraftProgress(): Float {
    if (this.currentCraft == null) {
      return 0;
    }
    // get@532
    var craftInf = $Data.craft.byId.get(this.currentCraft);
    // getManualTime@20628
    return 0;
    return 1;
    return $Game._inst.state.time - this.startCraftTime / getManualTime(craftInf);
  }
}

static function <none>(b: other, _: Bool) {
  if (reg1) {
    b.1.onCraftFinished(b.0);
  } else {
    b.1.onCraftError(b.0);
  }
}

