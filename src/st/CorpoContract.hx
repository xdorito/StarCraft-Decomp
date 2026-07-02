// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class st.$CorpoContract extends hl.Class {
  var CYCLE_LENGTH_HOURS: Int;
  var CYCLE_PHASE_HOURS: Int;
  var __clid: Int;

  dynamic function getCurrentCycle(): other {
    var cycleLengthTS = st.$CorpoContract.CYCLE_LENGTH_HOURS * 60 * 60 * 1000;
    var cyclePhaseTS = st.$CorpoContract.CYCLE_PHASE_HOURS * 60 * 60 * 1000;
    var refTS = gameState.worldTimeReference;
    var now = now();
    // getTime@418
    var nowTS = now.getTime();
    // math_floor@619
    var cycle = math_floor(nowTS - refTS - cyclePhaseTS / cycleLengthTS);
    var cycleEndTS = refTS + cycle + 1 * cycleLengthTS + cyclePhaseTS;
    return {endTimeStamp: cycleEndTS, index: cycle};
  }

  dynamic function __constructor__(parent: other, _: shiro.db.State) {
    // set_uid@20710
    // __constructor__@5334
    __constructor__(this, parent);
    // getClass@15771
    if (getClass(this) == st.$CorpoContract) {
      // afterNew@5092
      this.afterNew();
    }
  }

  dynamic function doSerialize(__this: st.CorpoContract) {
    // addInt64@5123
    __ctx.addInt64(__this.uid);
    // addInt@5121
    __ctx.addInt(__this.completionCount);
    // addInt@5121
    __ctx.addInt(__this.genCycle);
  }

  dynamic function doUnserialize(__this: st.CorpoContract) {
    // getInt64@362
    __ctx.inPos = __ctx.inPos + 8;
    var v1 = __ctx.input.getInt64(__ctx.inPos);
    // set_uid@20710
    // getInt@5133
    // set_completionCount@20737
    // getInt@5133
    // set_genCycle@20740
  }
}

class st.CorpoContract extends st.State {
  var uid: other;
  var completionCount: Int;
  var genCycle: Int;
  var inf: other;
  static var CYCLE_LENGTH_HOURS: Int;
  static var CYCLE_PHASE_HOURS: Int;
  static var __clid: Int;

  static function getCurrentCycle(gameState: st.GameState): other {
    var cycleLengthTS = st.$CorpoContract.CYCLE_LENGTH_HOURS * 60 * 60 * 1000;
    var cyclePhaseTS = st.$CorpoContract.CYCLE_PHASE_HOURS * 60 * 60 * 1000;
    var refTS = gameState.worldTimeReference;
    var now = now();
    // getTime@418
    var nowTS = now.getTime();
    // math_floor@619
    var cycle = math_floor(nowTS - refTS - cyclePhaseTS / cycleLengthTS);
    var cycleEndTS = refTS + cycle + 1 * cycleLengthTS + cyclePhaseTS;
    return {endTimeStamp: cycleEndTS, index: cycle};
  }

  static function __constructor__(uid: st.CorpoContract, parent: other, _: shiro.db.State) {
    // set_uid@20710
    // __constructor__@5334
    __constructor__(this, parent);
    // getClass@15771
    if (getClass(this) == st.$CorpoContract) {
      // afterNew@5092
      this.afterNew();
    }
  }

  static function doSerialize(__ctx: hxbit.Serializer, __this: st.CorpoContract) {
    // addInt64@5123
    __ctx.addInt64(__this.uid);
    // addInt@5121
    __ctx.addInt(__this.completionCount);
    // addInt@5121
    __ctx.addInt(__this.genCycle);
  }

  static function doUnserialize(__ctx: hxbit.Serializer, __this: st.CorpoContract) {
    // getInt64@362
    __ctx.inPos = __ctx.inPos + 8;
    var v1 = __ctx.input.getInt64(__ctx.inPos);
    // set_uid@20710
    // getInt@5133
    // set_completionCount@20737
    // getInt@5133
    // set_genCycle@20740
  }

  function get_who(): ent.Element {
    return this.parentState;
  }

  function set_uid(_: other): other {
    if (k == 0) {
    } else {
      // get@1754
    }
    this.inf = get(k);
    if (this.uid != k) {
      // networkSetBit@5031
      this.networkSetBit(1);
    }
    this.uid = k;
    return k;
  }

  function hasFlag(_: Int): other {
    if (this.inf.props != null) {
    }
    if (null != null) {
      if (null && 1 << f != 0) {
      }
      return false;
    }
    return null;
  }

  function get_isTutorial(): Bool {
    // hasFlag@20711
    return this.hasFlag(0);
  }

  function get_isCompetitive(): Bool {
    // hasFlag@20711
    return this.hasFlag(1);
  }

  function getMaxCompletionCount(): Int {
    if (this.inf.props != null) {
    }
    if (null != null) {
      return null;
    }
    return 1;
  }

  function getCompletionCount(_: st.Corpo): Int {
    // get_isCompetitive@20713
    if (this.get_isCompetitive()) {
      return this.completionCount;
    }
    if (corpo != null) {
      // getContractCompletionCount@6734
      return corpo.getContractCompletionCount(this);
    }
    return 0;
  }

  function getRemainingTime(_: st.CorpoContractStatus): Float {
    if (this.inf.duration == 0) {
      return 1000000000;
    }
    // get_value@15807
    switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
      case 0:
      case 1:
    }
    // getCurrentCycle@20751
    var currentCycle = getCurrentCycle(get_value(st.$State.CURRENT_MODE).0.state);
    // getTime@418
    var nowTS = now().getTime();
    var expirationTimeTS = currentCycle.endTimeStamp;
    if (cur == null) {
      return expirationTimeTS - nowTS / 1000;
      return this.inf.duration * 3600;
    }
    if (cur.startCycle != currentCycle.index) {
      return 0;
    }
    var startTimeTS = cur.startTime;
    var durationTS = this.inf.duration * 60 * 60 * 1000;
    return expirationTimeTS - nowTS / 1000;
  }

  function isExpired(_: st.CorpoContractStatus): Bool {
    // getRemainingTime@20716
    return false;
  }

  function isOverCompletionLimit(_: st.Corpo): Bool {
    // getMaxCompletionCount@20714
    var max = this.getMaxCompletionCount();
    if (max <= 0) {
      return false;
    }
    // getCompletionCount@20715
    var cc = this.getCompletionCount(corpo);
    if (max <= cc) {
    }
    return false;
  }

  function getItems(): hl.types.ArrayObj {
    return this.inf.items;
  }

  function networkAllow(prop: Int, client: Int, _: other): Bool {
    if (mode == 1) {
      return this.parentState.(mode, -1, client);
    }
    // networkAllow@5006
    return this.networkAllow(mode, prop, client);
  }

  function onRemove() {
    // onRemove@5075
    this.onRemove();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      } else {
        // thrown@23
        throw thrown("Can't access server on client")
      }
      // closure : <none>@41651
      // iterStates@12691
      get_value(st.$State.CURRENT_MODE).0.iterStates(this.<none>);
    }
  }

  function addContract(_: st.Corpo): Bool {
    var count = 0;
    // getPlayer@5073
    var player = this.getPlayer();
    // get_isTutorial@20712
    if (!this.get_isTutorial()) {
      // hasRight@6717
      if (!hasRight(corpo, player, "CorpoCanAcceptContract", null, null)) {
        // notify@6924
        notify(player, "Corpo", "CantAcceptContract", null, null);
        return false;
      }
    }
    // getMaxContractLevel@6729
    if (this.inf.level > corpo.getMaxContractLevel(player)) {
      return false;
    }
    // get_isTutorial@20712
    if (this.get_isTutorial()) {
      // contains@108
      if (player.progress.completedTutorialContracts.array.contains(this.uid)) {
        return false;
      }
    }
    // getMaxCompletionCount@20714
    var maxCompletions = this.getMaxCompletionCount();
    // getCompletionCount@20715
    var completionCount = this.getCompletionCount(corpo);
    if (maxCompletions <= completionCount) {
      return false;
    }
    // isExpired@20717
    if (this.isExpired(null)) {
      return false;
    }
    // get_value@15807
    switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
      case 0:
      case 1:
    }
    // getCurrentCycle@20751
    var cycle = getCurrentCycle(get_value(st.$State.CURRENT_MODE).0.state);
    if (corpo.activeContracts == null) {
    }
    while (corpo.activeContracts.array.length > 0) {
      reg22++;
      if (corpo.activeContracts.array.length <= 0) {
        var act = null;
      }
      act = corpo.activeContracts.array.array[0];
      if (act.contract == this) {
        // get_isTutorial@20712
        if (this.get_isTutorial()) {
          if (act.acceptedBy != player) {
            continue;
          }
        }
        if (act.startCycle != cycle.index) {
          continue;
        }
        return false;
      }
      // get_isTutorial@20712
      if (!act.contract.get_isTutorial()) {
        count++;
      }
    }
    // get_isTutorial@20712
    if (!this.get_isTutorial()) {
      // getMaxContracts@6728
      if (corpo.getMaxContracts() <= count) {
        // notify@6924
        notify(player, "Corpo", "TooManyContracts", null, null);
        return false;
      }
    }
    if (new st.CorpoContractStatus@13025(this, player, [missing expr], cycle.index) != null) {
      if (corpo.activeContracts == null) {
      } else {
        if (corpo.activeContracts. == null) {
        }
      }
    }
    // push@64
    if (corpo.activeContracts.obj != null) {
    }
    return true;
  }

  function removeContract__impl(contractStartCycle: st.Corpo, __return: Int, _: Function) {
    // getPlayer@5073
    var player = this.getPlayer();
    // get_isTutorial@20712
    if (!this.get_isTutorial()) {
      // hasRight@6717
      if (!hasRight(corpo, player, "CorpoCanAcceptContract", null, null)) {
        // notify@6924
        notify(player, "Corpo", "CantAcceptContract", null, null);
        __return(false);
        return;
      }
    }
    // getContractStatus@6730
    var status = corpo.getContractStatus(this, contractStartCycle, player);
    if (status == null) {
      __return(false);
      return;
    }
    // closure capture
    <construct0>().0 = corpo;
    // closure capture
    <construct0>().1 = status;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@41653
    // closure : <none>@41654
    // transaction@5082
    corpo.transaction((_: other) -> {
      while (reg0.0.activeContracts.array.length > 0) {
        reg7--;
        if (reg0.0.activeContracts.array.length <= reg7) {
        }
        if (reg0.0.activeContracts.array.array[reg7].uid == reg0.1.uid) {
          // remove@74
          if (reg0.0.activeContracts.array.remove(reg0.0.activeContracts.array.array[reg7])) {
            if (reg0.0.activeContracts.array.array[reg7] != null) {
              // unbindHost@6885
              reg0.0.activeContracts.array.array[reg7].unbindHost();
            }
            if (reg0.0.activeContracts.obj != null) {
            }
          }
        }
      }
      // activity@6738
      reg0.0.activity(null, FailedContract(reg0.2.uid));
    }, __return.<none>);
  }

  function deliver__impl(items: Int, __return: hl.types.ArrayObj, _: Function) {
    // getPlayer@5073
    var player = this.getPlayer();
    var corpo = player.nameRef.corpo;
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = player.selfCorpo;
    alloc_array([missing expr], 3)[1] = corpo;
    // getRanking@6770
    alloc_array([missing expr], 3)[2] = corpo.getRanking();
    // <none>@334
    // closure capture
    <construct0>().0 = contractStartCycle;
    // closure capture
    <construct0>().1 = items;
    // closure capture
    <construct0>().2 = __return;
    // closure capture
    <construct0>().3 = player;
    // closure capture
    <construct0>().4 = corpo;
    // closure capture
    <construct0>().5 = this;
    // closure : <none>@41655
    // transactions@5333
    transactions(<none>(alloc_array([missing expr], 3)), (_: other) -> {
      // deliverContract@20725
      reg0.2(deliverContract(reg0.5, reg0.4, reg0.0, reg0.1, reg0.3));
    }, null);
  }

  function deliverContract(contractStartCycle: st.Corpo, items: Int, player: hl.types.ArrayObj, _: st.Player): Bool {
    // getContractStatus@6730
    var status = corpo.getContractStatus(this, contractStartCycle, player);
    if (status == null) {
      return false;
    }
    // isExpired@20717
    if (!status.contract.isExpired(status)) {
      // isOverCompletionLimit@20718
    }
    if (status.contract.isOverCompletionLimit(corpo)) {
      return false;
    }
    // get_isTutorial@20712
    if (this.get_isTutorial()) {
      // contains@108
      if (player.progress.completedTutorialContracts.array.contains(this.uid)) {
        return false;
      }
    }
    while (items.length > 0) {
      if (items.length <= 0) {
        var i = null;
      }
      i = items.array[0];
      0++;
      var it = i.item;
      // getItems@20719
      while (this.getItems().length > 0) {
        reg19++;
        if (this.getItems().length <= 0) {
          var tot = null;
        }
        tot = this.getItems().array[0];
        if (tot.item == it) {
          // fromKind@1425
          // getCurrentCount@20692
          var rem = tot.qty - status.getCurrentCount(fromKind(it));
          if (0 > rem) {
            continue;
          }
          if (i.qty > rem) {
            i.qty = rem;
          }
          if (it == null) {
          }
          // getCache@17608
          // consumableCount@7141
          if (i.qty > player.storage.consumableCount(getCache(it))) {
            return false;
          }
          it = null;
          break;
        }
      }
      if (it != null) {
        return false;
      }
    }
    while (items.length > 0) {
      if (items.length <= 0) {
        i = null;
      }
      i = items.array[0];
      0++;
      if (i.qty == 0) {
        continue;
      }
      if (i.item == null) {
      }
      // getCache@17608
      // tryConsume@7146
      if (!player.storage.tryConsume(getCache(i.item), i.qty)) {
        return false;
      }
      // fromKind@1425
      // add@20693
      status.add(fromKind(i.item), i.qty);
    }
    // isComplete@20694
    if (status.isComplete(null)) {
      var st = null;
      // getItems@20719
      while (this.getItems().length > 0) {
        reg19++;
        if (this.getItems().length <= 0) {
          i = null;
        }
        i = this.getItems().array[0];
        // fromKind@1425
        // getCurrentCount@20692
        rem = i.qty - status.getCurrentCount(fromKind(i.item));
        if (0 > rem) {
          if (st == null) {
            st = _hx_new();
          }
          if (i.item == null) {
          }
          // getCache@17608
          // add@20254
          add(st, getCache(i.item), -rem);
          if (status.delivered == null) {
          }
          while (status.delivered.array.length > 0) {
            reg33++;
            if (status.delivered.array.length <= 0) {
              var s = null;
            }
            s = status.delivered.array.array[0];
            // fromKind@1425
            if (s.it == fromKind(i.item)) {
              if (s.count != s.count + rem) {
                if (s.obj != null) {
                }
              }
              s.count = s.count + rem;
              break;
            }
          }
        }
      }
      if (st != null) {
        if (player.storage == null) {
        } else {
          if (player.storage. == null) {
            player.storage. = player.storage;
          }
        }
        // storeAll@22109
        // notifyItems@6921
        player.notifyItems(st);
      }
      if (this.inf.level > player.selfCorpo.maxContractLevel) {
        // set_maxContractLevel@6804
      }
      // activity@6738
      corpo.activity(player, CompletedContract(this.uid));
      while (corpo.activeContracts.array.length > 0) {
        reg19--;
        if (corpo.activeContracts.array.length <= reg19) {
        }
        if (corpo.activeContracts.array.array[reg19].uid == status.uid) {
          // remove@74
          if (corpo.activeContracts.array.remove(corpo.activeContracts.array.array[reg19])) {
            if (corpo.activeContracts.array.array[reg19] != null) {
              // unbindHost@6885
              corpo.activeContracts.array.array[reg19].unbindHost();
            }
            if (corpo.activeContracts.obj != null) {
            }
          }
        }
      }
      // get_isCompetitive@20713
      if (this.get_isCompetitive()) {
        // set_completionCount@20737
        // broadcastSync@5035
        this.broadcastSync();
      }
      // get_value@15807
      switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
        case 0:
        case 1:
      }
      // getCurrentCycle@20751
      var cycle = getCurrentCycle(get_value(st.$State.CURRENT_MODE).0.state);
      if (status.obj != null) {
      }
      status.completedCycle = cycle.index;
      // get_isTutorial@20712
      if (this.get_isTutorial()) {
        // indexOf@110
        if (0 > player.progress.completedTutorialContracts.array.indexOf(this.uid, null)) {
          // push@98
          if (player.progress.completedTutorialContracts.obj != null) {
          }
        }
      } else {
        // addCompletedContract@6711
        corpo.addCompletedContract(status);
      }
      // onComplete@20727
      this.onComplete(corpo);
      // event@6967
      player.event(CompleteContract(this.inf.id));
    }
    return true;
  }

  function getRewards(_: st.Corpo): hl.types.ArrayObj {
    // alloc_array@333
    // <none>@334
    while (this.inf.rewards.length > 0) {
      reg9++;
      if (this.inf.rewards.length <= 0) {
        var r = null;
      }
      r = this.inf.rewards.array[0];
      var i = r.item;
      var count = r.count;
      var bonus = 1;
      if (corpo != null) {
        if (i != null) {
          if (i.length == 12) {
            // string_compare@2484
          }
        }
        if (string_compare(i.bytes, "CorpoCredits", i.length) != 0) {
          if (i != null) {
            if (i.length == 15) {
              // string_compare@2484
            }
          }
        }
        if (string_compare(i.bytes, "CorpoReputation", i.length) != 0) {
          if (i != null) {
            if (i.length == 13) {
              // string_compare@2484
            }
          }
        }
        if (string_compare(i.bytes, "LicensePoints", i.length) != 0) {
          // getAttribute@6720
          bonus = bonus + corpo.getAttribute("CorpoContractCreditsBonus") / 100;
          // getAttribute@6720
          bonus = bonus + corpo.getAttribute("CorpoContractReputationBonus") / 100;
        }
        // getAttribute@6720
        bonus = bonus + corpo.getAttribute("CorpoContractLPBonus") / 100;
      }
      // math_ceil@621
      // push@64
    }
    return <none>(alloc_array([missing expr], 0));
  }

  function onComplete(_: st.Corpo) {
    if (this.inf.level > corpo.maxContractLevel) {
      // set_maxContractLevel@6804
    }
    // get_isTutorial@20712
    if (!this.get_isTutorial()) {
      // set_completedContracts@6841
    }
    // getRewards@20726
    while (this.getRewards(corpo).length > 0) {
      if (this.getRewards(corpo).length <= 0) {
        var r = null;
      }
      r = this.getRewards(corpo).array[0];
      0++;
      if (r.item != null) {
        if (r.item.length == 12) {
          // string_compare@2484
        }
      }
      if (string_compare(r.item.bytes, "CorpoCredits", r.item.length) != 0) {
        if (r.item != null) {
          if (r.item.length == 15) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(r.item.bytes, "CorpoReputation", r.item.length) != 0) {
        if (r.item != null) {
          if (r.item.length == 13) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(r.item.bytes, "LicensePoints", r.item.length) != 0) {
        if (r.item == null) {
        }
        // __add__@21
        // __add__@21
        if (this.inf.id == null) {
        }
        // __add__@21
        // __add__@21
        new dynobj@10325()["fileName"] = "src/lib/Error.hx";
        new dynobj@10325()["lineNumber"] = 101;
        new dynobj@10325()["className"] = "lib.Error";
        new dynobj@10325()["methodName"] = "logError";
        trace("[ERROR] " + "Can't add item for" + r.item + " for #" + this.inf.id);
        if (null != null) {
        }
        if (null != null) {
        }
        // toString@14286
        new dynobj@10325()["fileName"] = "src/lib/Error.hx";
        new dynobj@10325()["lineNumber"] = 102;
        new dynobj@10325()["className"] = "lib.Error";
        new dynobj@10325()["methodName"] = "logError";
        trace(toString(callStack()));
        shiro.online.$Log.maxErrorCount = 10;
        if (null == null) {
        }
        // fillExtra@14389
        fillExtra(new dynobj@10325());
        // aggregate@14390
        aggregate("stats.errors.sum", 1);
        // logError@14303
        logError("spacecraft", getVersion(), "Can't add item for" + r.item + " for #" + this.inf.id, false, new dynobj@10325(), null, null);
        // addMoney@6723
        corpo.addMoney(r.count, [unknown enum variant]);
        // addReputation@6739
        corpo.addReputation(r.count);
      }
      // set_licensePoints@6807
    }
  }

  function getCLID(): Int {
    return st.$CorpoContract.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@5039
    this.serialize(__ctx);
    // doSerialize@20752
    doSerialize(__ctx, this);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    // getSerializeSchema@5040
    var schema = this.getSerializeSchema(true);
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // isClassFinal@5224
    schema.isFinal = isClassFinal(st.$CorpoContract.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@5102
    this.markReferences(mark, from);
    if (from == null) {
    }
  }

  function clearReferences(_: Int) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // clearReferences@5042
    this.clearReferences(mark);
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@5072
    this.unserialize(__ctx);
    // doUnserialize@20753
    doUnserialize(__ctx, this);
  }

  function __net_mark_uid(_: other): other {
    if (this.uid != v) {
      // networkSetBit@5031
      this.networkSetBit(1);
    }
    return v;
  }

  function get_networkPropUid(): Int {
    return 1;
  }

  function __net_mark_completionCount(_: Int): Int {
    if (this.completionCount != v) {
      // networkSetBit@5031
      this.networkSetBit(2);
    }
    return v;
  }

  function set_completionCount(_: Int): Int {
    if (this.completionCount != v) {
      // networkSetBit@5031
      this.networkSetBit(2);
    }
    this.completionCount = v;
    return v;
  }

  function get_networkPropCompletionCount(): Int {
    return 2;
  }

  function __net_mark_genCycle(_: Int): Int {
    if (this.genCycle != v) {
      // networkSetBit@5031
      this.networkSetBit(3);
    }
    return v;
  }

  function set_genCycle(_: Int): Int {
    if (this.genCycle != v) {
      // networkSetBit@5031
      this.networkSetBit(3);
    }
    this.genCycle = v;
    return v;
  }

  function get_networkPropGenCycle(): Int {
    return 3;
  }

  function networkSetBitCond(_: Int) {
    switch (b) {
      default:
        // networkSetBitCond@5046
        this.networkSetBitCond(b);
      case 1:
        // networkSetBit@5031
        this.networkSetBit(1);
      case 2:
        // networkSetBit@5031
        this.networkSetBit(2);
      case 3:
        // networkSetBit@5031
        this.networkSetBit(3);
    }
  }

  function removeContract(contractStartCycle: st.Corpo, onResult: Int, _: Function) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = onResult;
    // <none>@334
    onResult = <none>(alloc_array([missing expr], 1));
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@20720
      if (!this.networkAllow(1, 1, this.__host.self.ownerObject)) {
        // networkGetName@20750
        var fieldName = this.networkGetName(1, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 1);
      // closure : <none>@41656
      if (onResult.<none> == null) {
      } else {
        // closure : <none>@20996
      }
      while (this.__host.clients.length > 0) {
        if (this.__host.clients.length <= 0) {
        }
        0++;
        if (this.__host.targetClient != null) {
          if (this.__host.targetClient != this.__host.clients.array[0]) {
            continue;
          }
        }
        if (this. == null) {
          this. = this;
        }
        // beginRPC@5263
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 1, onResult.<none>.<none>)) {
          continue;
        }
        if (corpo == null) {
        }
        if (corpo. == null) {
          corpo. = corpo;
        }
        // addKnownRef@5305
        this.__host.clients.array[0].ctx.addKnownRef(corpo);
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(contractStartCycle);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 1, onResult.<none>.<none>));
      }
      return;
    }
    if (onResult.length <= 0) {
    }
    if (onResult.array[0] == null) {
      // closure : <none>@41657
      if (onResult.length <= 0) {
        // __expand@84
        onResult.__expand(0);
      }
      onResult.array[0] = (_: Bool) -> {
      };
    }
    if (onResult.length <= 0) {
    }
    // removeContract__impl@20723
    this.removeContract__impl(corpo, contractStartCycle, onResult.array[0]);
  }

  function deliver(items: Int, onResult: hl.types.ArrayObj, _: Function) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = onResult;
    // <none>@334
    onResult = <none>(alloc_array([missing expr], 1));
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@20720
      if (!this.networkAllow(1, 2, this.__host.self.ownerObject)) {
        // networkGetName@20750
        var fieldName = this.networkGetName(2, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 2);
      // closure : <none>@41658
      if (onResult.<none> == null) {
      } else {
        // closure : <none>@20996
      }
      while (this.__host.clients.length > 0) {
        if (this.__host.clients.length <= 0) {
        }
        0++;
        if (this.__host.targetClient != null) {
          if (this.__host.targetClient != this.__host.clients.array[0]) {
            continue;
          }
        }
        if (this. == null) {
          this. = this;
        }
        // beginRPC@5263
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 2, onResult.<none>.<none>)) {
          continue;
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(contractStartCycle);
        if (items == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
          break;
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(items.length + 1);
        while (items.length > 0) {
          if (items.length <= 0) {
          }
          0++;
          if (items.array[0] == null) {
            // addByte@5118
            this.__host.clients.array[0].ctx.addByte(0);
          }
          if (items.array[0].item != null) {
          }
          // addInt@5121
          this.__host.clients.array[0].ctx.addInt(0 || 1 + 1);
          if (0 || 1 && 1 != 0) {
            // addString@5139
            this.__host.clients.array[0].ctx.addString(items.array[0].item);
          }
          // addInt@5121
          this.__host.clients.array[0].ctx.addInt(items.array[0].qty);
        }
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 2, onResult.<none>.<none>));
      }
      return;
    }
    if (onResult.length <= 0) {
    }
    if (onResult.array[0] == null) {
      // closure : <none>@41659
      if (onResult.length <= 0) {
        // __expand@84
        onResult.__expand(0);
      }
      onResult.array[0] = (_: Bool) -> {
      };
    }
    if (onResult.length <= 0) {
    }
    // deliver__impl@20724
    this.deliver__impl(contractStartCycle, items, onResult.array[0]);
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@5099
    this.networkFlush(ctx);
    if (b1 && 2 != 0) {
      // addInt64@5123
      ctx.addInt64(this.uid);
    }
    if (b1 && 4 != 0) {
      // addInt@5121
      ctx.addInt(this.completionCount);
    }
    if (b1 && 8 != 0) {
      // addInt@5121
      ctx.addInt(this.genCycle);
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5100
    this.networkSync(ctx);
    if (this.__bits1 && 2 != 0) {
      this.__host.isSyncingProperty = 1;
      // getInt64@362
      ctx.inPos = ctx.inPos + 8;
      var v1 = ctx.input.getInt64(ctx.inPos);
      // set_uid@20710
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 4 != 0) {
      this.__host.isSyncingProperty = 2;
      // getInt@5133
      // set_completionCount@20737
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 8 != 0) {
      this.__host.isSyncingProperty = 3;
      // getInt@5133
      // set_genCycle@20740
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@5101
    var mask = this.getVisibilityMask(groups) || 14;
    return mask;
  }

  function networkRPC(__id: hxbit.NetworkSerializer, __clientResult: Int, _: hxbit.NetworkClient): Bool {
    if (1 > __id) {
      // networkRPC@5103
      return this.networkRPC(__ctx, __id, __clientResult);
    }
    switch (__id) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Unknown RPC identifier " + __id)
        var corpo = null;
        var contractStartCycle = null;
        var __v = null;
        // getRef@5162
        corpo = __ctx.getRef(st.$Corpo, st.$Corpo.__clid);
        // getInt@5133
        contractStartCycle = __ctx.getInt();
        // get_error@5302
        if (__ctx.get_error()) {
          return false;
        }
        if (this.__host != null) {
          this.__host.sendRate();
        }
        if (this.__host != null) {
          if (this.__host.isAuth) {
            // get_rpcClient@5249
            // networkAllow@20720
          }
        }
        if (!this.networkAllow(1, 1, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // beginAsyncRPCResult@5296
        var __res = __clientResult.beginAsyncRPCResult(null);
        // closure capture
        <construct0>().0 = __ctx;
        // closure capture
        <construct0>().1 = __clientResult;
        // closure capture
        <construct0>().2 = __res;
        // closure : <none>@41660
        var onResult = (v: other, _: Bool) -> {
          // beginAsyncRPCResult@5296
          if (v.1.beginAsyncRPCResult(v.2) == null) {
            return;
          }
          // addBool@5126
          v.0.addBool(reg1);
          // endAsyncRPCResult@5297
          v.1.endAsyncRPCResult();
        };
        // removeContract__impl@20723
        this.removeContract__impl(corpo, contractStartCycle, onResult);
      case 2:
        contractStartCycle = null;
        var items = null;
        __v = null;
        // getInt@5133
        contractStartCycle = __ctx.getInt();
        // getInt@5133
        if (__ctx.getInt() == 0) {
          items = null;
        } else {
          __ctx.getInt()--;
          // alloc_array@333
          // <none>@334
          items = <none>(alloc_array([missing expr], 0));
          while (__ctx.getInt() > 0) {
            reg31++;
            // getInt@5133
            if (__ctx.getInt() == 0) {
              var e0 = null;
            }
            __ctx.getInt()--;
            if (__ctx.getInt() && 1 != 0) {
              // getString@5142
            }
            // getInt@5133
            e0 = {item: __ctx.getString(), qty: __ctx.getInt()};
            if (items.length <= 0) {
              // __expand@84
              items.__expand(0);
            }
            items.array[0] = e0;
          }
        }
        // get_error@5302
        if (__ctx.get_error()) {
          return false;
        }
        if (this.__host != null) {
          this.__host.sendRate();
        }
        if (this.__host != null) {
          if (this.__host.isAuth) {
            // get_rpcClient@5249
            // networkAllow@20720
          }
        }
        if (!this.networkAllow(1, 2, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // beginAsyncRPCResult@5296
        __res = __clientResult.beginAsyncRPCResult(null);
        // closure capture
        <construct0>().0 = __ctx;
        // closure capture
        <construct0>().1 = __clientResult;
        // closure capture
        <construct0>().2 = __res;
        // closure : <none>@41661
        onResult = (v: other, _: Bool) -> {
          // beginAsyncRPCResult@5296
          if (v.1.beginAsyncRPCResult(v.2) == null) {
            return;
          }
          // addBool@5126
          v.0.addBool(reg1);
          // endAsyncRPCResult@5297
          v.1.endAsyncRPCResult();
        };
        // deliver__impl@20724
        this.deliver__impl(contractStartCycle, items, onResult);
    }
    return true;
  }

  function getRPCSchema(): hxbit.Schema {
    // getRPCSchema@5104
    var schema = this.getRPCSchema();
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = PSerializable("st.Corpo");
    alloc_array([missing expr], 2)[1] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = [unknown enum variant];
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {name: "item", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 2)[1] = {name: "qty", opt: false, type: [unknown enum variant]};
    // <none>@334
    alloc_array([missing expr], 2)[1] = PArray(PObj(<none>(alloc_array([missing expr], 2))));
    // <none>@334
    // push@64
    return schema;
  }

  function networkGetName(isRPC: Int, _: other): <none> {
    isRPC = if (isRPC == null) {
      false;
    } else {
      isRPC;
    };
    if (isRPC) {
    }
    if (1 > id) {
      // networkGetName@5105
      return this.networkGetName(id, isRPC);
    }
    if (reg6) {
    }
    switch (id) {
      default:
        return null;
        return "uid";
        return "completionCount";
        return "genCycle";
        return "removeContract";
        return "deliver";
    }
  }
}

class st.CorpoContractStatus extends st.dat.Struct {
  var uid: other;
  var contract: st.CorpoContract;
  var delivered: hxbit.ArrayProxyData;
  var acceptedBy: st.Player;
  var startTime: Float;
  var startCycle: Int;
  var completedCycle: Int;
  static var __variants: hl.types.ArrayObj;
  static var __clid: Int;

  static function doUnserialize(ctx: hxbit.Serializer): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var clid = ctx.input.get(ctx.inPos) - 1;
    if (0 > clid) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("st.CorpoContractStatus");
    if (conv != null) {
      if (conv.constructs.length <= clid) {
      }
      if (conv.constructs.array[clid] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    var cl = if (st.$CorpoContractStatus.__variants.length <= clid) {
      null;
    } else {
      st.$CorpoContractStatus.__variants.array[clid];
    };
    // createEmptyInstance@16346
    var v = createEmptyInstance(cl);
    return v;
  }

  static function getMultiSchema(forSave: other): hxbit.Schema {
    if (forSave == null) {
    }
    var s = new hxbit.Schema@825();
    while (st.$CorpoContractStatus.__variants.length > 0) {
      if (st.$CorpoContractStatus.__variants.length <= 0) {
        var v = null;
      }
      v = st.$CorpoContractStatus.__variants.array[0];
      0++;
      // createEmptyInstance@16346
      var sv = createEmptyInstance(v).getSerializeSchema(true);
      // getClassName@15770
      // push@64
      // alloc_array@333
      // <none>@334
      while (sv.fieldsTypes.length > 0) {
        if (sv.fieldsTypes.length <= 0) {
          var t = null;
        }
        t = sv.fieldsTypes.array[0];
        var i = 0;
        i++;
        if (sv.fieldsNames.length <= i) {
        }
        // push@64
      }
      // push@64
    }
    return s;
  }

  static function __constructor__(contract: st.CorpoContractStatus, by: st.CorpoContract, time: st.Player, cycle: Float, _: Int) {
    // genUID@20691
    if (this.obj != null) {
    }
    this.uid = this.genUID();
    if (this.obj != null) {
    }
    this.contract = contract;
    if (this.obj != null) {
    }
    this.acceptedBy = by;
    if (this.obj != null) {
    }
    this.startTime = time;
    if (this.obj != null) {
    }
    this.startCycle = cycle;
  }

  function genUID(): other {
    // getTime@418
    // fromFloat@375
    var t = fromFloat(now().getTime());
    // random@386
    var r = random(2147483647);
    return t << 20 || r;
  }

  function getCurrentCount(_: other): Int {
    if (this.delivered != null) {
      if (this.delivered == null) {
      }
      while (this.delivered.array.length > 0) {
        reg6++;
        if (this.delivered.array.length <= 0) {
          var v = null;
        }
        v = this.delivered.array.array[0];
        if (v.it == item) {
          return v.count;
        }
      }
    }
    return 0;
  }

  function add(count: other, _: Int) {
    if (this.delivered == null) {
      // alloc_array@333
      // <none>@334
      if (<none>(alloc_array([missing expr], 0)) == null) {
      } else {
        while (<none>(alloc_array([missing expr], 0)).length > 0) {
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          }
          0++;
          if (<none>(alloc_array([missing expr], 0)).array[0] != null) {
            if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) == null) {
            }
            if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). == null) {
              new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
            }
            // bindHost@36104
            <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
          }
        }
      }
      if (this.obj != null) {
      }
      if (this.delivered != null) {
        this.delivered.obj = null;
      }
      this.delivered = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
      if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) != null) {
        if (this. == null) {
          this. = this;
        }
        new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))).obj = this;
        new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))).bit = 0;
      }
    }
    if (this.delivered == null) {
    }
    while (this.delivered.array.length > 0) {
      reg12++;
      if (this.delivered.array.length <= 0) {
        var v = null;
      }
      v = this.delivered.array.array[0];
      if (v.it == it) {
        if (v.count != v.count + count) {
          if (v.obj != null) {
          }
        }
        v.count = v.count + count;
        return;
      }
    }
    if (new hxbit.ObjProxy_Ocount_Int_it_Data_ItemGuid@30316(count, it) != null) {
      if (this.delivered == null) {
      } else {
        if (this.delivered. == null) {
          this.delivered. = this.delivered;
        }
      }
      // bindHost@36104
      new hxbit.ObjProxy_Ocount_Int_it_Data_ItemGuid@30316(count, it).bindHost(this.delivered, 0);
    }
    // push@64
    if (this.delivered.obj != null) {
    }
  }

  function isComplete(_: st.Corpo): Bool {
    // getItems@20719
    while (this.contract.getItems().length > 0) {
      reg5++;
      if (this.contract.getItems().length <= 0) {
        var c = null;
      }
      c = this.contract.getItems().array[0];
      // fromKind@1425
      // getCurrentCount@20692
      if (c.qty > this.getCurrentCount(fromKind(c.item))) {
        return false;
      }
    }
    if (checkCorpo != null) {
      // indexOf@75
      if (0 <= checkCorpo.activeContracts.array.indexOf(this, null)) {
        return false;
      }
    }
    return true;
  }

  function set_uid(_: other): other {
    if (this.obj != null) {
    }
    this.uid = v;
    return v;
  }

  function set_contract(_: st.CorpoContract): st.CorpoContract {
    if (this.obj != null) {
    }
    this.contract = v;
    return v;
  }

  function set_delivered(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.obj != null) {
    }
    if (this.delivered != null) {
      this.delivered.obj = null;
    }
    this.delivered = v;
    if (v != null) {
      if (this. == null) {
        this. = this;
      }
      v.obj = this;
      v.bit = 0;
    }
    return v;
  }

  function set_acceptedBy(_: st.Player): st.Player {
    if (this.obj != null) {
    }
    this.acceptedBy = v;
    return v;
  }

  function set_startTime(_: Float): Float {
    if (this.obj != null) {
    }
    this.startTime = v;
    return v;
  }

  function set_startCycle(_: Int): Int {
    if (this.obj != null) {
    }
    this.startCycle = v;
    return v;
  }

  function set_completedCycle(_: Int): Int {
    if (this.obj != null) {
    }
    this.completedCycle = v;
    return v;
  }

  function getCLID(): Int {
    return st.$CorpoContractStatus.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // set@533
    __ctx.usedStructs.set("st.CorpoContractStatus", true);
    // getCLID@20702
    // addByte@5118
    __ctx.addByte(this.getCLID());
    // addInt64@5123
    __ctx.addInt64(this.uid);
    if (this.contract == null) {
    } else {
      if (this.contract. == null) {
        this.contract. = this.contract;
      }
    }
    __ctx.input(this.contract);
    if (this.delivered == null) {
    }
    if (this.delivered.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(this.delivered.array.length + 1);
      while (this.delivered.array.length > 0) {
        if (this.delivered.array.length <= 0) {
        }
        0++;
        if (this.delivered.array.array[0] == null) {
          // addByte@5118
          __ctx.addByte(0);
        }
        // addInt@5121
        __ctx.addInt(0 + 1);
        // addInt@5121
        __ctx.addInt(this.delivered.array.array[0].count);
        // addInt64@5123
        __ctx.addInt64(this.delivered.array.array[0].it);
      }
    }
    if (this.acceptedBy == null) {
    } else {
      if (this.acceptedBy. == null) {
        this.acceptedBy. = this.acceptedBy;
      }
    }
    __ctx.input(this.acceptedBy);
    // addDouble@5125
    __ctx.addDouble(this.startTime);
    // addInt@5121
    __ctx.addInt(this.startCycle);
    // addInt@5121
    __ctx.addInt(this.completedCycle);
  }

  function getSerializeSchema(_: other): hxbit.Schema {
    if (forSave == null) {
    }
    var schema = new hxbit.Schema@825();
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {name: "count", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 2)[1] = {name: "it", opt: false, type: [unknown enum variant]};
    // <none>@334
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    schema.isFinal = true;
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.contract != null) {
      // markReferences@20731
      this.contract.markReferences(mark, from);
    }
    if (this.acceptedBy != null) {
      // markReferences@6925
      this.acceptedBy.markReferences(mark, from);
    }
  }

  function clearReferences(_: Int) {
    if (this.contract != null) {
      if (this.contract.__mark && -2147483648 != 0) {
        if (this.obj != null) {
        }
        this.contract = null;
      } else {
        // clearReferences@20732
        this.contract.clearReferences(mark);
      }
    }
    if (this.acceptedBy != null) {
      if (this.acceptedBy.__mark && -2147483648 != 0) {
        if (this.obj != null) {
        }
        this.acceptedBy = null;
      } else {
        // clearReferences@7001
        this.acceptedBy.clearReferences(mark);
      }
    }
  }

  function unserializeInit() {}

  function unserialize(_: hxbit.Serializer) {
    // getInt64@362
    __ctx.inPos = __ctx.inPos + 8;
    if (this.obj != null) {
    }
    this.uid = __ctx.input.getInt64(__ctx.inPos);
    if (this.obj != null) {
    }
    this.contract = __ctx.usedStructs(st.$CorpoContract, st.$CorpoContract.__clid);
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg17++;
        // getInt@5133
        if (__ctx.getInt() == 0) {
          var e0 = null;
        }
        __ctx.getInt()--;
        // getInt@5133
        // getInt64@362
        __ctx.inPos = __ctx.inPos + 8;
        e0 = new hxbit.ObjProxy_Ocount_Int_it_Data_ItemGuid@30316(__ctx.getInt(), __ctx.input.getInt64(__ctx.inPos));
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
          // __expand@84
          <none>(alloc_array([missing expr], 0)).__expand(0);
        }
        <none>(alloc_array([missing expr], 0)).array[0] = e0;
      }
    }
    if (<none>(alloc_array([missing expr], 0)) == null) {
    } else {
      while (<none>(alloc_array([missing expr], 0)).length > 0) {
        if (<none>(alloc_array([missing expr], 0)).length <= 0) {
        }
        0++;
        if (<none>(alloc_array([missing expr], 0)).array[0] != null) {
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) == null) {
          }
          if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). == null) {
            new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))). = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
          }
          // bindHost@36104
          <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
        }
      }
    }
    if (this.obj != null) {
    }
    if (this.delivered != null) {
      this.delivered.obj = null;
    }
    this.delivered = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
    if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) != null) {
      if (this. == null) {
        this. = this;
      }
      new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))).obj = this;
      new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))).bit = 0;
    }
    if (this.obj != null) {
    }
    this.acceptedBy = __ctx.usedStructs(st.$Player, st.$Player.__clid);
    // getDouble@357
    __ctx.inPos = __ctx.inPos + 8;
    if (this.obj != null) {
    }
    this.startTime = __ctx.input.getDouble(__ctx.inPos);
    // getInt@5133
    if (this.obj != null) {
    }
    this.startCycle = __ctx.getInt();
    // getInt@5133
    if (this.obj != null) {
    }
    this.completedCycle = __ctx.getInt();
  }
}

static function <none>(_: other) {
  while (reg0.1.activeContracts.array.length > 0) {
    reg7--;
    if (reg0.1.activeContracts.array.length <= reg7) {
    }
    if (reg0.1.activeContracts.array.array[reg7].contract == reg0.0) {
      // remove@74
      if (reg0.1.activeContracts.array.remove(reg0.1.activeContracts.array.array[reg7])) {
        if (reg0.1.activeContracts.array.array[reg7] != null) {
          // unbindHost@6885
          reg0.1.activeContracts.array.array[reg7].unbindHost();
        }
        if (reg0.1.activeContracts.obj != null) {
        }
      }
    }
  }
  while (reg0.1._completedContractsThisCycle.array.length > 0) {
    reg7--;
    if (reg0.1._completedContractsThisCycle.array.length <= reg7) {
    }
    if (reg0.1._completedContractsThisCycle.array.array[reg7].contract == reg0.0) {
      // remove@74
      if (reg0.1._completedContractsThisCycle.array.remove(reg0.1._completedContractsThisCycle.array.array[reg7])) {
        if (reg0.1._completedContractsThisCycle.array.array[reg7] != null) {
          // unbindHost@6885
          reg0.1._completedContractsThisCycle.array.array[reg7].unbindHost();
        }
        if (reg0.1._completedContractsThisCycle.obj != null) {
        }
      }
    }
  }
}

static function <none>(s: st.CorpoContract, _: st.State) {
  // check@14
  if (st.$Corpo.check(reg1)) {
  }
  if (null != null) {
  }
  if (null.activeContracts.array.length + null._completedContractsThisCycle.array.length == 0) {
    return;
  }
  // closure capture
  <construct0>().0 = s;
  // closure capture
  <construct0>().1 = null;
  // closure : <none>@41652
  // transaction@5082
  null.transaction((_: other) -> {
    while (reg0.1.activeContracts.array.length > 0) {
      reg7--;
      if (reg0.1.activeContracts.array.length <= reg7) {
      }
      if (reg0.1.activeContracts.array.array[reg7].contract == reg0.0) {
        // remove@74
        if (reg0.1.activeContracts.array.remove(reg0.1.activeContracts.array.array[reg7])) {
          if (reg0.1.activeContracts.array.array[reg7] != null) {
            // unbindHost@6885
            reg0.1.activeContracts.array.array[reg7].unbindHost();
          }
          if (reg0.1.activeContracts.obj != null) {
          }
        }
      }
    }
    while (reg0.1._completedContractsThisCycle.array.length > 0) {
      reg7--;
      if (reg0.1._completedContractsThisCycle.array.length <= reg7) {
      }
      if (reg0.1._completedContractsThisCycle.array.array[reg7].contract == reg0.0) {
        // remove@74
        if (reg0.1._completedContractsThisCycle.array.remove(reg0.1._completedContractsThisCycle.array.array[reg7])) {
          if (reg0.1._completedContractsThisCycle.array.array[reg7] != null) {
            // unbindHost@6885
            reg0.1._completedContractsThisCycle.array.array[reg7].unbindHost();
          }
          if (reg0.1._completedContractsThisCycle.obj != null) {
          }
        }
      }
    }
  }, null);
  // get_who@20709
  // getStation@9729
  // removeElementState@9452
  s.get_who().getStation().removeElementState(s);
}

static function <none>(_: other) {
  while (reg0.0.activeContracts.array.length > 0) {
    reg7--;
    if (reg0.0.activeContracts.array.length <= reg7) {
    }
    if (reg0.0.activeContracts.array.array[reg7].uid == reg0.1.uid) {
      // remove@74
      if (reg0.0.activeContracts.array.remove(reg0.0.activeContracts.array.array[reg7])) {
        if (reg0.0.activeContracts.array.array[reg7] != null) {
          // unbindHost@6885
          reg0.0.activeContracts.array.array[reg7].unbindHost();
        }
        if (reg0.0.activeContracts.obj != null) {
        }
      }
    }
  }
  // activity@6738
  reg0.0.activity(null, FailedContract(reg0.2.uid));
}

static function <none>(__ctx: hl.types.ArrayObj, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  reg8++;
  reg1.inPos = reg8;
  // get@351
  if (reg1.input.get(reg1.inPos) != 0) {
  }
  _v = false;
  // get_error@5302
  if (reg1.get_error()) {
    return false;
  }
  if (__ctx.length <= 0) {
  }
  if (__ctx.array[0] != null) {
    if (__ctx.length <= 0) {
    }
    __ctx.array[0](_v);
  }
  return true;
}

static function <none>(__ctx: hl.types.ArrayObj, _: hxbit.NetworkSerializer): Bool {
  var _v = null;
  reg8++;
  reg1.inPos = reg8;
  // get@351
  if (reg1.input.get(reg1.inPos) != 0) {
  }
  _v = false;
  // get_error@5302
  if (reg1.get_error()) {
    return false;
  }
  if (__ctx.length <= 0) {
  }
  if (__ctx.array[0] != null) {
    if (__ctx.length <= 0) {
    }
    __ctx.array[0](_v);
  }
  return true;
}

