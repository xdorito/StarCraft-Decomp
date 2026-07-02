// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class st.Corpo extends st.State {
  var faction: <none>;
  var singlePlayer: st.Player;
  var customName: <none>;
  var publicDescription: <none>;
  var internalInfos: <none>;
  var reputation: Int;
  var rankingTier: Int;
  var memberCount: Int;
  var maxContractLevel: Int;
  var licensePoints: Int;
  var members: hxbit.ArrayProxyData;
  var groups: hxbit.ArrayProxyData;
  var __credits: other;
  var currentDebt: Int;
  var ownedShips: hxbit.ArrayProxyData;
  var ownedBases: hxbit.ArrayProxyData;
  var pendingInvites: hxbit.ArrayProxyData;
  var activeContracts: hxbit.ArrayProxyData;
  var _completedContractsThisCycle: hxbit.ArrayProxyData;
  var activityLog: hl.types.ArrayObj;
  var unlocked: hxbit.ArrayProxyData;
  var completedContracts: Int;
  var storages: hxbit.ArrayProxyData;
  var lastDailyCheck: Int;
  var totalMarketBuy: Float;
  var totalMarketSell: Float;
  var _unlocked: haxe.ds.StringMap;
  static var getNameKey_NO_SOUND_CHARS: haxe.ds.IntMap;
  static var getGroup_NULL_GROUP: st.CorpoGroup;
  static var __clid: Int;

  static function doSerialize(__ctx: hxbit.Serializer, __this: st.Corpo) {
    // addString@5139
    __ctx.addString(__this.faction);
    if (__this.singlePlayer == null) {
    } else {
      if (__this.singlePlayer. == null) {
        __this.singlePlayer. = __this.singlePlayer;
      }
    }
    __ctx.input(__this.singlePlayer);
    // addString@5139
    __ctx.addString(__this.customName);
    // addString@5139
    __ctx.addString(__this.publicDescription);
    if (__ctx.visibilityGroups && 16 != 0) {
      // addString@5139
      __ctx.addString(__this.internalInfos);
    }
    // addInt@5121
    __ctx.addInt(__this.reputation);
    // addInt@5121
    __ctx.addInt(__this.rankingTier);
    // addInt@5121
    __ctx.addInt(__this.memberCount);
    // addInt@5121
    __ctx.addInt(__this.maxContractLevel);
    if (__ctx.visibilityGroups && 16 != 0) {
      // addInt@5121
      __ctx.addInt(__this.licensePoints);
    }
    if (__ctx.visibilityGroups && 16 != 0) {
      if (__this.members == null) {
      }
      if (__this.members.array == null) {
        // addByte@5118
        __ctx.addByte(0);
      } else {
        // addInt@5121
        __ctx.addInt(__this.members.array.length + 1);
        while (__this.members.array.length > 0) {
          if (__this.members.array.length <= 0) {
          }
          0++;
          if (__this.members.array.array[0] == null) {
            // addByte@5118
            __ctx.addByte(0);
          }
          // serialize@20056
          __this.members.array.array[0].serialize(__ctx);
        }
      }
    }
    if (__ctx.visibilityGroups && 16 != 0) {
      if (__this.groups == null) {
      }
      if (__this.groups.array == null) {
        // addByte@5118
        __ctx.addByte(0);
      } else {
        // addInt@5121
        __ctx.addInt(__this.groups.array.length + 1);
        while (__this.groups.array.length > 0) {
          if (__this.groups.array.length <= 0) {
          }
          0++;
          if (__this.groups.array.array[0] == null) {
            // addByte@5118
            __ctx.addByte(0);
          }
          // serialize@11618
          __this.groups.array.array[0].serialize(__ctx);
        }
      }
    }
    if (__ctx.visibilityGroups && 16 != 0) {
      // addInt64@5123
      __ctx.addInt64(__this.__credits);
    }
    if (__ctx.visibilityGroups && 16 != 0) {
      // addInt@5121
      __ctx.addInt(__this.currentDebt);
    }
    if (__ctx.visibilityGroups && 16 != 0) {
      if (__this.ownedShips == null) {
      }
      if (__this.ownedShips.array == null) {
        // addByte@5118
        __ctx.addByte(0);
      } else {
        // addInt@5121
        __ctx.addInt(__this.ownedShips.array.length + 1);
        while (__this.ownedShips.array.length > 0) {
          if (__this.ownedShips.array.length <= 0) {
          }
          0++;
          if (__this.ownedShips.array.array[0] == null) {
          }
          if (__this.ownedShips.array.array[0]. == null) {
            __this.ownedShips.array.array[0]. = __this.ownedShips.array.array[0];
          }
          __ctx.input(__this.ownedShips.array.array[0]);
        }
      }
    }
    if (__ctx.visibilityGroups && 16 != 0) {
      if (__this.ownedBases == null) {
      }
      if (__this.ownedBases.array == null) {
        // addByte@5118
        __ctx.addByte(0);
      } else {
        // addInt@5121
        __ctx.addInt(__this.ownedBases.array.length + 1);
        while (__this.ownedBases.array.length > 0) {
          if (__this.ownedBases.array.length <= 0) {
          }
          0++;
          if (__this.ownedBases.array.array[0] == null) {
          }
          if (__this.ownedBases.array.array[0]. == null) {
            __this.ownedBases.array.array[0]. = __this.ownedBases.array.array[0];
          }
          __ctx.input(__this.ownedBases.array.array[0]);
        }
      }
    }
    if (__ctx.visibilityGroups && 16 != 0) {
      if (__this.pendingInvites == null) {
      }
      if (__this.pendingInvites.array == null) {
        // addByte@5118
        __ctx.addByte(0);
      } else {
        // addInt@5121
        __ctx.addInt(__this.pendingInvites.array.length + 1);
        while (__this.pendingInvites.array.length > 0) {
          if (__this.pendingInvites.array.length <= 0) {
          }
          0++;
          if (__this.pendingInvites.array.array[0] == null) {
          }
          if (__this.pendingInvites.array.array[0]. == null) {
            __this.pendingInvites.array.array[0]. = __this.pendingInvites.array.array[0];
          }
          __ctx.input(__this.pendingInvites.array.array[0]);
        }
      }
    }
    if (__ctx.visibilityGroups && 16 != 0) {
      if (__this.activeContracts == null) {
      }
      if (__this.activeContracts.array == null) {
        // addByte@5118
        __ctx.addByte(0);
      } else {
        // addInt@5121
        __ctx.addInt(__this.activeContracts.array.length + 1);
        while (__this.activeContracts.array.length > 0) {
          if (__this.activeContracts.array.length <= 0) {
          }
          0++;
          if (__this.activeContracts.array.array[0] == null) {
            // addByte@5118
            __ctx.addByte(0);
          }
          // serialize@20703
          __this.activeContracts.array.array[0].serialize(__ctx);
        }
      }
    }
    if (__ctx.visibilityGroups && 16 != 0) {
      if (__this._completedContractsThisCycle == null) {
      }
      if (__this._completedContractsThisCycle.array == null) {
        // addByte@5118
        __ctx.addByte(0);
      } else {
        // addInt@5121
        __ctx.addInt(__this._completedContractsThisCycle.array.length + 1);
        while (__this._completedContractsThisCycle.array.length > 0) {
          if (__this._completedContractsThisCycle.array.length <= 0) {
          }
          0++;
          if (__this._completedContractsThisCycle.array.array[0] == null) {
            // addByte@5118
            __ctx.addByte(0);
          }
          // serialize@20703
          __this._completedContractsThisCycle.array.array[0].serialize(__ctx);
        }
      }
    }
    if (__ctx.visibilityGroups && 16 != 0) {
      if (__this.activityLog == null) {
        // addByte@5118
        __ctx.addByte(0);
      } else {
        // addInt@5121
        __ctx.addInt(__this.activityLog.length + 1);
        while (__this.activityLog.length > 0) {
          if (__this.activityLog.length <= 0) {
          }
          0++;
          if (__this.activityLog.array[0] == null) {
            // addByte@5118
            __ctx.addByte(0);
          }
          if (__this.activityLog.array[0].msg != null) {
          }
          if (__this.activityLog.array[0].who != null) {
          }
          // addInt@5121
          __ctx.addInt(0 || 1 || 2 + 1);
          if (0 || 1 || 2 && 1 != 0) {
            // set@533
            __ctx.usedEnums.set("st.CorpoLogMessage", true);
            // doSerialize@36200
            doSerialize(__ctx, __this.activityLog.array[0].msg);
          }
          // addFloat@5124
          __ctx.addFloat(__this.activityLog.array[0].time);
          if (0 || 1 || 2 && 2 != 0) {
            if (__this.activityLog.array[0].who == null) {
            }
            if (__this.activityLog.array[0].who. == null) {
              __this.activityLog.array[0].who. = __this.activityLog.array[0].who;
            }
            __ctx.input(__this.activityLog.array[0].who);
          }
        }
      }
    }
    if (__ctx.visibilityGroups && 16 != 0) {
      if (__this.unlocked == null) {
      }
      if (__this.unlocked.array == null) {
        // addByte@5118
        __ctx.addByte(0);
      } else {
        // addInt@5121
        __ctx.addInt(__this.unlocked.array.length + 1);
        while (__this.unlocked.array.length > 0) {
          if (__this.unlocked.array.length <= 0) {
          }
          0++;
          // addInt64@5123
          __ctx.addInt64(__this.unlocked.array.bytes[0 << 3]);
        }
      }
    }
    if (__ctx.visibilityGroups && 16 != 0) {
      // addInt@5121
      __ctx.addInt(__this.completedContracts);
    }
    if (__ctx.visibilityGroups && 16 != 0) {
      if (__this.storages == null) {
      }
      if (__this.storages.array == null) {
        // addByte@5118
        __ctx.addByte(0);
      } else {
        // addInt@5121
        __ctx.addInt(__this.storages.array.length + 1);
        while (__this.storages.array.length > 0) {
          if (__this.storages.array.length <= 0) {
          }
          0++;
          if (__this.storages.array.array[0] == null) {
          }
          if (__this.storages.array.array[0]. == null) {
            __this.storages.array.array[0]. = __this.storages.array.array[0];
          }
          __ctx.input(__this.storages.array.array[0]);
        }
      }
    }
    if (__ctx.visibilityGroups && 1 != 0) {
      // addInt@5121
      __ctx.addInt(__this.lastDailyCheck);
    }
    if (__ctx.visibilityGroups && 1 != 0) {
      // addFloat@5124
      __ctx.addFloat(__this.totalMarketBuy);
    }
    if (__ctx.visibilityGroups && 1 != 0) {
      // addFloat@5124
      __ctx.addFloat(__this.totalMarketSell);
    }
  }

  static function doUnserialize(__ctx: hxbit.Serializer, __this: st.Corpo) {
    // getString@5142
    var v0 = __ctx.getString();
    // set_faction@6780
    // set_singlePlayer@6783
    // getString@5142
    // set_customName@6786
    // getString@5142
    // set_publicDescription@6789
    if (__ctx.visibilityGroups && 16 != 0) {
      // getString@5142
      // set_internalInfos@6792
    } else {
      // set_internalInfos@6792
    }
    // getInt@5133
    // set_reputation@6795
    // getInt@5133
    // set_rankingTier@6798
    // getInt@5133
    // set_memberCount@6801
    // getInt@5133
    // set_maxContractLevel@6804
    if (__ctx.visibilityGroups && 16 != 0) {
      // getInt@5133
      // set_licensePoints@6807
    } else {
      // set_licensePoints@6807
    }
    if (__ctx.visibilityGroups && 16 != 0) {
      // getInt@5133
      if (__ctx.getInt() == 0) {
      } else {
        __ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (__ctx.getInt() > 0) {
          reg17++;
          reg20++;
          __ctx.inPos = reg20;
          // get@351
          if (__ctx.input.get(__ctx.inPos) == 0) {
            var e0 = null;
          }
          __ctx.inPos--;
          __ctx.inPos = __ctx.inPos;
          // doUnserialize@20062
          e0 = doUnserialize(__ctx);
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
            // bindHost@6884
            <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
          }
        }
      }
      // set_members@6810
    } else {
      // set_members@6810
    }
    if (__ctx.visibilityGroups && 16 != 0) {
      // getInt@5133
      if (__ctx.getInt() == 0) {
      } else {
        __ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (__ctx.getInt() > 0) {
          reg17++;
          reg20++;
          __ctx.inPos = reg20;
          // get@351
          if (__ctx.input.get(__ctx.inPos) == 0) {
            e0 = null;
          }
          __ctx.inPos--;
          __ctx.inPos = __ctx.inPos;
          // doUnserialize@11624
          e0 = doUnserialize(__ctx);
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
            // bindHost@6884
            <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
          }
        }
      }
      // set_groups@6813
    } else {
      // set_groups@6813
    }
    if (__ctx.visibilityGroups && 16 != 0) {
      // getInt64@362
      v0 = __ctx.input.getInt64(__ctx.inPos);
      __ctx.inPos = __ctx.inPos + 8;
      // set___credits@6708
    } else {
      // set___credits@6708
    }
    if (__ctx.visibilityGroups && 16 != 0) {
      // getInt@5133
      // set_currentDebt@6818
    } else {
      // set_currentDebt@6818
    }
    if (__ctx.visibilityGroups && 16 != 0) {
      // getInt@5133
      if (__ctx.getInt() == 0) {
      } else {
        __ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (__ctx.getInt() > 0) {
          reg17++;
          e0 = __ctx.usedStructs(ent.$Ship, ent.$Ship.__clid);
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      if (<none>(alloc_array([missing expr], 0)) == null) {
      }
      // set_ownedShips@6821
    } else {
      // set_ownedShips@6821
    }
    if (__ctx.visibilityGroups && 16 != 0) {
      // getInt@5133
      if (__ctx.getInt() == 0) {
      } else {
        __ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (__ctx.getInt() > 0) {
          reg17++;
          e0 = __ctx.usedStructs(ent.$SpaceBase, ent.$SpaceBase.__clid);
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      if (<none>(alloc_array([missing expr], 0)) == null) {
      }
      // set_ownedBases@6824
    } else {
      // set_ownedBases@6824
    }
    if (__ctx.visibilityGroups && 16 != 0) {
      // getInt@5133
      if (__ctx.getInt() == 0) {
      } else {
        __ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (__ctx.getInt() > 0) {
          reg17++;
          e0 = __ctx.usedStructs(st.$CorpoInvite, st.$CorpoInvite.__clid);
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      if (<none>(alloc_array([missing expr], 0)) == null) {
      }
      // set_pendingInvites@6827
    } else {
      // set_pendingInvites@6827
    }
    if (__ctx.visibilityGroups && 16 != 0) {
      // getInt@5133
      if (__ctx.getInt() == 0) {
      } else {
        __ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (__ctx.getInt() > 0) {
          reg17++;
          reg20++;
          __ctx.inPos = reg20;
          // get@351
          if (__ctx.input.get(__ctx.inPos) == 0) {
            e0 = null;
          }
          __ctx.inPos--;
          __ctx.inPos = __ctx.inPos;
          // doUnserialize@20755
          e0 = doUnserialize(__ctx);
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
            // bindHost@6884
            <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
          }
        }
      }
      // set_activeContracts@6830
    } else {
      // set_activeContracts@6830
    }
    if (__ctx.visibilityGroups && 16 != 0) {
      // getInt@5133
      if (__ctx.getInt() == 0) {
      } else {
        __ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (__ctx.getInt() > 0) {
          reg17++;
          reg20++;
          __ctx.inPos = reg20;
          // get@351
          if (__ctx.input.get(__ctx.inPos) == 0) {
            e0 = null;
          }
          __ctx.inPos--;
          __ctx.inPos = __ctx.inPos;
          // doUnserialize@20755
          e0 = doUnserialize(__ctx);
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
            // bindHost@6884
            <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
          }
        }
      }
      // set__completedContractsThisCycle@6833
    } else {
      // set__completedContractsThisCycle@6833
    }
    if (__ctx.visibilityGroups && 16 != 0) {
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
            e0 = null;
          }
          __ctx.getInt()--;
          if (__ctx.getInt() && 1 != 0) {
            // doUnserialize@36201
          }
          // getFloat@358
          __ctx.inPos = __ctx.inPos + 4;
          if (__ctx.getInt() && 2 != 0) {
          }
          e0 = {msg: doUnserialize(__ctx), time: __ctx.input.getFloat(__ctx.inPos), who: __ctx.usedStructs(st.$Player, st.$Player.__clid)};
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      // set_activityLog@6836
    } else {
      // set_activityLog@6836
    }
    if (__ctx.visibilityGroups && 16 != 0) {
      // getInt@5133
      if (__ctx.getInt() == 0) {
      } else {
        __ctx.getInt()--;
        // alloc_bytes@14396
        // allocGUID@59
        while (__ctx.getInt() > 0) {
          reg17++;
          // getInt64@362
          __ctx.inPos = __ctx.inPos + 8;
          e0 = __ctx.input.getInt64(__ctx.inPos);
          if (allocGUID(alloc_bytes(0), 0).length <= 0) {
            // __expand@128
            allocGUID(alloc_bytes(0), 0).__expand(0);
          }
          allocGUID(alloc_bytes(0), 0).bytes[0 << 3] = e0;
        }
      }
      if (allocGUID(alloc_bytes(0), 0) == null) {
      }
      // set_unlocked@6765
    } else {
      // set_unlocked@6765
    }
    if (__ctx.visibilityGroups && 16 != 0) {
      // getInt@5133
      // set_completedContracts@6841
    } else {
      // set_completedContracts@6841
    }
    if (__ctx.visibilityGroups && 16 != 0) {
      // getInt@5133
      if (__ctx.getInt() == 0) {
      } else {
        __ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (__ctx.getInt() > 0) {
          reg17++;
          e0 = __ctx.usedStructs(st.$CorpoStorage, st.$CorpoStorage.__clid);
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      if (<none>(alloc_array([missing expr], 0)) == null) {
      }
      // set_storages@6844
    } else {
      // set_storages@6844
    }
    if (__ctx.visibilityGroups && 1 != 0) {
      // getInt@5133
      // set_lastDailyCheck@6847
    } else {
      // set_lastDailyCheck@6847
    }
    if (__ctx.visibilityGroups && 1 != 0) {
      // getFloat@358
      __ctx.inPos = __ctx.inPos + 4;
      // set_totalMarketBuy@6850
    } else {
      // set_totalMarketBuy@6850
    }
    if (__ctx.visibilityGroups && 1 != 0) {
      // getFloat@358
      __ctx.inPos = __ctx.inPos + 4;
      // set_totalMarketSell@6853
    } else {
      // set_totalMarketSell@6853
    }
  }

  static function getNameKey(name: <none>): haxe.io.Bytes {
    if (st.$Corpo.getNameKey_NO_SOUND_CHARS == null) {
      var str = " !"#$%&'()*+,-./:;<=>?[\]^_`{|}~¡¢£¤¥¦§¨©ª«¬-®¯°±²³´µ¶·¸¹º»¼½¾¿";
      st.$Corpo.getNameKey_NO_SOUND_CHARS = new haxe.ds.IntMap@344();
      while (str.length > 0) {
        var i = 0;
        i++;
        // charCodeAt@3
        if (st.$Corpo.getNameKey_NO_SOUND_CHARS["set"] == null) {
        }
        // closure : <none>@20790
        st.$Corpo.getNameKey_NO_SOUND_CHARS["set"].<none>(str.charCodeAt(i), true);
      }
    }
    // toLowerCase@1
    name = name.toLowerCase();
    // split@7
    // join@61
    // split@7
    // join@61
    name = name.split("l").join("i").split("0").join("o");
    var b = new StringBuf@3665();
    while (name.length > 0) {
      reg6++;
      if (55296 <= 0 << 1) {
        if (0 << 1 <= 56319) {
          var c = 0 << 1 - 55232 << 10 || 0 + 1 << 1 && 1023;
        }
      }
      if (65536 <= c) {
        reg6++;
      }
      if (!st.$Corpo.getNameKey_NO_SOUND_CHARS["exists"](c)) {
        // addChar@379
        b.addChar(c);
      }
    }
    // toString@380
    // ofString@368
    return ofString(b.toString(), null);
  }

  static function __constructor__(startCredits: st.Corpo, player: other, key: st.Player, _: haxe.io.Bytes) {
    this.totalMarketSell = 0;
    this.totalMarketBuy = 0;
    this.lastDailyCheck = -1;
    // alloc_array@333
    // <none>@334
    this.activityLog = <none>(alloc_array([missing expr], 0));
    this.licensePoints = 0;
    this.memberCount = 0;
    this.rankingTier = 0;
    this.reputation = 0;
    // set___credits@6708
    // set_singlePlayer@6783
    // set_databaseKey@5026
    // __constructor__@5334
    __constructor__(this, null);
    // getClass@15771
    if (getClass(this) == st.$Corpo) {
      // afterNew@5092
      this.afterNew();
    }
  }

  function init() {
    // init@5065
    this.init();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      // indexOf@75
      if (0 > this.ownedBases.array.indexOf(null, null)) {
        // indexOf@75
      }
      if (0 <= this.ownedShips.array.indexOf(null, null)) {
        // closure : <none>@41570
        // transaction@5082
        this.transaction(this.<none>, null);
      }
    }
  }

  function set___credits(_: other): other {
    var max = if (this.singlePlayer == null) {
      9999999 * 100;
    } else {
      999999 * 100;
    };
    max = max + 99;
    if (v > max) {
      v = max;
    }
    if (this.__credits != v) {
      // networkSetBit@5031
      this.networkSetBit(13);
    }
    this.__credits = v;
    return v;
  }

  function get_credits(): Float {
    return this.__credits / 100 + this.__credits % 100 / 100;
  }

  function get_completedContractsThisCycle(): hl.types.ArrayObj {
    var cl = if (this._completedContractsThisCycle == null) {
      null;
    } else {
      this._completedContractsThisCycle.array;
    };
    // get_value@15807
    switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
      case 0:
      case 1:
    }
    // getCurrentCycle@20751
    var cycle = getCurrentCycle(get_value(st.$State.CURRENT_MODE).0.state);
    if (cl.length > 0) {
      if (cl.length <= 0) {
      }
      if (cl.array[0].completedCycle != cycle.index) {
        // alloc_array@333
        // <none>@334
        return <none>(alloc_array([missing expr], 0));
      }
    }
    return cl;
  }

  function addCompletedContract(_: st.CorpoContractStatus) {
    // get_value@15807
    switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
      case 0:
      case 1:
    }
    // getCurrentCycle@20751
    var cycle = getCurrentCycle(get_value(st.$State.CURRENT_MODE).0.state);
    if (status.completedCycle != cycle.index) {
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Invalid completion cycle");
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
      logError("spacecraft", getVersion(), "Invalid completion cycle", false, new dynobj@10325(), null, null);
      return;
    }
    var cl = this._completedContractsThisCycle;
    if (cl.array.length > 0) {
      if (cl.array.length <= 0) {
      }
      if (cl.array.array[0].completedCycle != cycle.index) {
        if (cl == null) {
        }
        // resize@83
        cl.array.resize(0);
        // mark@21203
        mark(cl);
      }
    }
    if (status != null) {
      if (cl == null) {
      } else {
        if (cl. == null) {
          cl. = cl;
        }
      }
      // bindHost@6884
      status.bindHost(cl, 0);
    }
    // push@64
    if (cl.obj != null) {
    }
  }

  function getName(): <none> {
    if (this.faction != null) {
      // get@532
      return $Data.faction.byId.get(this.faction).name;
    }
    if (this.singlePlayer != null) {
      // getName@6895
    }
    if (null != null) {
    }
    if (this.customName == null) {
      return $Texts.corpo_dismantled_name;
    }
    // htmlEscape@16268
    return htmlEscape(this.customName, null);
  }

  function canAddMember(): Bool {
    if (this.members != null) {
    }
    if (this.singlePlayer != null) {
      return false;
    }
    // getMaxMembers@6727
    if (this.getMaxMembers() <= this.members.array.length) {
      return false;
    }
    return true;
  }

  function getStorage(_: ent.b.Station): st.CorpoStorage {
    if (this.storages == null) {
    }
    while (this.storages.array.length > 0) {
      reg6++;
      if (this.storages.array.length <= 0) {
        var s = null;
      }
      s = this.storages.array.array[0];
      // check@14
      if (ent.b.$Station.check(s.parentState)) {
      }
      if (null == st) {
        return s;
      }
    }
    return null;
  }

  function newUser(_: st.Player) {
    if (p.nameRef.corpo != null) {
      // thrown@23
      throw thrown("assert")
    }
    var group = 0;
    if (this.groups.array.length == 0) {
      if (new st.CorpoGroup@1832(0) != null) {
        if (this.groups == null) {
        } else {
          if (this.groups. == null) {
            this.groups. = this.groups;
          }
        }
        // bindHost@6884
        new st.CorpoGroup@1832(0).bindHost(this.groups, 0);
      }
      // push@64
      if (this.groups.obj != null) {
      }
    } else {
      if (this.members.array.length > 0) {
      }
      if (this.groups.array.length == 1) {
        var g = new st.CorpoGroup@1832(1);
        // push@64
        if (g.rights.obj != null) {
        }
        if (g != null) {
          if (this.groups == null) {
          } else {
            if (this.groups. == null) {
              this.groups. = this.groups;
            }
          }
          // bindHost@6884
          g.bindHost(this.groups, 0);
        }
        // push@64
        if (this.groups.obj != null) {
        }
        group = 1;
      } else {
        if (this.groups == null) {
        }
        while (this.groups.array.length > 0) {
          reg12++;
          if (this.groups.array.length <= 0) {
            g = null;
          }
          g = this.groups.array.array[0];
          if (g.index > 0) {
            // hasRight@11613
            if (g.hasRight("CorpoDefaultGroup")) {
              group = g.index;
              break;
            }
          }
        }
      }
    }
    if (new st.CorpoMember@12539(p, group) != null) {
      if (this.members == null) {
      } else {
        if (this.members. == null) {
          this.members. = this.members;
        }
      }
      // bindHost@6884
      new st.CorpoMember@12539(p, group).bindHost(this.members, 0);
    }
    // push@64
    if (this.members.obj != null) {
    }
    // set_memberCount@6801
    // set_corpo@11593
    // activity@6738
    this.activity(p, [unknown enum variant]);
    this.__dirtyVisibilityGroups = this.__dirtyVisibilityGroups || 16;
    if (this.__next == null) {
      if (this.__host != null) {
        if (this. == null) {
          this. = this;
        }
        // mark@5248
      }
    }
  }

  function deleteUser(_: st.Player): Bool {
    if (p.nameRef.corpo != this) {
      return false;
    }
    if (this.members.array.length == 1) {
      if (this.ownedBases.array.length <= 0) {
      }
      if (this.ownedShips.array.length > 0) {
        return false;
      }
    }
    if (this.members == null) {
    }
    while (this.members.array.length > 0) {
      reg12++;
      if (this.members.array.length <= 0) {
        var m = null;
      }
      m = this.members.array.array[0];
      if (m.player == p) {
        // remove@74
        if (this.members.array.remove(m)) {
          if (m != null) {
            // unbindHost@6885
            m.unbindHost();
          }
          if (this.members.obj != null) {
          }
        }
        // set_memberCount@6801
        break;
      }
    }
    while (this.activeContracts.array.length > 0) {
      reg12--;
      if (this.activeContracts.array.length <= reg12) {
      }
      // get_isTutorial@20712
      if (this.activeContracts.array.array[reg12].contract.get_isTutorial()) {
        if (this.activeContracts.array.array[reg12].acceptedBy == p) {
          // remove@74
          if (this.activeContracts.array.remove(this.activeContracts.array.array[reg12])) {
            if (this.activeContracts.array.array[reg12] != null) {
              // unbindHost@6885
              this.activeContracts.array.array[reg12].unbindHost();
            }
            if (this.activeContracts.obj != null) {
            }
          }
        }
      }
    }
    // set_corpo@11593
    this.__dirtyVisibilityGroups = this.__dirtyVisibilityGroups || 16;
    if (this.__next == null) {
      if (this.__host != null) {
        if (this. == null) {
          this. = this;
        }
        // mark@5248
      }
    }
    // activity@6738
    this.activity(p, [unknown enum variant]);
    if (this.members.array.length == 0) {
      // closure : <none>@41571
      // destroy@6764
      this.destroy((b: Bool) -> {
      }, null);
    } else {
      if (this.members == null) {
      }
      while (this.members.array.length > 0) {
        reg12++;
        if (this.members.array.length <= 0) {
        }
        if (this.members.array.array[0].group == 0) {
          break;
        }
      }
      if (!true) {
        if (this.members.array.length <= 0) {
        }
        var bestGroup = this.members.array.array[0].group;
        if (this.members == null) {
        }
        while (this.members.array.length > 0) {
          reg14++;
          if (this.members.array.length <= 0) {
            m = null;
          }
          m = this.members.array.array[0];
          if (bestGroup > m.group) {
            bestGroup = m.group;
          }
        }
        if (this.members == null) {
        }
        while (this.members.array.length > 0) {
          reg14++;
          if (this.members.array.length <= 0) {
            m = null;
          }
          m = this.members.array.array[0];
          if (m.group == bestGroup) {
            if (m.obj != null) {
            }
            m.group = 0;
          }
        }
      }
    }
    return true;
  }

  function hasRight(r: st.Player, target: <none>, allowSelf: st.Player, _: other): Bool {
    if (allowSelf == null) {
    }
    if (this.singlePlayer != null) {
      if (false) {
      }
      if (player == this.singlePlayer) {
      }
      return false;
    }
    // getGroup@6718
    var g = this.getGroup(player);
    // hasRight@11613
    if (!g.hasRight(r)) {
      return false;
    }
    if (target != null) {
      // getGroup@6718
      var g2 = this.getGroup(target);
      if (g.index > g2.index) {
        return false;
      }
      if (target == player) {
        if (r != null) {
          if (r.length == 18) {
            // string_compare@2484
          }
        }
        if (string_compare(r.bytes, "CorpoCanDemoteUser", r.length) != 0) {
          if (r != null) {
            if (r.length == 18) {
              // string_compare@2484
            }
          }
          if (string_compare(r.bytes, "CorpoCanRemoveUser", r.length) != 0) {
            if (r != null) {
              if (r.length == 19) {
                // string_compare@2484
              }
            }
          }
        }
        if (string_compare(r.bytes, "CorpoCanPromoteUser", r.length) != 0) {
        } else {
          return false;
          if (g2.index == 0) {
            return false;
          }
        }
      }
    }
    return true;
  }

  function getGroup(_: st.Player): st.CorpoGroup {
    if (p == null) {
      return st.$Corpo.getGroup_NULL_GROUP;
    }
    if (this.members == null) {
    }
    while (this.members.array.length > 0) {
      reg11++;
      if (this.members.array.length <= 0) {
        var m = null;
      }
      m = this.members.array.array[0];
      if (m.player == p) {
        if (this.groups.array.length <= m.group) {
        }
        return this.groups.array.array[m.group];
      }
    }
    return st.$Corpo.getGroup_NULL_GROUP;
  }

  function canAddShip(): Bool {
    // getAttribute@6720
    if (this.getAttribute("MaximumShips") > this.ownedShips.array.length) {
    }
    return false;
  }

  function getAttribute(_: <none>): Float {
    if (this.singlePlayer != null) {
      // getAttribute@6927
      return this.singlePlayer.getAttribute(k);
    }
    // get@532
    var inf = $Data.attribute.byId.get(k);
    if (inf.props.baseCorpoValue != null) {
      if (inf.props.baseCorpoValue != null) {
      }
    }
    var v = if (inf.props.baseValue != null) {
      inf.props.baseValue;
    } else {
      0;
    };
    if (this.unlocked == null) {
    }
    while (this.unlocked.array.length > 0) {
      reg17++;
      if (this.unlocked.array.length <= 0) {
        var l = 0;
      }
      l = this.unlocked.array.bytes[0 << 3];
      // get@1917
      inf = get(l);
      if (inf.unlocks.attributes == null) {
        continue;
      }
      while (inf.unlocks.attributes.length > 0) {
        reg18++;
        if (inf.unlocks.attributes.length <= 0) {
          var a = null;
        }
        a = inf.unlocks.attributes.array[0];
        if (a.attr == k) {
          v = v + a.value;
        }
      }
    }
    return v;
  }

  function spend(reason: Float, _: other): Bool {
    // thrown@23
    throw thrown("assert")
    return false;
    // set___credits@6708
    // sendCredits@37035
    sendCredits(this, -amount, reason);
    return true;
  }

  function asyncSpend(reason: Float, _: other): Bool {
    // thrown@23
    throw thrown("assert")
    return false;
    // thrown@23
    throw thrown("Too large amount for async spending")
    // closure capture
    <construct0>().0 = amount;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@41572
    // immediateTransaction@5037
    this.immediateTransaction((_: other) -> {
      // set___credits@6708
    });
    // sendCredits@37035
    sendCredits(this, -amount, reason);
    return true;
  }

  function addMoney(reason: Float, _: other) {
    // set___credits@6708
    if (reason != null) {
      // sendCredits@37035
      sendCredits(this, amount, reason);
    }
  }

  function asyncAddMoney(reason: Float, _: other) {
    // thrown@23
    throw thrown("assert")
    // closure capture
    <construct0>().0 = amount;
    // closure capture
    <construct0>().1 = reason;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@41573
    // transaction@5082
    this.transaction((_: other) -> {
      // addMoney@6723
      reg0.2.addMoney(reg0.0, reg0.1);
    }, null);
  }

  function isMember(_: st.Player): Bool {
    if (p == null) {
      return false;
    }
    if (this.singlePlayer == p) {
      return true;
    }
    if (p.nameRef.corpo == this) {
    }
    return false;
  }

  function isOwner(_: st.Player): Bool {
    if (p == null) {
      return false;
    }
    if (this.singlePlayer == p) {
      return true;
    }
    // getGroup@6718
    if (this.getGroup(p).index == 0) {
    }
    return false;
  }

  function getMaxMembers(): Int {
    if (this.singlePlayer != null) {
      return 1;
    }
    // getAttribute@6720
    return this.getAttribute("MaximumMembers");
  }

  function getMaxContracts(): Int {
    if (this.singlePlayer != null) {
      return 0;
    }
    // getAttribute@6720
    return this.getAttribute("MaximumContracts");
  }

  function getMaxContractLevel(_: st.Player): Int {
    if (p != null) {
      if (p.selfCorpo.maxContractLevel == 0) {
        return 1;
      }
    }
    return this.maxContractLevel + 1;
  }

  function getContractStatus(cycle: st.CorpoContract, player: Int, _: st.Player): st.CorpoContractStatus {
    if (this.activeContracts == null) {
    }
    while (this.activeContracts.array.length > 0) {
      reg8++;
      if (this.activeContracts.array.length <= 0) {
        var a = null;
      }
      a = this.activeContracts.array.array[0];
      // get_isTutorial@20712
      if (a.contract.get_isTutorial()) {
        if (a.acceptedBy != player) {
          continue;
        }
      }
      if (a.contract == c) {
        if (a.startCycle == cycle) {
          return a;
        }
      }
    }
    return null;
  }

  function hasTransaction(): Bool {
    return true;
  }

  function nextDay() {
    // getCurrentUpkeep@6746
    var upkeep = this.getCurrentUpkeep();
    // set___credits@6708
    // sendCredits@37035
    sendCredits(this, -upkeep, [unknown enum variant]);
    while (this.unlocked.array.length > 0) {
      var i = 0;
      i++;
      if (this.unlocked.array.length <= this.unlocked.array.length - 1 - i) {
      }
      // get@1917
      var p = get(this.unlocked.array.bytes[this.unlocked.array.length - 1 - i << 3]);
      if (p.group == 6) {
        // unlockLicense@6873
        this.unlockLicense(p.id, null);
        break;
      }
    }
    // getAttribute@6720
    var count = this.getAttribute("CorpoLicenseToReput");
    if (count > 0) {
    }
    if (false) {
      var reput = this.licensePoints / $Const.CorpoLicenseToReputConvert;
      if (reput > count) {
        reput = count;
      }
      if (reput > 0) {
        // set_licensePoints@6807
        // set_reputation@6795
      }
    }
  }

  function dailyCheck(_: Function) {
    if (this.singlePlayer != null) {
      return;
    }
    // get_value@15807
    switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
      case 0:
      case 1:
    }
    // getDay@12764
    if (get_value(st.$State.CURRENT_MODE).0.state.getDay() == this.lastDailyCheck) {
      return;
    }
    // closure : <none>@41574
    queueTransaction(this.<none>);
  }

  function getContractCompletionCount(_: st.CorpoContract): Int {
    var count = 0;
    // get_completedContractsThisCycle@6710
    while (this.get_completedContractsThisCycle().length > 0) {
      if (this.get_completedContractsThisCycle().length <= 0) {
        var s = null;
      }
      s = this.get_completedContractsThisCycle().array[0];
      0++;
      if (s.contract == contract) {
        count++;
      }
    }
    return count;
  }

  function networkAllow(prop: Int, client: Int, _: other): Bool {
    if (mode != 1) {
    }
    if (mode == 2) {
      // isMember@6725
      return this.isMember(client);
    }
    return false;
  }

  function playerVisibility(from: other, _: st.Player): Bool {
    if (group == [unknown enum variant]) {
      // isMember@6725
      return this.isMember(from);
    }
    // playerVisibility@5071
    return this.playerVisibility(group, from);
  }

  function logMoneyReason(reason: Float, _: other) {
    // sendCredits@37035
    sendCredits(this, amount, reason);
  }

  function activity(msg: st.Player, _: other) {
    // getTime@418
    var log = {msg: msg, time: now().getTime(), who: p};
    // syncActivity@6857
    this.syncActivity(log);
    // push@64
    if (this.activityLog.length > 100) {
      while (this.activityLog.length > 90) {
        // shift@66
      }
    }
    // setDataModified@5032
    this.setDataModified();
  }

  function addReputation(_: Int) {
    // set_reputation@6795
    // getRanking@6770
    // addSort@21356
    this.getRanking().addSort(this);
  }

  function chat__impl(_: <none>) {
    // closure capture
    <construct0>().0 = msg;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@41575
    // transaction@5082
    this.transaction((_: other) -> {
      // getPlayer@5073
      // activity@6738
      reg0.1.activity(reg0.1.getPlayer(), ChatMessage(reg0.0));
    }, null);
  }

  function syncActivity__impl(_: other) {
    // executeLocalRPC@5060
    if (!this.executeLocalRPC(2)) {
      return;
    }
    if (this.activityLog != null) {
      // push@64
    }
  }

  function editInternalInfos__impl(__return: <none>, _: Function) {
    // getPlayer@5073
    // hasRight@6717
    if (!hasRight(this, this.getPlayer(), "CorpoCanEditInternalInfos", null, null)) {
      __return(false);
      return;
    }
    // closure capture
    <construct0>().0 = text;
    // closure capture
    <construct0>().1 = __return;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@41576
    // transaction@5082
    this.transaction((_: other) -> {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      } else {
        // thrown@23
        throw thrown("Can't access server on client")
      }
      // checkPurity@12689
      // trim@15799
      // set_internalInfos@6792
      if (reg0.2.internalInfos.length == 0) {
        // set_internalInfos@6792
      }
      reg0.1(true);
    }, null);
  }

  function editPublicDescription__impl(__return: <none>, _: Function) {
    // getPlayer@5073
    // isOwner@6726
    if (!this.isOwner(this.getPlayer())) {
      __return(false);
      return;
    }
    // closure capture
    <construct0>().0 = text;
    // closure capture
    <construct0>().1 = __return;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@41577
    // transaction@5082
    this.transaction((_: other) -> {
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      } else {
        // thrown@23
        throw thrown("Can't access server on client")
      }
      // checkPurity@12689
      // trim@15799
      // set_publicDescription@6789
      if (reg0.2.publicDescription.length == 0) {
        // set_publicDescription@6789
      }
      reg0.1(true);
    }, null);
  }

  function addInvite__impl(__return: <none>, _: Function) {
    // canAddMember@6713
    if (this.canAddMember()) {
      // getPlayer@5073
      // hasRight@6717
    }
    if (!hasRight(this, this.getPlayer(), "CorpoCanInvite", null, null)) {
      __return(false);
      return;
    }
    // getPlayer@5073
    var who = this.getPlayer();
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
    } else {
      // thrown@23
      throw thrown("Can't access server on client")
    }
    // closure capture
    <construct0>().0 = __return;
    // closure capture
    <construct0>().1 = who;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@41578
    // searchPlayer@12690
    get_value(st.$State.CURRENT_MODE).0.searchPlayer(userName, (p: other, _: st.Player) -> {
      if (reg1 == null) {
        // notify@6924
        notify(p.1, "GenericMessage", "UserNotFound", null, null);
        p.0(false);
        return;
      }
      if (reg1.nameRef.corpo != null) {
        // notify@6924
        notify(p.1, "Corpo", "AlreadyInCorpo", null, null);
        p.0(false);
        return;
      }
      // closure capture
      <construct0>().0 = p.0;
      // closure capture
      <construct0>().1 = p.1;
      // closure capture
      <construct0>().2 = reg1;
      // closure capture
      <construct0>().3 = p.2;
      // closure : <none>@41579
      // transaction@5082
      p.2.transaction((_: other) -> {
        // clearInvites@6745
        reg0.3.clearInvites();
        if (reg0.3.pendingInvites == null) {
        }
        while (reg0.3.pendingInvites.array.length > 0) {
          reg7++;
          if (reg0.3.pendingInvites.array.length <= 0) {
            var i = null;
          }
          i = reg0.3.pendingInvites.array.array[0];
          // get_player@21058
          if (i.get_player() == reg0.2) {
            reg0.0(true);
            return;
          }
        }
        // push@64
        if (reg0.3.pendingInvites.obj != null) {
        }
        reg0.0(true);
      }, null);
    });
  }

  function clearInvites() {
    while (true) {
      // remove@74
      if (this.pendingInvites.array.remove(null)) {
        if (this.pendingInvites.obj != null) {
        }
      }
      if (!this.pendingInvites.array.remove(null)) {
        break;
      }
    }
    // copy@22559
    if (copy(this.pendingInvites) == null) {
    }
    while (copy(this.pendingInvites).array.length > 0) {
      reg9++;
      if (copy(this.pendingInvites).array.length <= 0) {
        var p = null;
      }
      p = copy(this.pendingInvites).array.array[0];
      // isValid@21059
      if (!p.isValid()) {
        // cancel@21060
        p.cancel();
      }
    }
  }

  function getCurrentUpkeep(): Int {
    var tot = 0;
    if (this.unlocked == null) {
    }
    while (this.unlocked.array.length > 0) {
      reg6++;
      if (this.unlocked.array.length <= 0) {
        var p = 0;
      }
      p = this.unlocked.array.bytes[0 << 3];
      // get@1917
      var inf = get(p);
      if (inf.group == 6) {
        // getUpkeepCost@6747
        tot = tot + this.getUpkeepCost(inf);
      }
    }
    return tot;
  }

  function getUpkeepCost(_: other): Int {
    var ratio = this.members.array.length + $Const.CorpoPermitUpkeepPlayerOffset / 1 + $Const.CorpoPermitUpkeepPlayerOffset;
    // math_pow@620
    var f = math_pow(ratio, $Const.CorpoPermitUpkeepPlayerScalePow);
    return p.cost * $Const.CorpoPermitUpkeepFactor * f;
  }

  function cancelInvite__impl(__return: st.Player, _: Function) {
    // getPlayer@5073
    // hasRight@6717
    if (!hasRight(this, this.getPlayer(), "CorpoCanInvite", null, null)) {
      __return(false);
      return;
    }
    // closure capture
    <construct0>().0 = p;
    // closure capture
    <construct0>().1 = __return;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@41580
    // transaction@5082
    this.transaction((_: other) -> {
      if (reg0.2.pendingInvites == null) {
      }
      while (reg0.2.pendingInvites.array.length > 0) {
        reg7++;
        if (reg0.2.pendingInvites.array.length <= 0) {
          var i = null;
        }
        i = reg0.2.pendingInvites.array.array[0];
        if (i != null) {
          // get_player@21058
        }
        if (null == reg0.0) {
          // cancel@21060
          i.cancel();
          reg0.1(true);
          return;
        }
      }
      reg0.1(false);
    }, null);
  }

  function removeUser__impl(__return: st.Player, _: Function) {
    // getPlayer@5073
    // hasRight@6717
    if (!hasRight(this, this.getPlayer(), "CorpoCanRemoveUser", null, null)) {
      __return(false);
      return;
    }
    // getGroup@6718
    if (this.getGroup(p) != null) {
    }
    // getPlayer@5073
    // getGroup@6718
    if (null != null) {
      if (this.getGroup(this.getPlayer()) != null) {
      }
      if (null != null) {
        if (null > null) {
          __return(false);
          return;
        }
      }
    }
    // getPlayer@5073
    if (p == this.getPlayer()) {
      __return(false);
      return;
    }
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = this;
    alloc_array([missing expr], 2)[1] = p.nameRef;
    // <none>@334
    // closure capture
    <construct0>().0 = p;
    // closure capture
    <construct0>().1 = __return;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@41581
    // transactions@5333
    transactions(<none>(alloc_array([missing expr], 2)), (_: other) -> {
      // deleteUser@6716
      reg0.1(reg0.2.deleteUser(reg0.0));
    }, null);
  }

  function changeUserGroup__impl(newGid: st.Player, __return: Int, _: Function) {
    // getGroup@6718
    var promote = if (this.getGroup(p).index > newGid) {
      true;
    } else {
      false;
    };
    // getPlayer@5073
    if (promote) {
    }
    // hasRight@6717
    if (!hasRight(this, this.getPlayer(), "CorpoCanDemoteUser", p, null)) {
      __return(false);
      return;
    }
    // getPlayer@5073
    // getGroup@6718
    if (this.getGroup(this.getPlayer()).index > newGid) {
      __return(false);
      return;
    }
    // closure capture
    <construct0>().0 = p;
    // closure capture
    <construct0>().1 = newGid;
    // closure capture
    <construct0>().2 = __return;
    // closure capture
    <construct0>().3 = this;
    // closure : <none>@41582
    // transaction@5082
    this.transaction((_: other) -> {
      if (reg0.3.members == null) {
      }
      while (reg0.3.members.array.length > 0) {
        reg7++;
        if (reg0.3.members.array.length <= 0) {
          var m = null;
        }
        m = reg0.3.members.array.array[0];
        if (m.player == reg0.0) {
          if (m.obj != null) {
          }
          m.group = reg0.1;
          break;
        }
      }
      reg0.2(true);
    }, null);
  }

  function adminAddMoney__impl(_: Float) {
    // checkAdminAccess@5069
    this.checkAdminAccess();
    // closure capture
    <construct0>().0 = count;
    // closure capture
    <construct0>().1 = this;
    // closure : <none>@41583
    // transaction@5082
    this.transaction((_: other) -> {
      // set___credits@6708
    }, null);
  }

  function leave__impl(_: Function) {
    // getPlayer@5073
    var p = reg2.getPlayer();
    // getGroup@6718
    if (reg2.getGroup(p).index == 0) {
    }
    if (this.members.array.length > 1) {
      if (this.members == null) {
      }
      while (this.members.array.length > 0) {
        reg8++;
        if (this.members.array.length <= 0) {
        }
        if (this.members.array.array[0].player != p) {
          if (this.members.array.array[0].group == 0) {
            break;
          }
        }
      }
    }
    if (false) {
      // notify@6924
      notify(p, "Corpo", "CorpoCantLeave", null, null);
      __return(false);
      return;
    }
    if (this.singlePlayer != null) {
      __return(false);
      return;
    }
    if (this.members.array.length == 1) {
      if (this.ownedBases.array.length <= 0) {
      }
      if (this.ownedShips.array.length > 0) {
        // notify@6924
        notify(p, "Corpo", "CorpoCantDestroyOwned", null, null);
        __return(false);
        return;
      }
    }
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = reg2;
    alloc_array([missing expr], 2)[1] = p.nameRef;
    // <none>@334
    // closure capture
    <construct0>().0 = __return;
    // closure capture
    <construct0>().1 = p;
    // closure capture
    <construct0>().2 = this;
    // closure : <none>@41584
    // closure : <none>@41585
    // transactions@5333
    transactions(<none>(alloc_array([missing expr], 2)), (_: other) -> {
      // deleteUser@6716
      reg0.0(true);
    }, p.<none>);
  }

  function rename__impl(__return: <none>, _: Function) {
    // getPlayer@5073
    var player = this.getPlayer();
    // isOwner@6726
    if (!this.isOwner(player)) {
      __return(false);
      return;
    }
    // isValidName@20258
    if (!isValidName(name, $Const.CorpoNameLength)) {
      __return(false);
      return;
    }
    var cost = $Const.CorpoRenameCost;
    __return(false);
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
    } else {
      // thrown@23
      throw thrown("Can't access server on client")
    }
    // checkPurity@12689
    if (!get_value(st.$State.CURRENT_MODE).0.checkPurity(name).isPure) {
      __return(false);
      return;
    }
    // getNameKey@11608
    var key = getNameKey(name);
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
    } else {
      // thrown@23
      throw thrown("Can't access server on client")
    }
    // closure capture
    <construct0>().0 = name;
    // closure capture
    <construct0>().1 = __return;
    // closure capture
    <construct0>().2 = player;
    // closure capture
    <construct0>().3 = cost;
    // closure capture
    <construct0>().4 = key;
    // closure capture
    <construct0>().5 = this;
    // closure : <none>@41586
    if ((c: other, _: st.Corpo) -> {
      if (reg1 != null) {
        if (reg1 == c.5) {
        }
        c.1(false);
        return;
      }
      // closure : <none>@41587
      // transaction@5082
      c.5.transaction((_: other) -> {
        // set_customName@6786
        // set_databaseKey@5026
        reg0.1(true);
      }, null);
      // closure : <none>@41588
      // transaction@5082
      c.2.selfCorpo.transaction((_: other) -> {
        // spend@6721
      }, null);
    } == null) {
    } else {
      // closure : <none>@17597
    }
    // search@13005
    search(get_value(st.$State.CURRENT_MODE).0.db, st.$Corpo, key, (c: other, _: st.Corpo) -> {
      if (reg1 != null) {
        if (reg1 == c.5) {
        }
        c.1(false);
        return;
      }
      // closure : <none>@41587
      // transaction@5082
      c.5.transaction((_: other) -> {
        // set_customName@6786
        // set_databaseKey@5026
        reg0.1(true);
      }, null);
      // closure : <none>@41588
      // transaction@5082
      c.2.selfCorpo.transaction((_: other) -> {
        // spend@6721
      }, null);
    }.<none>, null);
  }

  function deleteGroup__impl(__return: Int, _: Function) {
    // getPlayer@5073
    var player = this.getPlayer();
    // isOwner@6726
    if (!this.isOwner(player)) {
      __return(false);
      return;
    }
    // closure capture
    <construct0>().0 = index;
    // closure capture
    <construct0>().1 = __return;
    // closure capture
    <construct0>().2 = player;
    // closure capture
    <construct0>().3 = this;
    // closure : <none>@41589
    // transaction@5082
    this.transaction((_: other) -> {
      if (reg0.3.members == null) {
      }
      while (reg0.3.members.array.length > 0) {
        reg8++;
        if (reg0.3.members.array.length <= 0) {
          var m = null;
        }
        m = reg0.3.members.array.array[0];
        if (m.group == reg0.0) {
          // notify@6924
          notify(reg0.2, "Corpo", "GroupIsUsed", null, null);
          reg0.1(false);
          return;
        }
      }
      if (reg0.3.groups.array.length <= reg0.0) {
      }
      // remove@74
      if (reg0.3.groups.array.remove(reg0.3.groups.array.array[reg0.0])) {
        if (reg0.3.groups.array.array[reg0.0] != null) {
          // unbindHost@6885
          reg0.3.groups.array.array[reg0.0].unbindHost();
        }
        if (reg0.3.groups.obj != null) {
        }
      }
      while (reg0.3.groups.array.length > reg0.0) {
        var i = reg0.0;
        i++;
        if (reg0.3.groups.array.length <= i) {
        }
        if (reg0.3.groups.array.array[i].obj != null) {
        }
        reg0.3.groups.array.array[i].index = reg0.3.groups.array.array[i].index - 1;
      }
      if (reg0.3.members == null) {
      }
      while (reg0.3.members.array.length > 0) {
        reg8++;
        if (reg0.3.members.array.length <= 0) {
          m = null;
        }
        m = reg0.3.members.array.array[0];
        if (m.group > reg0.0) {
          if (m.obj != null) {
          }
          m.group = m.group - 1;
        }
      }
      reg0.1(true);
    }, null);
  }

  function createGroup__impl(__return: <none>, _: Function) {
    // getPlayer@5073
    var player = this.getPlayer();
    // isOwner@6726
    if (!this.isOwner(player)) {
      __return(false);
      return;
    }
    // isValidName@20258
    if (!isValidName(name, null)) {
      __return(false);
      return;
    }
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
    } else {
      // thrown@23
      throw thrown("Can't access server on client")
    }
    // checkPurity@12689
    if (!get_value(st.$State.CURRENT_MODE).0.checkPurity(name).isPure) {
      __return(false);
      return;
    }
    // closure capture
    <construct0>().0 = name;
    // closure capture
    <construct0>().1 = __return;
    // closure capture
    <construct0>().2 = player;
    // closure capture
    <construct0>().3 = this;
    // closure : <none>@41590
    // transaction@5082
    this.transaction((_: other) -> {
      if (reg0.3.groups == null) {
      }
      while (reg0.3.groups.array.length > 0) {
        reg7++;
        if (reg0.3.groups.array.length <= 0) {
          var g = null;
        }
        g = reg0.3.groups.array.array[0];
        if (g.name == reg0.0) {
          // notify@6924
          notify(reg0.2, "Corpo", "GroupInvalidName", null, null);
          reg0.1(false);
          return;
        }
      }
      g = new st.CorpoGroup@1832(reg0.3.groups.array.length);
      if (reg0.3.groups.array.length == 1) {
        // push@64
        if (g.rights.obj != null) {
        }
      }
      if (g.obj != null) {
      }
      g.name = reg0.0;
      if (g != null) {
        if (reg0.3.groups == null) {
        } else {
          if (reg0.3.groups. == null) {
            reg0.3.groups. = reg0.3.groups;
          }
        }
        // bindHost@6884
        g.bindHost(reg0.3.groups, 0);
      }
      // push@64
      if (reg0.3.groups.obj != null) {
      }
      reg0.1(true);
    }, null);
  }

  function promoteGroup__impl(up: Int, __return: Bool, _: Function) {
    // getPlayer@5073
    var player = this.getPlayer();
    // isOwner@6726
    if (!this.isOwner(player)) {
      __return(false);
      return;
    }
    // closure capture
    <construct0>().0 = gid;
    // closure capture
    <construct0>().1 = up;
    // closure capture
    <construct0>().2 = __return;
    // closure capture
    <construct0>().3 = this;
    // closure : <none>@41591
    // transaction@5082
    this.transaction((_: other) -> {
      if (reg0.1) {
      }
      var tid = reg0.0 + 1;
      var g = if (reg0.3.groups.array.length <= reg0.0) {
        null;
      } else {
        reg0.3.groups.array.array[reg0.0];
      };
      var other = if (reg0.3.groups.array.length <= tid) {
        null;
      } else {
        reg0.3.groups.array.array[tid];
      };
      if (other != null) {
        if (reg0.0 != 0) {
        }
      }
      if (tid == 0) {
        reg0.2(false);
        return;
      }
      if (reg0.3.groups.array.length <= tid) {
      }
      if (reg0.3.groups.array.array[tid] != null) {
        // unbindHost@6885
        reg0.3.groups.array.array[tid].unbindHost();
      }
      if (g != null) {
        if (reg0.3.groups == null) {
        } else {
          if (reg0.3.groups. == null) {
            reg0.3.groups. = reg0.3.groups;
          }
        }
        // bindHost@6884
        g.bindHost(reg0.3.groups, 0);
      }
      if (reg0.3.groups.array.length <= tid) {
        // __expand@84
        reg0.3.groups.array.__expand(tid);
      }
      reg0.3.groups.array.array[tid] = g;
      if (reg0.3.groups.obj != null) {
      }
      if (reg0.3.groups.array.length <= reg0.0) {
      }
      if (reg0.3.groups.array.array[reg0.0] != null) {
        // unbindHost@6885
        reg0.3.groups.array.array[reg0.0].unbindHost();
      }
      if (other != null) {
        if (reg0.3.groups == null) {
        } else {
          if (reg0.3.groups. == null) {
            reg0.3.groups. = reg0.3.groups;
          }
        }
        // bindHost@6884
        other.bindHost(reg0.3.groups, 0);
      }
      if (reg0.3.groups.array.length <= reg0.0) {
        // __expand@84
        reg0.3.groups.array.__expand(reg0.0);
      }
      reg0.3.groups.array.array[reg0.0] = other;
      if (reg0.3.groups.obj != null) {
      }
      if (g.obj != null) {
      }
      g.index = tid;
      if (other.obj != null) {
      }
      other.index = reg0.0;
      if (reg0.3.members == null) {
      }
      while (reg0.3.members.array.length > 0) {
        reg9++;
        if (reg0.3.members.array.length <= 0) {
          var m = null;
        }
        m = reg0.3.members.array.array[0];
        if (m.group == reg0.0) {
          if (m.obj != null) {
          }
          m.group = tid;
        }
        if (m.group == tid) {
          if (m.obj != null) {
          }
          m.group = reg0.0;
        }
      }
      reg0.2(true);
    }, null);
  }

  function isRightAvailable(_: <none>): Bool {
    // get@532
    var a = $Data.attribute.byId.get(k);
    if (a.group != 3) {
      return false;
    }
    while ($Data.attribute.all.length > 0) {
      reg10++;
      if ($Data.attribute.all.length <= 0) {
        a = null;
      }
      a = $Data.attribute.all.array[0];
      if (a.props.parentAttribute == k) {
        // getAttribute@6720
        return false;
      }
    }
    return true;
  }

  function editGroup__impl(opts: Int, __return: other, _: Function) {
    // getPlayer@5073
    var player = reg4.getPlayer();
    // isOwner@6726
    if (!reg4.isOwner(player)) {
      __return(false);
      return;
    }
    // alloc_array@333
    if (this.groups.array.length <= gid) {
    }
    alloc_array([missing expr], 1)[0] = this.groups.array.array[gid];
    // <none>@334
    var g = <none>(alloc_array([missing expr], 1));
    var name = null;
    if (opts.name != null) {
      // isValidName@20258
      if (!isValidName(opts.name, null)) {
        // notify@6924
        notify(player, "Corpo", "GroupInvalidName", null, null);
        __return(false);
        return;
      }
      if (this.groups == null) {
      }
      while (this.groups.array.length > 0) {
        reg16++;
        if (this.groups.array.length <= 0) {
          var g2 = null;
        }
        g2 = this.groups.array.array[0];
        if (g.length <= 0) {
        }
        if (g2 != g.array[0]) {
          // getName@11612
          if (g2.getName() == opts.name) {
            // notify@6924
            notify(player, "Corpo", "GroupInvalidName", null, null);
            __return(false);
            return;
          }
        }
      }
      // get_value@15807
      if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      } else {
        // thrown@23
        throw thrown("Can't access server on client")
      }
      // checkPurity@12689
      if (!get_value(st.$State.CURRENT_MODE).0.checkPurity(opts.name).isPure) {
        // notify@6924
        notify(player, "Corpo", "GroupInvalidName", null, null);
        __return(false);
        return;
      }
      name = opts.name;
    }
    // closure capture
    <construct0>().0 = gid;
    // closure capture
    <construct0>().1 = opts;
    // closure capture
    <construct0>().2 = __return;
    // closure capture
    <construct0>().3 = g;
    // closure capture
    <construct0>().4 = name;
    // closure capture
    <construct0>().5 = this;
    // closure : <none>@41592
    // transaction@5082
    reg4.transaction((_: other) -> {
      if (reg0.5.groups.array.length <= reg0.0) {
      }
      if (reg0.3.length <= 0) {
        // __expand@84
        reg0.3.__expand(0);
      }
      reg0.3.array[0] = reg0.5.groups.array.array[reg0.0];
      if (reg0.4 != null) {
        if (reg0.4 == "") {
        }
        if (reg0.3.length <= 0) {
        }
        if (reg0.3.array[0].obj != null) {
          if (reg0.3.length <= 0) {
          }
          if (reg0.3.length <= 0) {
          }
        }
        if (reg0.3.length <= 0) {
        }
        reg0.3.array[0].name = reg0.4;
      }
      if (reg0.1.rights != null) {
        if (reg0.0 != 0) {
          // alloc_array@333
          // <none>@334
          var out = <none>(alloc_array([missing expr], 0));
          while (reg0.1.rights.length > 0) {
            if (reg0.1.rights.length <= 0) {
              var r = null;
            }
            r = reg0.1.rights.array[0];
            0++;
            // isRightAvailable@6757
            if (reg0.5.isRightAvailable(r)) {
              // indexOf@75
              if (0 > out.indexOf(r, null)) {
                // push@64
              }
            }
          }
          if (reg0.3.length <= 0) {
          }
          // hasRight@11613
          if (reg0.3.array[0].hasRight("CorpoDefaultGroup")) {
            // indexOf@75
            if (0 > out.indexOf("CorpoDefaultGroup", null)) {
              // push@64
            }
          }
          if (out == null) {
          }
          if (reg0.3.length <= 0) {
          }
          if (reg0.3.array[0].obj != null) {
            if (reg0.3.length <= 0) {
            }
            if (reg0.3.length <= 0) {
            }
          }
          if (reg0.3.length <= 0) {
          }
          if (reg0.3.array[0].rights != null) {
            if (reg0.3.length <= 0) {
            }
            // unbindHost@6885
            reg0.3.array[0].rights.unbindHost();
          }
          if (reg0.3.length <= 0) {
          }
          reg0.3.array[0].rights = new hxbit.ArrayProxyData@935(out);
          if (new hxbit.ArrayProxyData@935(out) != null) {
            if (reg0.3.length <= 0) {
            }
            if (reg0.3.array[0] == null) {
            } else {
              if (reg0.3.array[0]. == null) {
                reg0.3.array[0]. = reg0.3.array[0];
              }
            }
            // bindHost@6884
            new hxbit.ArrayProxyData@935(out).bindHost(reg0.3.array[0], 0);
          }
          if (reg0.3.length <= 0) {
          }
          // hasRight@11613
          if (reg0.3.array[0].hasRight("CorpoDefaultGroup")) {
            if (reg0.5.groups == null) {
            }
            while (reg0.5.groups.array.length > 0) {
              reg7++;
              if (reg0.5.groups.array.length <= 0) {
                var g2 = null;
              }
              g2 = reg0.5.groups.array.array[0];
              if (g2.index != 0) {
                if (g2.index != reg0.0) {
                  // remove@74
                  if (g2.rights.array.remove("CorpoDefaultGroup")) {
                    if (g2.rights.obj != null) {
                    }
                  }
                }
              }
            }
          }
        }
      }
      reg0.2(true);
    }, null);
  }

  function transferCredits__impl(toPlayer: Float, __return: st.Player, _: Function) {
    // alloc_bytes@14396
    alloc_bytes(8)[0 << 3] = amount;
    0++;
    // allocF64@57
    amount = allocF64(alloc_bytes(8), 1);
    if (amount.length <= 0) {
    }
    // getPlayer@5073
    // hasRight@6717
    if (hasRight(this, this.getPlayer(), "CorpoCanTransferCredits", null, null)) {
      // isMember@6725
    }
    if (!this.isMember(toPlayer)) {
      __return(false);
      return;
    }
    if (amount.length <= 0) {
    }
    // getPlayer@5073
    if (toPlayer != this.getPlayer()) {
      __return(false);
      return;
    }
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = this;
    alloc_array([missing expr], 2)[1] = toPlayer.selfCorpo;
    // <none>@334
    // closure capture
    <construct0>().0 = amount;
    // closure capture
    <construct0>().1 = toPlayer;
    // closure capture
    <construct0>().2 = __return;
    // closure capture
    <construct0>().3 = this;
    // closure : <none>@41593
    // transactions@5333
    transactions(<none>(alloc_array([missing expr], 2)), (_: other) -> {
      if (reg0.0.length <= 0) {
      }
      var from = reg0.1.selfCorpo;
      var to = reg0.3;
      if (reg0.0.length <= 0) {
      }
      if (reg0.0.length <= 0) {
        // __expand@196
        reg0.0.__expand(0);
      }
      reg0.0.bytes[0 << 3] = -reg0.0.bytes[0 << 3];
      from = reg0.3;
      to = reg0.1.selfCorpo;
      if (reg0.0.length <= 0) {
      }
      reg0.2(false);
      if (reg0.0.length <= 0) {
      }
      // set___credits@6708
      if (reg0.0.length <= 0) {
      }
      // set___credits@6708
      reg0.2(true);
    }, null);
  }

  function checkTransferAsset(fromPlayer: st.State, toPlayer: st.Player, _: st.Player): other {
    var to = if (toPlayer == null) {
      // isMember@6725
      if (!this.isMember(fromPlayer)) {
        return InvalidAction("GenericMessage", "AccessDenied", null);
      }
      var from = fromPlayer.selfCorpo;
      this;
    } else {
      // hasRight@6717
      if (hasRight(to, fromPlayer, "CorpoCanTransferAssets", null, null)) {
        // isMember@6725
      }
      if (!to.isMember(toPlayer)) {
        return InvalidAction("GenericMessage", "AccessDenied", null);
      }
      from = to;
      toPlayer.selfCorpo;
    };
    // check@14
    var base = if (ent.$SpaceBase.check(asset)) {
      asset;
    } else {
      null;
    };
    if (base != null) {
      // indexOf@75
      if (0 <= from.ownedBases.array.indexOf(base, null)) {
        // getAttribute@6720
        return InvalidAction("Corpo", "TransferTooManyBases", null);
        if (toPlayer != null) {
          if (base.buildings == null) {
          }
          while (base.buildings.array.length > 0) {
            reg22++;
            if (base.buildings.array.length <= 0) {
              var b = null;
            }
            b = base.buildings.array.array[0];
            if (b.configFlags && 1 << 14 != 0) {
              // getName@5656
              return InvalidAction("Corpo", "TransferUnauthorizedBuilding", {name: b.getName()});
            }
          }
        }
        return null;
      }
    }
    // check@14
    var ship = if (ent.$Ship.check(asset)) {
      asset;
    } else {
      null;
    };
    if (ship != null) {
      // indexOf@75
      if (0 <= from.ownedShips.array.indexOf(ship, null)) {
        // getAttribute@6720
        return InvalidAction("Corpo", "TransferTooManyShips", null);
        if (from.ownedShips.array.length == 1) {
          if (from.singlePlayer != null) {
            return InvalidAction("Corpo", "CantTransferLastShip", null);
          }
        }
        if (to.singlePlayer != null) {
          if (ship.lastUser != null) {
          }
          if (null == ship) {
          }
          if (null != null) {
          }
        }
        if (false) {
          if (ship.lastUser != null) {
          }
          if (null == ship) {
          }
          if (null != to.singlePlayer) {
          }
        }
        if (false) {
          if (ship.lastUser != null) {
          }
          if (null == ship) {
          }
          // getName@6895
          return InvalidAction("Corpo", "CantTransferShipInUse", {name: null.getName()});
        }
        return null;
      }
    }
    return InvalidAction("GenericMessage", "OperationFailed", null);
  }

  function rpcTransferAsset__impl(toPlayer: st.State, __return: st.Player, _: Function) {
    if (asset == null) {
      __return(false);
      return;
    }
    // getPlayer@5073
    var fromPlayer = this.getPlayer();
    var to = if (toPlayer == null) {
      // isMember@6725
      if (!this.isMember(fromPlayer)) {
        __return(false);
        return;
      }
      var from = fromPlayer.selfCorpo;
      this;
    } else {
      // hasRight@6717
      if (hasRight(to, fromPlayer, "CorpoCanTransferAssets", null, null)) {
        // isMember@6725
      }
      if (!to.isMember(toPlayer)) {
        __return(false);
        return;
      }
      from = to;
      toPlayer.selfCorpo;
    };
    if (asset.<field22>()) {
      // closure : <none>@41594
      // serverTransferAsset@6763
      from.serverTransferAsset(asset, to, __return.<none>);
    } else {
      // serverBroadcast@14278
      $Main.CNX.serverBroadcast(CorpoTransferAsset(asset.__uid, from.__uid, to.__uid), null);
      var timeoutSeconds = 10;
      var retryPeriodSeconds = 1;
      // math_round@16697
      var maxTries = math_round(timeoutSeconds / retryPeriodSeconds);
      // alloc_bytes@14396
      alloc_bytes(4)[0 << 2] = 0;
      0++;
      // allocI32@53
      var tries = allocI32(alloc_bytes(4), 1);
      // alloc_array@333
      alloc_array([missing expr], 1)[0] = null;
      // <none>@334
      var poll = <none>(alloc_array([missing expr], 1));
      // closure capture
      <construct0>().0 = asset;
      // closure capture
      <construct0>().1 = __return;
      // closure capture
      <construct0>().2 = to;
      // closure capture
      <construct0>().3 = retryPeriodSeconds;
      // closure capture
      <construct0>().4 = maxTries;
      // closure capture
      <construct0>().5 = tries;
      // closure capture
      <construct0>().6 = poll;
      // closure : <none>@41595
      if (poll.length <= 0) {
        // __expand@84
        poll.__expand(0);
      }
      poll.array[0] = (_: other) -> {
        // ownsAsset@6762
        if (reg0.2.ownsAsset(reg0.0)) {
          reg0.1(true);
          return;
        }
        if (reg0.5.length <= 0) {
          // __expand@332
          reg0.5.__expand(0);
        }
        reg0.5.bytes[0 << 2]++;
        reg0.5.bytes[0 << 2] = reg0.5.bytes[0 << 2];
        if (reg0.5.length <= 0) {
        }
        if (reg0.5.bytes[0 << 2] > reg0.4) {
          reg0.1(false);
          return;
        }
        if (reg0.6.length <= 0) {
        }
        // delay@2867
      };
      if (poll.length <= 0) {
      }
      poll.array[0]();
    }
  }

  function ownsAsset(_: st.State): Bool {
    // check@14
    var ship = if (ent.$Ship.check(asset)) {
      asset;
    } else {
      null;
    };
    if (ship != null) {
      // contains@73
      return this.ownedShips.array.contains(ship);
    }
    // check@14
    var base = if (ent.$SpaceBase.check(asset)) {
      asset;
    } else {
      null;
    };
    if (base != null) {
      // contains@73
      return this.ownedBases.array.contains(base);
    }
    return false;
  }

  function serverTransferAsset(to: st.State, onDone: st.Corpo, _: Function) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = false;
    // <none>@334
    var success = <none>(alloc_array([missing expr], 1));
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = this;
    alloc_array([missing expr], 2)[1] = to;
    // <none>@334
    // closure capture
    <construct0>().0 = asset;
    // closure capture
    <construct0>().1 = to;
    // closure capture
    <construct0>().2 = this;
    // closure capture
    <construct0>().3 = success;
    // closure : <none>@41596
    // closure capture
    <construct0>().0 = asset;
    // closure capture
    <construct0>().1 = onDone;
    // closure capture
    <construct0>().2 = success;
    // closure : <none>@41597
    // transactions@5333
    transactions(<none>(alloc_array([missing expr], 2)), (_: other) -> {
      if (!reg0.0.<field22>()) {
        // __add__@21
        new dynobj@10325()["fileName"] = "src/lib/Error.hx";
        new dynobj@10325()["lineNumber"] = 101;
        new dynobj@10325()["className"] = "lib.Error";
        new dynobj@10325()["methodName"] = "logError";
        trace("[ERROR] " + "Should change ownership on the asset's server");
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
        logError("spacecraft", getVersion(), "Should change ownership on the asset's server", false, new dynobj@10325(), null, null);
        return;
      }
      if (reg0.0.parentState != reg0.2) {
        // __add__@21
        new dynobj@10325()["fileName"] = "src/lib/Error.hx";
        new dynobj@10325()["lineNumber"] = 101;
        new dynobj@10325()["className"] = "lib.Error";
        new dynobj@10325()["methodName"] = "logError";
        trace("[ERROR] " + "Can't transfer asset not owned by corpo");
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
        logError("spacecraft", getVersion(), "Can't transfer asset not owned by corpo", false, new dynobj@10325(), null, null);
        return;
      }
      // check@14
      var base = if (ent.$SpaceBase.check(reg0.0)) {
        reg0.0;
      } else {
        null;
      };
      if (base != null) {
        // indexOf@75
        if (0 <= reg0.2.ownedBases.array.indexOf(base, null)) {
          // getAttribute@6720
          return;
          // isOverBuildLimit@17170
          if (base.isOverBuildLimit(reg0.1)) {
            return;
          }
          if (reg0.1.singlePlayer != null) {
            if (base.buildings == null) {
            }
            while (base.buildings.array.length > 0) {
              reg29++;
              if (base.buildings.array.length <= 0) {
                var b = null;
              }
              b = base.buildings.array.array[0];
              if (b.configFlags && 1 << 14 != 0) {
                return;
              }
            }
          }
          // set_parentState@5027
          // remove@74
          if (reg0.2.ownedBases.array.remove(base)) {
            if (reg0.2.ownedBases.obj != null) {
            }
          }
          // indexOf@75
          if (0 > reg0.1.ownedBases.array.indexOf(base, null)) {
            // push@64
            if (reg0.1.ownedBases.obj != null) {
            }
          }
          // broadcastSync@5035
          base.broadcastSync();
          // onTransfer@17167
          base.onTransfer(reg0.2, reg0.1);
          if (reg0.3.length <= 0) {
            // __expand@84
            reg0.3.__expand(0);
          }
          reg0.3.array[0] = true;
          return;
        }
      }
      // check@14
      var ship = if (ent.$Ship.check(reg0.0)) {
        reg0.0;
      } else {
        null;
      };
      if (ship != null) {
        // indexOf@75
        if (0 <= reg0.2.ownedShips.array.indexOf(ship, null)) {
          // getAttribute@6720
          return;
          if (reg0.2.ownedShips.array.length == 1) {
            if (reg0.2.singlePlayer != null) {
              return;
            }
          }
          if (reg0.1.singlePlayer != null) {
            if (ship.lastUser != null) {
            }
            if (null == ship) {
            }
            if (null != null) {
            }
          }
          if (false) {
            if (ship.lastUser != null) {
            }
            if (null == ship) {
            }
            if (null != reg0.1.singlePlayer) {
            }
          }
          if (false) {
            return;
          }
          // set_parentState@5027
          // remove@74
          if (reg0.2.ownedShips.array.remove(ship)) {
            if (reg0.2.ownedShips.obj != null) {
            }
          }
          // indexOf@75
          if (0 > reg0.1.ownedShips.array.indexOf(ship, null)) {
            // push@64
            if (reg0.1.ownedShips.obj != null) {
            }
          }
          // broadcastSync@5035
          ship.broadcastSync();
          if (reg0.3.length <= 0) {
            // __expand@84
            reg0.3.__expand(0);
          }
          reg0.3.array[0] = true;
          return;
        }
      }
    }, (_: other) -> {
      if (reg0.2.length <= 0) {
      }
      if (reg0.2.array[0]) {
        // check@14
        var sb = if (ent.$SpaceBase.check(reg0.0)) {
          reg0.0;
        } else {
          null;
        };
        if (sb != null) {
          // cancelRoutesForOwnershipChange@17449
          sb.spaceRoutes.cancelRoutesForOwnershipChange();
        }
      }
      if (reg0.2.length <= 0) {
      }
      reg0.1(reg0.2.array[0]);
    });
  }

  function destroy(ntry: Function, _: other) {
    ntry = if (ntry == null) {
      0;
    } else {
      ntry;
    };
    // alloc_bytes@14396
    alloc_bytes(4)[0 << 2] = ntry;
    0++;
    // allocI32@53
    ntry = allocI32(alloc_bytes(4), 1);
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = reg10;
    // <none>@334
    var trans = <none>(alloc_array([missing expr], 1));
    if (this.ownedBases == null) {
    }
    while (this.ownedBases.array.length > 0) {
      reg7++;
      if (this.ownedBases.array.length <= 0) {
        var b = null;
      }
      b = this.ownedBases.array.array[0];
      // push@64
      var hubRefs = b.spaceRoutes.references;
      if (hubRefs == null) {
      }
      while (hubRefs.array.length > 0) {
        reg8++;
        if (hubRefs.array.length <= 0) {
          var hub = null;
        }
        hub = hubRefs.array.array[0];
        // indexOf@75
        if (0 > trans.indexOf(hub, null)) {
          // push@64
        }
      }
    }
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = false;
    // <none>@334
    var wait = <none>(alloc_array([missing expr], 1));
    // closure capture
    <construct0>().0 = onDone;
    // closure capture
    <construct0>().1 = ntry;
    // closure capture
    <construct0>().2 = wait;
    // closure capture
    <construct0>().3 = this;
    // closure : <none>@41598
    // closure capture
    <construct0>().0 = onDone;
    // closure capture
    <construct0>().1 = wait;
    // closure : <none>@41600
    // transactions@5333
    transactions(trans, (_: other) -> {
      if (reg0.3.ownedBases == null) {
      }
      while (reg0.3.ownedBases.array.length > 0) {
        reg7++;
        if (reg0.3.ownedBases.array.length <= 0) {
          var b = null;
        }
        b = reg0.3.ownedBases.array.array[0];
        // isCurrentServer@17120
        if (!b.isCurrentServer()) {
          // serverBroadcast@14278
          $Main.CNX.serverBroadcast([unknown enum variant], b.__uid);
          if (reg0.2.length <= 0) {
            // __expand@84
            reg0.2.__expand(0);
          }
          reg0.2.array[0] = true;
        }
      }
      if (reg0.2.length <= 0) {
      }
      if (reg0.2.array[0]) {
        if (reg0.1.length <= 0) {
        }
        if (reg0.1.bytes[0 << 2] > 4) {
          // __add__@21
          new dynobj@10325()["fileName"] = "src/lib/Error.hx";
          new dynobj@10325()["lineNumber"] = 101;
          new dynobj@10325()["className"] = "lib.Error";
          new dynobj@10325()["methodName"] = "logError";
          trace("[ERROR] " + "Failed to destroy corpo");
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
          logError("spacecraft", getVersion(), "Failed to destroy corpo", false, new dynobj@10325(), null, null);
          reg0.0(false);
          return;
        }
        // closure : <none>@41599
        // delay@2867
        return;
      }
      // copy@22559
      if (copy(reg0.3.ownedBases) == null) {
      }
      while (copy(reg0.3.ownedBases).array.length > 0) {
        reg7++;
        if (copy(reg0.3.ownedBases).array.length <= 0) {
          b = null;
        }
        b = copy(reg0.3.ownedBases).array.array[0];
        // doAbandon@17151
        b.doAbandon();
      }
      // copy@22559
      if (copy(reg0.3.ownedShips) == null) {
      }
      while (copy(reg0.3.ownedShips).array.length > 0) {
        reg7++;
        if (copy(reg0.3.ownedShips).array.length <= 0) {
          var s = null;
        }
        s = copy(reg0.3.ownedShips).array.array[0];
        // remove@5078
        s.remove();
      }
      // remove@5078
      reg0.3.remove();
    }, (_: other) -> {
      if (reg0.1.length <= 0) {
      }
      if (!reg0.1.array[0]) {
        reg0.0(true);
      }
    });
  }

  function set_unlocked(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.unlocked != v) {
      // networkSetBit@5031
      this.networkSetBit(21);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 21);
      }
    }
    this.unlocked = v;
    this._unlocked = null;
    if (this.__host != null) {
      if (this.__host.syncingProperties) {
        // get_value@15807
        if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
          // closure : updatePermitsChanges@6766
          // delay@2867
        }
      }
    }
    return v;
  }

  function updatePermitsChanges() {
    // get_value@15807
    if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
      if (this.storages == null) {
      }
      while (this.storages.array.length > 0) {
        reg7++;
        if (this.storages.array.length <= 0) {
        }
        // isCurrentServer@5034
        if (this.storages.array.array[0].isCurrentServer()) {
          // updateCapacity@20820
          this.storages.array.array[0].updateCapacity();
        }
      }
    }
  }

  function hasLicense(_: <none>): Bool {
    if (this._unlocked == null) {
      if (this.unlocked == null) {
      }
      while (this.unlocked.array.length > 0) {
        reg8++;
        if (this.unlocked.array.length <= 0) {
          var p = 0;
        }
        p = this.unlocked.array.bytes[0 << 3];
        // get@1917
        if (get(p) != null) {
        }
        // set@533
        new haxe.ds.StringMap@137().set(null, true);
      }
      this._unlocked = new haxe.ds.StringMap@137();
    }
    // exists@534
    return this._unlocked.exists(l);
  }

  function checkLicenseRequirement(p: st.Player, _: other): other {
    if (p.group != 6) {
      if (p.group != 5) {
        return InvalidAction("GenericMessage", "OperationFailed", null);
      }
    }
    if (p.group == 5) {
      // hasLicense@6767
      if (this.hasLicense(p.id)) {
        return InvalidAction("GenericMessage", "OperationFailed", null);
      }
      // hasRight@6717
      if (!hasRight(this, player, "CorpoCanSpendLP", null, null)) {
        return InvalidAction("GenericMessage", "NoCorpoRight", null);
      }
    } else {
      // hasRight@6717
      if (!hasRight(this, player, "CorpoCanManagePermits", null, null)) {
        return InvalidAction("GenericMessage", "NoCorpoRight", null);
      }
    }
    while (p.requires.length > 0) {
      reg5++;
      if (p.requires.length <= 0) {
        var r = null;
      }
      r = p.requires.array[0];
      if (r.permit != null) {
        // hasLicense@6767
        if (!this.hasLicense(r.permit)) {
          // get_permit@1934
          // formatPermit@20772
          return InvalidAction("Corpo", "MissingPermitRequires", {name: formatPermit(get_permit(r))});
        }
      }
    }
    return null;
  }

  function unlockLicense__impl(__return: <none>, _: Function) {
    // getPlayer@5073
    var player = this.getPlayer();
    // closure capture
    <construct0>().0 = l;
    // closure capture
    <construct0>().1 = __return;
    // closure capture
    <construct0>().2 = player;
    // closure capture
    <construct0>().3 = this;
    // closure : <none>@41601
    // transaction@5082
    this.transaction((_: other) -> {
      // get@532
      var inf = $Data.permit.byId.get(reg0.0);
      if (inf.group == 6) {
        // hasLicense@6767
        if (reg0.3.hasLicense(reg0.0)) {
          var isReq = false;
          if (reg0.3.unlocked == null) {
          }
          while (reg0.3.unlocked.array.length > 0) {
            reg10++;
            if (reg0.3.unlocked.array.length <= 0) {
              var p = 0;
            }
            p = reg0.3.unlocked.array.bytes[0 << 3];
            // get@1917
            while (get(p).requires.length > 0) {
              reg16++;
              if (get(p).requires.length <= 0) {
                var req = null;
              }
              req = get(p).requires.array[0];
              if (req.permit == reg0.0) {
                isReq = true;
              }
            }
          }
          if (isReq) {
            reg0.1(false);
            return;
          }
          // addMoney@6723
          reg0.3.addMoney(inf.cost * $Const.CorpoPermitRefundFactor, Permit(reg0.0));
          // fromKind@1919
          // remove@109
          if (reg0.3.unlocked.array.remove(fromKind(reg0.0))) {
            if (reg0.3.unlocked.obj != null) {
            }
          }
          reg0.3._unlocked = null;
          // updatePermitsChanges@6766
          reg0.3.updatePermitsChanges();
          reg0.1(true);
          return;
        }
      }
      // checkLicenseRequirement@6768
      if (reg0.3.checkLicenseRequirement(reg0.2, inf) != null) {
        reg0.1(false);
        return;
      }
      if (inf.group == 5) {
        if (inf.cost > reg0.3.licensePoints) {
          reg0.1(false);
          return;
        }
        // set_licensePoints@6807
      } else {
        reg0.1(false);
        return;
        // spend@6721
      }
      // fromKind@1919
      // push@98
      if (reg0.3.unlocked.obj != null) {
      }
      reg0.3._unlocked = null;
      // updatePermitsChanges@6766
      reg0.3.updatePermitsChanges();
      // notify@11429
      reg0.2.progress.notify(PermitUnlock(inf.id));
      reg0.1(true);
    }, null);
  }

  function getRanking(): st.CorpoRanking {
    // get_value@15807
    switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
      case 0:
      case 1:
    }
    if (get_value(st.$State.CURRENT_MODE).0.state.quadrant.rankings.array.length <= this.rankingTier) {
    }
    return get_value(st.$State.CURRENT_MODE).0.state.quadrant.rankings.array.array[this.rankingTier];
  }

  function adminAddValue__impl(value: <none>, __return: Int, _: Function) {
    // checkAdminAccess@5069
    this.checkAdminAccess();
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = this;
    // getRanking@6770
    alloc_array([missing expr], 2)[1] = this.getRanking();
    // <none>@334
    // closure capture
    <construct0>().0 = item;
    // closure capture
    <construct0>().1 = value;
    // closure capture
    <construct0>().2 = __return;
    // closure capture
    <construct0>().3 = this;
    // closure : <none>@41602
    // transactions@5333
    transactions(<none>(alloc_array([missing expr], 2)), (_: other) -> {
      if (reg0.0 != null) {
        if (reg0.0.length == 12) {
          // string_compare@2484
        }
      }
      if (string_compare(reg0.0.bytes, "CorpoCredits", reg0.0.length) != 0) {
        if (reg0.0 != null) {
          if (reg0.0.length == 15) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(reg0.0.bytes, "CorpoReputation", reg0.0.length) != 0) {
        if (reg0.0 != null) {
          if (reg0.0.length == 13) {
            // string_compare@2484
          }
        }
      }
      if (string_compare(reg0.0.bytes, "LicensePoints", reg0.0.length) != 0) {
        reg0.2(false);
        return;
        // set___credits@6708
      } else {
        // addReputation@6739
        reg0.3.addReputation(reg0.1);
        // set_licensePoints@6807
      }
      reg0.2(true);
    }, null);
  }

  function getCLID(): Int {
    return st.$Corpo.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@5039
    this.serialize(__ctx);
    // doSerialize@11609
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
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = {name: "msg", opt: false, type: PEnum("st.CorpoLogMessage")};
    alloc_array([missing expr], 3)[1] = {name: "time", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[2] = {name: "who", opt: false, type: PSerializable("st.Player")};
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
    // push@64
    // push@64
    // push@64
    // push@64
    // isClassFinal@5224
    schema.isFinal = isClassFinal(st.$Corpo.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@5102
    this.markReferences(mark, from);
    if (this.singlePlayer != null) {
      // markReferences@6925
      this.singlePlayer.markReferences(mark, from);
    }
    if (from == null) {
      if (this.members != null) {
        if (this.members == null) {
        }
        while (this.members.array.length > 0) {
          reg5++;
          if (this.members.array.length <= 0) {
            var __val = null;
          }
          __val = this.members.array.array[0];
          if (__val != null) {
            // markReferences@20058
            __val.markReferences(mark, from);
          }
        }
      }
      if (this.groups != null) {
        if (this.groups == null) {
        }
        while (this.groups.array.length > 0) {
          reg5++;
          if (this.groups.array.length <= 0) {
            __val = null;
          }
          __val = this.groups.array.array[0];
          if (__val != null) {
            // markReferences@11620
            __val.markReferences(mark, from);
          }
        }
      }
      if (this.ownedShips != null) {
        if (this.ownedShips == null) {
        }
        while (this.ownedShips.array.length > 0) {
          reg5++;
          if (this.ownedShips.array.length <= 0) {
            __val = null;
          }
          __val = this.ownedShips.array.array[0];
          if (__val != null) {
            // markReferences@9119
            __val.markReferences(mark, from);
          }
        }
      }
      if (this.ownedBases != null) {
        if (this.ownedBases == null) {
        }
        while (this.ownedBases.array.length > 0) {
          reg5++;
          if (this.ownedBases.array.length <= 0) {
            __val = null;
          }
          __val = this.ownedBases.array.array[0];
          if (__val != null) {
            // markReferences@17197
            __val.markReferences(mark, from);
          }
        }
      }
      if (this.pendingInvites != null) {
        if (this.pendingInvites == null) {
        }
        while (this.pendingInvites.array.length > 0) {
          reg5++;
          if (this.pendingInvites.array.length <= 0) {
            __val = null;
          }
          __val = this.pendingInvites.array.array[0];
          if (__val != null) {
            // markReferences@21065
            __val.markReferences(mark, from);
          }
        }
      }
      if (this.activeContracts != null) {
        if (this.activeContracts == null) {
        }
        while (this.activeContracts.array.length > 0) {
          reg5++;
          if (this.activeContracts.array.length <= 0) {
            __val = null;
          }
          __val = this.activeContracts.array.array[0];
          if (__val != null) {
            // markReferences@20705
            __val.markReferences(mark, from);
          }
        }
      }
      if (this._completedContractsThisCycle != null) {
        if (this._completedContractsThisCycle == null) {
        }
        while (this._completedContractsThisCycle.array.length > 0) {
          reg5++;
          if (this._completedContractsThisCycle.array.length <= 0) {
            __val = null;
          }
          __val = this._completedContractsThisCycle.array.array[0];
          if (__val != null) {
            // markReferences@20705
            __val.markReferences(mark, from);
          }
        }
      }
      if (this.activityLog != null) {
        while (this.activityLog.length > 0) {
          if (this.activityLog.length <= 0) {
            __val = null;
          }
          __val = this.activityLog.array[0];
          0++;
          if (__val != null) {
            if (__val.msg != null) {
              // doMarkReferences@36203
              doMarkReferences(__val.msg, mark, from);
            }
            if (__val.who != null) {
              // markReferences@6925
              __val.who.markReferences(mark, from);
            }
          }
        }
      }
      if (this.storages != null) {
        if (this.storages == null) {
        }
        while (this.storages.array.length > 0) {
          reg5++;
          if (this.storages.array.length <= 0) {
            __val = null;
          }
          __val = this.storages.array.array[0];
          if (__val != null) {
            // markReferences@20836
            __val.markReferences(mark, from);
          }
        }
      }
    } else {
      if (from == null) {
      } else {
        // hi64get@14398
      }
      var groups = hi64get(from, this.__uid);
      if (groups && 1 != 0) {
      }
      if (groups && 16 != 0) {
        if (this.members != null) {
          if (this.members == null) {
          }
          while (this.members.array.length > 0) {
            reg6++;
            if (this.members.array.length <= 0) {
              __val = null;
            }
            __val = this.members.array.array[0];
            if (__val != null) {
              // markReferences@20058
              __val.markReferences(mark, from);
            }
          }
        }
        if (this.groups != null) {
          if (this.groups == null) {
          }
          while (this.groups.array.length > 0) {
            reg6++;
            if (this.groups.array.length <= 0) {
              __val = null;
            }
            __val = this.groups.array.array[0];
            if (__val != null) {
              // markReferences@11620
              __val.markReferences(mark, from);
            }
          }
        }
        if (this.ownedShips != null) {
          if (this.ownedShips == null) {
          }
          while (this.ownedShips.array.length > 0) {
            reg6++;
            if (this.ownedShips.array.length <= 0) {
              __val = null;
            }
            __val = this.ownedShips.array.array[0];
            if (__val != null) {
              // markReferences@9119
              __val.markReferences(mark, from);
            }
          }
        }
        if (this.ownedBases != null) {
          if (this.ownedBases == null) {
          }
          while (this.ownedBases.array.length > 0) {
            reg6++;
            if (this.ownedBases.array.length <= 0) {
              __val = null;
            }
            __val = this.ownedBases.array.array[0];
            if (__val != null) {
              // markReferences@17197
              __val.markReferences(mark, from);
            }
          }
        }
        if (this.pendingInvites != null) {
          if (this.pendingInvites == null) {
          }
          while (this.pendingInvites.array.length > 0) {
            reg6++;
            if (this.pendingInvites.array.length <= 0) {
              __val = null;
            }
            __val = this.pendingInvites.array.array[0];
            if (__val != null) {
              // markReferences@21065
              __val.markReferences(mark, from);
            }
          }
        }
        if (this.activeContracts != null) {
          if (this.activeContracts == null) {
          }
          while (this.activeContracts.array.length > 0) {
            reg6++;
            if (this.activeContracts.array.length <= 0) {
              __val = null;
            }
            __val = this.activeContracts.array.array[0];
            if (__val != null) {
              // markReferences@20705
              __val.markReferences(mark, from);
            }
          }
        }
        if (this._completedContractsThisCycle != null) {
          if (this._completedContractsThisCycle == null) {
          }
          while (this._completedContractsThisCycle.array.length > 0) {
            reg6++;
            if (this._completedContractsThisCycle.array.length <= 0) {
              __val = null;
            }
            __val = this._completedContractsThisCycle.array.array[0];
            if (__val != null) {
              // markReferences@20705
              __val.markReferences(mark, from);
            }
          }
        }
        if (this.activityLog != null) {
          while (this.activityLog.length > 0) {
            if (this.activityLog.length <= 0) {
              __val = null;
            }
            __val = this.activityLog.array[0];
            0++;
            if (__val != null) {
              if (__val.msg != null) {
                // doMarkReferences@36203
                doMarkReferences(__val.msg, mark, from);
              }
              if (__val.who != null) {
                // markReferences@6925
                __val.who.markReferences(mark, from);
              }
            }
          }
        }
        if (this.storages != null) {
          if (this.storages == null) {
          }
          while (this.storages.array.length > 0) {
            reg6++;
            if (this.storages.array.length <= 0) {
              __val = null;
            }
            __val = this.storages.array.array[0];
            if (__val != null) {
              // markReferences@20836
              __val.markReferences(mark, from);
            }
          }
        }
      }
    }
  }

  function clearReferences(_: Int) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // clearReferences@5042
    this.clearReferences(mark);
    if (this.singlePlayer != null) {
      if (this.singlePlayer.__mark && -2147483648 != 0) {
        // set_singlePlayer@6783
      } else {
        // clearReferences@7001
        this.singlePlayer.clearReferences(mark);
      }
    }
    var __arr = this.members;
    if (__arr != null) {
      if (__arr == null) {
      }
      while (__arr.array.length > 0) {
        if (__arr.array.length <= 0) {
          var __val = null;
        }
        __val = __arr.array.array[0];
        var i = 0;
        i++;
        if (__val != null) {
          // clearReferences@20059
          __val.clearReferences(mark);
        }
      }
    }
    __arr = this.groups;
    if (__arr != null) {
      if (__arr == null) {
      }
      while (__arr.array.length > 0) {
        if (__arr.array.length <= 0) {
          __val = null;
        }
        __val = __arr.array.array[0];
        i = 0;
        i++;
        if (__val != null) {
          // clearReferences@11621
          __val.clearReferences(mark);
        }
      }
    }
    __arr = this.ownedShips;
    if (__arr != null) {
      if (__arr == null) {
      }
      while (__arr.array.length > 0) {
        if (__arr.array.length <= 0) {
          __val = null;
        }
        __val = __arr.array.array[0];
        i = 0;
        i++;
        if (__val != null) {
          if (__val.__mark && -2147483648 != 0) {
            if (__arr.array.length <= i) {
              // __expand@84
              __arr.array.__expand(i);
            }
            __arr.array.array[i] = null;
            if (__arr.obj != null) {
            }
          }
          // clearReferences@9120
          __val.clearReferences(mark);
        }
      }
    }
    __arr = this.ownedBases;
    if (__arr != null) {
      if (__arr == null) {
      }
      while (__arr.array.length > 0) {
        if (__arr.array.length <= 0) {
          __val = null;
        }
        __val = __arr.array.array[0];
        i = 0;
        i++;
        if (__val != null) {
          if (__val.__mark && -2147483648 != 0) {
            if (__arr.array.length <= i) {
              // __expand@84
              __arr.array.__expand(i);
            }
            __arr.array.array[i] = null;
            if (__arr.obj != null) {
            }
          }
          // clearReferences@17198
          __val.clearReferences(mark);
        }
      }
    }
    __arr = this.pendingInvites;
    if (__arr != null) {
      if (__arr == null) {
      }
      while (__arr.array.length > 0) {
        if (__arr.array.length <= 0) {
          __val = null;
        }
        __val = __arr.array.array[0];
        i = 0;
        i++;
        if (__val != null) {
          if (__val.__mark && -2147483648 != 0) {
            if (__arr.array.length <= i) {
              // __expand@84
              __arr.array.__expand(i);
            }
            __arr.array.array[i] = null;
            if (__arr.obj != null) {
            }
          }
          // clearReferences@21066
          __val.clearReferences(mark);
        }
      }
    }
    __arr = this.activeContracts;
    if (__arr != null) {
      if (__arr == null) {
      }
      while (__arr.array.length > 0) {
        if (__arr.array.length <= 0) {
          __val = null;
        }
        __val = __arr.array.array[0];
        i = 0;
        i++;
        if (__val != null) {
          // clearReferences@20706
          __val.clearReferences(mark);
        }
      }
    }
    __arr = this._completedContractsThisCycle;
    if (__arr != null) {
      if (__arr == null) {
      }
      while (__arr.array.length > 0) {
        if (__arr.array.length <= 0) {
          __val = null;
        }
        __val = __arr.array.array[0];
        i = 0;
        i++;
        if (__val != null) {
          // clearReferences@20706
          __val.clearReferences(mark);
        }
      }
    }
    __arr = this.activityLog;
    if (__arr != null) {
      while (__arr.length > 0) {
        if (__arr.length <= 0) {
          __val = null;
        }
        __val = __arr.array[0];
        i = 0;
        i++;
        if (__val != null) {
          // doClearReferences@36204
          var _e = doClearReferences(__val.msg, mark);
          if (_e != __val.msg) {
            __val.msg = _e;
          }
          if (__val.who != null) {
            if (__val.who.__mark && -2147483648 != 0) {
              __val.who = null;
            }
            // clearReferences@7001
            __val.who.clearReferences(mark);
          }
        }
      }
    }
    __arr = this.storages;
    if (__arr != null) {
      if (__arr == null) {
      }
      while (__arr.array.length > 0) {
        if (__arr.array.length <= 0) {
          __val = null;
        }
        __val = __arr.array.array[0];
        i = 0;
        i++;
        if (__val != null) {
          if (__val.__mark && -2147483648 != 0) {
            if (__arr.array.length <= i) {
              // __expand@84
              __arr.array.__expand(i);
            }
            __arr.array.array[i] = null;
            if (__arr.obj != null) {
            }
          }
          // clearReferences@20837
          __val.clearReferences(mark);
        }
      }
    }
  }

  function unserializeInit() {
    // unserializeInit@4996
    this.unserializeInit();
    // set_reputation@6795
    // set_rankingTier@6798
    // set_memberCount@6801
    // set_licensePoints@6807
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
          // bindHost@6884
          <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
        }
      }
    }
    // set_members@6810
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
          // bindHost@6884
          <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
        }
      }
    }
    // set_groups@6813
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_ownedShips@6821
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_ownedBases@6824
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_pendingInvites@6827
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
          // bindHost@6884
          <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
        }
      }
    }
    // set_activeContracts@6830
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
          // bindHost@6884
          <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
        }
      }
    }
    // set__completedContractsThisCycle@6833
    // alloc_array@333
    // <none>@334
    // set_activityLog@6836
    // alloc_bytes@14396
    // allocGUID@59
    if (allocGUID(alloc_bytes(0), 0) == null) {
    }
    // set_unlocked@6765
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_storages@6844
    // set_lastDailyCheck@6847
    // set_totalMarketBuy@6850
    // set_totalMarketSell@6853
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@5072
    this.unserialize(__ctx);
    // doUnserialize@11610
    doUnserialize(__ctx, this);
  }

  function __net_mark_faction(_: <none>): <none> {
    if (this.faction != v) {
      // networkSetBit@5031
      this.networkSetBit(1);
    }
    return v;
  }

  function set_faction(_: <none>): <none> {
    if (this.faction != v) {
      // networkSetBit@5031
      this.networkSetBit(1);
    }
    this.faction = v;
    return v;
  }

  function get_networkPropFaction(): Int {
    return 1;
  }

  function __net_mark_singlePlayer(_: st.Player): st.Player {
    if (this.singlePlayer != v) {
      // networkSetBit@5031
      this.networkSetBit(2);
    }
    return v;
  }

  function set_singlePlayer(_: st.Player): st.Player {
    if (this.singlePlayer != v) {
      // networkSetBit@5031
      this.networkSetBit(2);
    }
    this.singlePlayer = v;
    return v;
  }

  function get_networkPropSinglePlayer(): Int {
    return 2;
  }

  function __net_mark_customName(_: <none>): <none> {
    if (this.customName != v) {
      // networkSetBit@5031
      this.networkSetBit(3);
    }
    return v;
  }

  function set_customName(_: <none>): <none> {
    if (this.customName != v) {
      // networkSetBit@5031
      this.networkSetBit(3);
    }
    this.customName = v;
    return v;
  }

  function get_networkPropCustomName(): Int {
    return 3;
  }

  function __net_mark_publicDescription(_: <none>): <none> {
    if (this.publicDescription != v) {
      // networkSetBit@5031
      this.networkSetBit(4);
    }
    return v;
  }

  function set_publicDescription(_: <none>): <none> {
    if (this.publicDescription != v) {
      // networkSetBit@5031
      this.networkSetBit(4);
    }
    this.publicDescription = v;
    return v;
  }

  function get_networkPropPublicDescription(): Int {
    return 4;
  }

  function __net_mark_internalInfos(_: <none>): <none> {
    if (this.internalInfos != v) {
      // networkSetBit@5031
      this.networkSetBit(5);
    }
    return v;
  }

  function set_internalInfos(_: <none>): <none> {
    if (this.internalInfos != v) {
      // networkSetBit@5031
      this.networkSetBit(5);
    }
    this.internalInfos = v;
    return v;
  }

  function get_networkPropInternalInfos(): Int {
    return 5;
  }

  function __net_mark_reputation(_: Int): Int {
    if (this.reputation != v) {
      // networkSetBit@5031
      this.networkSetBit(6);
    }
    return v;
  }

  function set_reputation(_: Int): Int {
    if (this.reputation != v) {
      // networkSetBit@5031
      this.networkSetBit(6);
    }
    this.reputation = v;
    return v;
  }

  function get_networkPropReputation(): Int {
    return 6;
  }

  function __net_mark_rankingTier(_: Int): Int {
    if (this.rankingTier != v) {
      // networkSetBit@5031
      this.networkSetBit(7);
    }
    return v;
  }

  function set_rankingTier(_: Int): Int {
    if (this.rankingTier != v) {
      // networkSetBit@5031
      this.networkSetBit(7);
    }
    this.rankingTier = v;
    return v;
  }

  function get_networkPropRankingTier(): Int {
    return 7;
  }

  function __net_mark_memberCount(_: Int): Int {
    if (this.memberCount != v) {
      // networkSetBit@5031
      this.networkSetBit(8);
    }
    return v;
  }

  function set_memberCount(_: Int): Int {
    if (this.memberCount != v) {
      // networkSetBit@5031
      this.networkSetBit(8);
    }
    this.memberCount = v;
    return v;
  }

  function get_networkPropMemberCount(): Int {
    return 8;
  }

  function __net_mark_maxContractLevel(_: Int): Int {
    if (this.maxContractLevel != v) {
      // networkSetBit@5031
      this.networkSetBit(9);
    }
    return v;
  }

  function set_maxContractLevel(_: Int): Int {
    if (this.maxContractLevel != v) {
      // networkSetBit@5031
      this.networkSetBit(9);
    }
    this.maxContractLevel = v;
    return v;
  }

  function get_networkPropMaxContractLevel(): Int {
    return 9;
  }

  function __net_mark_licensePoints(_: Int): Int {
    if (this.licensePoints != v) {
      // networkSetBit@5031
      this.networkSetBit(10);
    }
    return v;
  }

  function set_licensePoints(_: Int): Int {
    if (this.licensePoints != v) {
      // networkSetBit@5031
      this.networkSetBit(10);
    }
    this.licensePoints = v;
    return v;
  }

  function get_networkPropLicensePoints(): Int {
    return 10;
  }

  function __net_mark_members(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.members != v) {
      // networkSetBit@5031
      this.networkSetBit(11);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        v.obj = this;
        v.bit = 11;
      }
    }
    return v;
  }

  function set_members(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.members != v) {
      // networkSetBit@5031
      this.networkSetBit(11);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        v.obj = this;
        v.bit = 11;
      }
    }
    this.members = v;
    return v;
  }

  function get_networkPropMembers(): Int {
    return 11;
  }

  function __net_mark_groups(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.groups != v) {
      // networkSetBit@5031
      this.networkSetBit(12);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        v.obj = this;
        v.bit = 12;
      }
    }
    return v;
  }

  function set_groups(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.groups != v) {
      // networkSetBit@5031
      this.networkSetBit(12);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        v.obj = this;
        v.bit = 12;
      }
    }
    this.groups = v;
    return v;
  }

  function get_networkPropGroups(): Int {
    return 12;
  }

  function __net_mark___credits(_: other): other {
    if (this.__credits != v) {
      // networkSetBit@5031
      this.networkSetBit(13);
    }
    return v;
  }

  function get_networkProp__credits(): Int {
    return 13;
  }

  function __net_mark_currentDebt(_: Int): Int {
    if (this.currentDebt != v) {
      // networkSetBit@5031
      this.networkSetBit(14);
    }
    return v;
  }

  function set_currentDebt(_: Int): Int {
    if (this.currentDebt != v) {
      // networkSetBit@5031
      this.networkSetBit(14);
    }
    this.currentDebt = v;
    return v;
  }

  function get_networkPropCurrentDebt(): Int {
    return 14;
  }

  function __net_mark_ownedShips(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.ownedShips != v) {
      // networkSetBit@5031
      this.networkSetBit(15);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 15);
      }
    }
    return v;
  }

  function set_ownedShips(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.ownedShips != v) {
      // networkSetBit@5031
      this.networkSetBit(15);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 15);
      }
    }
    this.ownedShips = v;
    return v;
  }

  function get_networkPropOwnedShips(): Int {
    return 15;
  }

  function __net_mark_ownedBases(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.ownedBases != v) {
      // networkSetBit@5031
      this.networkSetBit(16);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 16);
      }
    }
    return v;
  }

  function set_ownedBases(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.ownedBases != v) {
      // networkSetBit@5031
      this.networkSetBit(16);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 16);
      }
    }
    this.ownedBases = v;
    return v;
  }

  function get_networkPropOwnedBases(): Int {
    return 16;
  }

  function __net_mark_pendingInvites(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.pendingInvites != v) {
      // networkSetBit@5031
      this.networkSetBit(17);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 17);
      }
    }
    return v;
  }

  function set_pendingInvites(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.pendingInvites != v) {
      // networkSetBit@5031
      this.networkSetBit(17);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 17);
      }
    }
    this.pendingInvites = v;
    return v;
  }

  function get_networkPropPendingInvites(): Int {
    return 17;
  }

  function __net_mark_activeContracts(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.activeContracts != v) {
      // networkSetBit@5031
      this.networkSetBit(18);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        v.obj = this;
        v.bit = 18;
      }
    }
    return v;
  }

  function set_activeContracts(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.activeContracts != v) {
      // networkSetBit@5031
      this.networkSetBit(18);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        v.obj = this;
        v.bit = 18;
      }
    }
    this.activeContracts = v;
    return v;
  }

  function get_networkPropActiveContracts(): Int {
    return 18;
  }

  function __net_mark__completedContractsThisCycle(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this._completedContractsThisCycle != v) {
      // networkSetBit@5031
      this.networkSetBit(19);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        v.obj = this;
        v.bit = 19;
      }
    }
    return v;
  }

  function set__completedContractsThisCycle(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this._completedContractsThisCycle != v) {
      // networkSetBit@5031
      this.networkSetBit(19);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        v.obj = this;
        v.bit = 19;
      }
    }
    this._completedContractsThisCycle = v;
    return v;
  }

  function get_networkProp_completedContractsThisCycle(): Int {
    return 19;
  }

  function __net_mark_activityLog(_: hl.types.ArrayObj): hl.types.ArrayObj {
    if (this.activityLog != v) {
      // networkSetBit@5031
      this.networkSetBit(20);
    }
    return v;
  }

  function set_activityLog(_: hl.types.ArrayObj): hl.types.ArrayObj {
    if (this.activityLog != v) {
      // networkSetBit@5031
      this.networkSetBit(20);
    }
    this.activityLog = v;
    return v;
  }

  function get_networkPropActivityLog(): Int {
    return 20;
  }

  function __net_mark_unlocked(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.unlocked != v) {
      // networkSetBit@5031
      this.networkSetBit(21);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 21);
      }
    }
    return v;
  }

  function get_networkPropUnlocked(): Int {
    return 21;
  }

  function __net_mark_completedContracts(_: Int): Int {
    if (this.completedContracts != v) {
      // networkSetBit@5031
      this.networkSetBit(22);
    }
    return v;
  }

  function set_completedContracts(_: Int): Int {
    if (this.completedContracts != v) {
      // networkSetBit@5031
      this.networkSetBit(22);
    }
    this.completedContracts = v;
    return v;
  }

  function get_networkPropCompletedContracts(): Int {
    return 22;
  }

  function __net_mark_storages(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.storages != v) {
      // networkSetBit@5031
      this.networkSetBit(23);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 23);
      }
    }
    return v;
  }

  function set_storages(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.storages != v) {
      // networkSetBit@5031
      this.networkSetBit(23);
      if (v != null) {
        if (this. == null) {
          this. = this;
        }
        // bindHost@6884
        v.bindHost(this, 23);
      }
    }
    this.storages = v;
    return v;
  }

  function get_networkPropStorages(): Int {
    return 23;
  }

  function __net_mark_lastDailyCheck(_: Int): Int {
    if (this.lastDailyCheck != v) {
      // networkSetBit@5031
      this.networkSetBit(24);
    }
    return v;
  }

  function set_lastDailyCheck(_: Int): Int {
    if (this.lastDailyCheck != v) {
      // networkSetBit@5031
      this.networkSetBit(24);
    }
    this.lastDailyCheck = v;
    return v;
  }

  function get_networkPropLastDailyCheck(): Int {
    return 24;
  }

  function __net_mark_totalMarketBuy(_: Float): Float {
    if (this.totalMarketBuy != v) {
      // networkSetBit@5031
      this.networkSetBit(25);
    }
    return v;
  }

  function set_totalMarketBuy(_: Float): Float {
    if (this.totalMarketBuy != v) {
      // networkSetBit@5031
      this.networkSetBit(25);
    }
    this.totalMarketBuy = v;
    return v;
  }

  function get_networkPropTotalMarketBuy(): Int {
    return 25;
  }

  function __net_mark_totalMarketSell(_: Float): Float {
    if (this.totalMarketSell != v) {
      // networkSetBit@5031
      this.networkSetBit(26);
    }
    return v;
  }

  function set_totalMarketSell(_: Float): Float {
    if (this.totalMarketSell != v) {
      // networkSetBit@5031
      this.networkSetBit(26);
    }
    this.totalMarketSell = v;
    return v;
  }

  function get_networkPropTotalMarketSell(): Int {
    return 26;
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
      case 4:
        // networkSetBit@5031
        this.networkSetBit(4);
      case 5:
        // networkSetBit@5031
        this.networkSetBit(5);
      case 6:
        // networkSetBit@5031
        this.networkSetBit(6);
      case 7:
        // networkSetBit@5031
        this.networkSetBit(7);
      case 8:
        // networkSetBit@5031
        this.networkSetBit(8);
      case 9:
        // networkSetBit@5031
        this.networkSetBit(9);
      case 10:
        // networkSetBit@5031
        this.networkSetBit(10);
      case 11:
        // networkSetBit@5031
        this.networkSetBit(11);
      case 12:
        // networkSetBit@5031
        this.networkSetBit(12);
      case 13:
        // networkSetBit@5031
        this.networkSetBit(13);
      case 14:
        // networkSetBit@5031
        this.networkSetBit(14);
      case 15:
        // networkSetBit@5031
        this.networkSetBit(15);
      case 16:
        // networkSetBit@5031
        this.networkSetBit(16);
      case 17:
        // networkSetBit@5031
        this.networkSetBit(17);
      case 18:
        // networkSetBit@5031
        this.networkSetBit(18);
      case 19:
        // networkSetBit@5031
        this.networkSetBit(19);
      case 20:
        // networkSetBit@5031
        this.networkSetBit(20);
      case 21:
        // networkSetBit@5031
        this.networkSetBit(21);
      case 22:
        // networkSetBit@5031
        this.networkSetBit(22);
      case 23:
        // networkSetBit@5031
        this.networkSetBit(23);
      case 24:
        // networkSetBit@5031
        this.networkSetBit(24);
      case 25:
        // networkSetBit@5031
        this.networkSetBit(25);
      case 26:
        // networkSetBit@5031
        this.networkSetBit(26);
    }
  }

  function chat(_: <none>) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@6735
      if (!this.networkAllow(1, 1, this.__host.self.ownerObject)) {
        // networkGetName@6881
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 1, null)) {
          continue;
        }
        // addString@5139
        this.__host.clients.array[0].ctx.addString(msg);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 1, null));
      }
      return;
    }
    // chat__impl@6740
    this.chat__impl(msg);
  }

  function syncActivity(_: other) {
    if (this.__host == null) {
      return;
    }
    if (this.__host.isAuth) {
      if (reg2. == null) {
        reg2. = reg2;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(reg2, 2);
      this.__host.totalSentBytes();
      this.__host.isDispatching = true;
      while (this.__host.clients.length > 0) {
        if (this.__host.clients.length <= 0) {
        }
        reg12++;
        // networkAllow@6735
        if (this.networkAllow(2, 2, this.__host.clients.array[0].ownerObject)) {
          if (this.__host.clients.array[0] == null) {
            if (this.__host.isAuth) {
            }
          }
          this.__host.ctx = this.__host.clients.array[0].ctx;
          this.__host.targetClient = this.__host.clients.array[0];
          if (this == null) {
          }
          if (this. == null) {
            this. = this;
          }
          // beginRPC@5263
          if (0 <= beginRPC(this.__host, this.__host.ctx, this, 2, null)) {
            if (l == null) {
              // addByte@5118
              this.__host.ctx.addByte(0);
            }
            if (l.msg != null) {
            }
            if (l.who != null) {
            }
            // addInt@5121
            this.__host.ctx.addInt(0 || 1 || 2 + 1);
            if (0 || 1 || 2 && 1 != 0) {
              // set@533
              this.__host.ctx.usedEnums.set("st.CorpoLogMessage", true);
              // doSerialize@36200
              doSerialize(this.__host.ctx, l.msg);
            }
            // addFloat@5124
            this.__host.ctx.addFloat(l.time);
            if (0 || 1 || 2 && 2 != 0) {
              if (l.who == null) {
              }
              if (l.who. == null) {
                l.who. = l.who;
              }
              // addKnownRef@5305
              this.__host.ctx.addKnownRef(l.who);
            }
            // endRPC@5264
            this.__host.endRPC(this.__host.ctx, beginRPC(this.__host, this.__host.ctx, this, 2, null));
            if (!this.__host.isAuth) {
              // flushSend@5284
              this.__host.flushSend();
            }
          }
        }
      }
      this.__host.isDispatching = false;
      if (this.__host.targetClient == null) {
        if (this.__host.isAuth) {
        }
      }
      this.__host.ctx = this.__host.targetClient.ctx;
      this.__host.targetClient = this.__host.targetClient;
      // networkAllow@6735
      if (reg2.networkAllow(2, 2, this.__host.self.ownerObject)) {
        // syncActivity__impl@6741
        reg2.syncActivity__impl(l);
      }
    } else {
      // networkAllow@6735
      if (!reg2.networkAllow(6, 2, this.__host.self.ownerObject)) {
        // networkGetName@6881
        var fieldName = reg2.networkGetName(2, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (reg2. == null) {
        reg2. = reg2;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(reg2, 2);
      while (this.__host.clients.length > 0) {
        if (this.__host.clients.length <= 0) {
        }
        0++;
        if (this.__host.targetClient != null) {
          if (this.__host.targetClient != this.__host.clients.array[0]) {
            continue;
          }
        }
        if (reg2. == null) {
          reg2. = reg2;
        }
        // beginRPC@5263
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, reg2, 2, null)) {
          continue;
        }
        if (l == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
        }
        if (l.msg != null) {
        }
        if (l.who != null) {
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(0 || 1 || 2 + 1);
        if (0 || 1 || 2 && 1 != 0) {
          // set@533
          this.__host.clients.array[0].ctx.usedEnums.set("st.CorpoLogMessage", true);
          // doSerialize@36200
          doSerialize(this.__host.clients.array[0].ctx, l.msg);
        }
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(l.time);
        if (0 || 1 || 2 && 2 != 0) {
          if (l.who == null) {
          }
          if (l.who. == null) {
            l.who. = l.who;
          }
          // addKnownRef@5305
          this.__host.clients.array[0].ctx.addKnownRef(l.who);
        }
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, reg2, 2, null));
      }
    }
  }

  function editInternalInfos(onResult: <none>, _: Function) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = onResult;
    // <none>@334
    onResult = <none>(alloc_array([missing expr], 1));
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@6735
      if (!this.networkAllow(1, 3, this.__host.self.ownerObject)) {
        // networkGetName@6881
        var fieldName = this.networkGetName(3, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 3);
      // closure : <none>@41603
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 3, onResult.<none>.<none>)) {
          continue;
        }
        // addString@5139
        this.__host.clients.array[0].ctx.addString(text);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 3, onResult.<none>.<none>));
      }
      return;
    }
    if (onResult.length <= 0) {
    }
    if (onResult.array[0] == null) {
      // closure : <none>@41604
      if (onResult.length <= 0) {
        // __expand@84
        onResult.__expand(0);
      }
      onResult.array[0] = (_: Bool) -> {
      };
    }
    if (onResult.length <= 0) {
    }
    // editInternalInfos__impl@6742
    this.editInternalInfos__impl(text, onResult.array[0]);
  }

  function editPublicDescription(onResult: <none>, _: Function) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = onResult;
    // <none>@334
    onResult = <none>(alloc_array([missing expr], 1));
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@6735
      if (!this.networkAllow(1, 4, this.__host.self.ownerObject)) {
        // networkGetName@6881
        var fieldName = this.networkGetName(4, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 4);
      // closure : <none>@41605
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 4, onResult.<none>.<none>)) {
          continue;
        }
        // addString@5139
        this.__host.clients.array[0].ctx.addString(text);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 4, onResult.<none>.<none>));
      }
      return;
    }
    if (onResult.length <= 0) {
    }
    if (onResult.array[0] == null) {
      // closure : <none>@41606
      if (onResult.length <= 0) {
        // __expand@84
        onResult.__expand(0);
      }
      onResult.array[0] = (_: Bool) -> {
      };
    }
    if (onResult.length <= 0) {
    }
    // editPublicDescription__impl@6743
    this.editPublicDescription__impl(text, onResult.array[0]);
  }

  function addInvite(onResult: <none>, _: Function) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = onResult;
    // <none>@334
    onResult = <none>(alloc_array([missing expr], 1));
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@6735
      if (!this.networkAllow(1, 5, this.__host.self.ownerObject)) {
        // networkGetName@6881
        var fieldName = this.networkGetName(5, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 5);
      // closure : <none>@41607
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 5, onResult.<none>.<none>)) {
          continue;
        }
        // addString@5139
        this.__host.clients.array[0].ctx.addString(userName);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 5, onResult.<none>.<none>));
      }
      return;
    }
    if (onResult.length <= 0) {
    }
    if (onResult.array[0] == null) {
      // closure : <none>@41608
      if (onResult.length <= 0) {
        // __expand@84
        onResult.__expand(0);
      }
      onResult.array[0] = (_: Bool) -> {
      };
    }
    if (onResult.length <= 0) {
    }
    // addInvite__impl@6744
    this.addInvite__impl(userName, onResult.array[0]);
  }

  function cancelInvite(onResult: st.Player, _: Function) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = onResult;
    // <none>@334
    onResult = <none>(alloc_array([missing expr], 1));
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@6735
      if (!this.networkAllow(1, 6, this.__host.self.ownerObject)) {
        // networkGetName@6881
        var fieldName = this.networkGetName(6, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 6);
      // closure : <none>@41609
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 6, onResult.<none>.<none>)) {
          continue;
        }
        if (p == null) {
        }
        if (p. == null) {
          p. = p;
        }
        // addKnownRef@5305
        this.__host.clients.array[0].ctx.addKnownRef(p);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 6, onResult.<none>.<none>));
      }
      return;
    }
    if (onResult.length <= 0) {
    }
    if (onResult.array[0] == null) {
      // closure : <none>@41610
      if (onResult.length <= 0) {
        // __expand@84
        onResult.__expand(0);
      }
      onResult.array[0] = (_: Bool) -> {
      };
    }
    if (onResult.length <= 0) {
    }
    // cancelInvite__impl@6748
    this.cancelInvite__impl(p, onResult.array[0]);
  }

  function removeUser(onResult: st.Player, _: Function) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = onResult;
    // <none>@334
    onResult = <none>(alloc_array([missing expr], 1));
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@6735
      if (!this.networkAllow(1, 7, this.__host.self.ownerObject)) {
        // networkGetName@6881
        var fieldName = this.networkGetName(7, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 7);
      // closure : <none>@41611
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 7, onResult.<none>.<none>)) {
          continue;
        }
        if (p == null) {
        }
        if (p. == null) {
          p. = p;
        }
        // addKnownRef@5305
        this.__host.clients.array[0].ctx.addKnownRef(p);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 7, onResult.<none>.<none>));
      }
      return;
    }
    if (onResult.length <= 0) {
    }
    if (onResult.array[0] == null) {
      // closure : <none>@41612
      if (onResult.length <= 0) {
        // __expand@84
        onResult.__expand(0);
      }
      onResult.array[0] = (_: Bool) -> {
      };
    }
    if (onResult.length <= 0) {
    }
    // removeUser__impl@6749
    this.removeUser__impl(p, onResult.array[0]);
  }

  function changeUserGroup(newGid: st.Player, onResult: Int, _: Function) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = onResult;
    // <none>@334
    onResult = <none>(alloc_array([missing expr], 1));
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@6735
      if (!this.networkAllow(1, 8, this.__host.self.ownerObject)) {
        // networkGetName@6881
        var fieldName = this.networkGetName(8, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 8);
      // closure : <none>@41613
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 8, onResult.<none>.<none>)) {
          continue;
        }
        if (p == null) {
        }
        if (p. == null) {
          p. = p;
        }
        // addKnownRef@5305
        this.__host.clients.array[0].ctx.addKnownRef(p);
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(newGid);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 8, onResult.<none>.<none>));
      }
      return;
    }
    if (onResult.length <= 0) {
    }
    if (onResult.array[0] == null) {
      // closure : <none>@41614
      if (onResult.length <= 0) {
        // __expand@84
        onResult.__expand(0);
      }
      onResult.array[0] = (_: Bool) -> {
      };
    }
    if (onResult.length <= 0) {
    }
    // changeUserGroup__impl@6750
    this.changeUserGroup__impl(p, newGid, onResult.array[0]);
  }

  function adminAddMoney(_: Float) {
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@6735
      if (!this.networkAllow(1, 9, this.__host.self.ownerObject)) {
        // networkGetName@6881
        var fieldName = this.networkGetName(9, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 9);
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 9, null)) {
          continue;
        }
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(count);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 9, null));
      }
      return;
    }
    // adminAddMoney__impl@6751
    this.adminAddMoney__impl(count);
  }

  function leave(_: Function) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = onResult;
    // <none>@334
    onResult = <none>(alloc_array([missing expr], 1));
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@6735
      if (!this.networkAllow(1, 10, this.__host.self.ownerObject)) {
        // networkGetName@6881
        var fieldName = this.networkGetName(10, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 10);
      // closure : <none>@41615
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 10, onResult.<none>.<none>)) {
          continue;
        }
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 10, onResult.<none>.<none>));
      }
      return;
    }
    if (onResult.length <= 0) {
    }
    if (onResult.array[0] == null) {
      // closure : <none>@41616
      if (onResult.length <= 0) {
        // __expand@84
        onResult.__expand(0);
      }
      onResult.array[0] = (_: Bool) -> {
      };
    }
    if (onResult.length <= 0) {
    }
    // leave__impl@6752
    this.leave__impl(onResult.array[0]);
  }

  function rename(onResult: <none>, _: Function) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = onResult;
    // <none>@334
    onResult = <none>(alloc_array([missing expr], 1));
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@6735
      if (!this.networkAllow(1, 11, this.__host.self.ownerObject)) {
        // networkGetName@6881
        var fieldName = this.networkGetName(11, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 11);
      // closure : <none>@41617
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 11, onResult.<none>.<none>)) {
          continue;
        }
        // addString@5139
        this.__host.clients.array[0].ctx.addString(name);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 11, onResult.<none>.<none>));
      }
      return;
    }
    if (onResult.length <= 0) {
    }
    if (onResult.array[0] == null) {
      // closure : <none>@41618
      if (onResult.length <= 0) {
        // __expand@84
        onResult.__expand(0);
      }
      onResult.array[0] = (_: Bool) -> {
      };
    }
    if (onResult.length <= 0) {
    }
    // rename__impl@6753
    this.rename__impl(name, onResult.array[0]);
  }

  function deleteGroup(onResult: Int, _: Function) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = onResult;
    // <none>@334
    onResult = <none>(alloc_array([missing expr], 1));
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@6735
      if (!this.networkAllow(1, 12, this.__host.self.ownerObject)) {
        // networkGetName@6881
        var fieldName = this.networkGetName(12, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 12);
      // closure : <none>@41619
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 12, onResult.<none>.<none>)) {
          continue;
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(index);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 12, onResult.<none>.<none>));
      }
      return;
    }
    if (onResult.length <= 0) {
    }
    if (onResult.array[0] == null) {
      // closure : <none>@41620
      if (onResult.length <= 0) {
        // __expand@84
        onResult.__expand(0);
      }
      onResult.array[0] = (_: Bool) -> {
      };
    }
    if (onResult.length <= 0) {
    }
    // deleteGroup__impl@6754
    this.deleteGroup__impl(index, onResult.array[0]);
  }

  function createGroup(onResult: <none>, _: Function) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = onResult;
    // <none>@334
    onResult = <none>(alloc_array([missing expr], 1));
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@6735
      if (!this.networkAllow(1, 13, this.__host.self.ownerObject)) {
        // networkGetName@6881
        var fieldName = this.networkGetName(13, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 13);
      // closure : <none>@41621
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 13, onResult.<none>.<none>)) {
          continue;
        }
        // addString@5139
        this.__host.clients.array[0].ctx.addString(name);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 13, onResult.<none>.<none>));
      }
      return;
    }
    if (onResult.length <= 0) {
    }
    if (onResult.array[0] == null) {
      // closure : <none>@41622
      if (onResult.length <= 0) {
        // __expand@84
        onResult.__expand(0);
      }
      onResult.array[0] = (_: Bool) -> {
      };
    }
    if (onResult.length <= 0) {
    }
    // createGroup__impl@6755
    this.createGroup__impl(name, onResult.array[0]);
  }

  function promoteGroup(up: Int, onResult: Bool, _: Function) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = onResult;
    // <none>@334
    onResult = <none>(alloc_array([missing expr], 1));
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@6735
      if (!this.networkAllow(1, 14, this.__host.self.ownerObject)) {
        // networkGetName@6881
        var fieldName = this.networkGetName(14, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 14);
      // closure : <none>@41623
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 14, onResult.<none>.<none>)) {
          continue;
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(gid);
        // addBool@5126
        this.__host.clients.array[0].ctx.addBool(up);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 14, onResult.<none>.<none>));
      }
      return;
    }
    if (onResult.length <= 0) {
    }
    if (onResult.array[0] == null) {
      // closure : <none>@41624
      if (onResult.length <= 0) {
        // __expand@84
        onResult.__expand(0);
      }
      onResult.array[0] = (_: Bool) -> {
      };
    }
    if (onResult.length <= 0) {
    }
    // promoteGroup__impl@6756
    this.promoteGroup__impl(gid, up, onResult.array[0]);
  }

  function editGroup(opts: Int, onResult: other, _: Function) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = onResult;
    // <none>@334
    onResult = <none>(alloc_array([missing expr], 1));
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@6735
      if (!this.networkAllow(1, 15, this.__host.self.ownerObject)) {
        // networkGetName@6881
        var fieldName = this.networkGetName(15, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 15);
      // closure : <none>@41625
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 15, onResult.<none>.<none>)) {
          continue;
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(gid);
        if (opts == null) {
          // addByte@5118
          this.__host.clients.array[0].ctx.addByte(0);
          break;
        }
        if (opts.name != null) {
        }
        if (opts.rights != null) {
        }
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(0 || 1 || 2 + 1);
        if (0 || 1 || 2 && 1 != 0) {
          // addString@5139
          this.__host.clients.array[0].ctx.addString(opts.name);
        }
        if (0 || 1 || 2 && 2 != 0) {
          if (opts.rights == null) {
            // addByte@5118
            this.__host.clients.array[0].ctx.addByte(0);
            break;
          }
          // addInt@5121
          this.__host.clients.array[0].ctx.addInt(opts.rights.length + 1);
          while (opts.rights.length > 0) {
            if (opts.rights.length <= 0) {
            }
            0++;
            // addString@5139
            this.__host.clients.array[0].ctx.addString(opts.rights.array[0]);
          }
        }
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 15, onResult.<none>.<none>));
      }
      return;
    }
    if (onResult.length <= 0) {
    }
    if (onResult.array[0] == null) {
      // closure : <none>@41626
      if (onResult.length <= 0) {
        // __expand@84
        onResult.__expand(0);
      }
      onResult.array[0] = (_: Bool) -> {
      };
    }
    if (onResult.length <= 0) {
    }
    // editGroup__impl@6758
    this.editGroup__impl(gid, opts, onResult.array[0]);
  }

  function transferCredits(toPlayer: Float, onResult: st.Player, _: Function) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = onResult;
    // <none>@334
    onResult = <none>(alloc_array([missing expr], 1));
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@6735
      if (!this.networkAllow(1, 16, this.__host.self.ownerObject)) {
        // networkGetName@6881
        var fieldName = this.networkGetName(16, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 16);
      // closure : <none>@41627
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 16, onResult.<none>.<none>)) {
          continue;
        }
        // addFloat@5124
        this.__host.clients.array[0].ctx.addFloat(amount);
        if (toPlayer == null) {
        }
        if (toPlayer. == null) {
          toPlayer. = toPlayer;
        }
        // addKnownRef@5305
        this.__host.clients.array[0].ctx.addKnownRef(toPlayer);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 16, onResult.<none>.<none>));
      }
      return;
    }
    if (onResult.length <= 0) {
    }
    if (onResult.array[0] == null) {
      // closure : <none>@41628
      if (onResult.length <= 0) {
        // __expand@84
        onResult.__expand(0);
      }
      onResult.array[0] = (_: Bool) -> {
      };
    }
    if (onResult.length <= 0) {
    }
    // transferCredits__impl@6759
    this.transferCredits__impl(amount, toPlayer, onResult.array[0]);
  }

  function rpcTransferAsset(toPlayer: st.State, onResult: st.Player, _: Function) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = onResult;
    // <none>@334
    onResult = <none>(alloc_array([missing expr], 1));
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@6735
      if (!this.networkAllow(1, 17, this.__host.self.ownerObject)) {
        // networkGetName@6881
        var fieldName = this.networkGetName(17, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 17);
      // closure : <none>@41629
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 17, onResult.<none>.<none>)) {
          continue;
        }
        if (asset == null) {
        }
        if (asset. == null) {
          asset. = asset;
        }
        // addKnownRef@5305
        this.__host.clients.array[0].ctx.addKnownRef(asset);
        if (toPlayer == null) {
        }
        if (toPlayer. == null) {
          toPlayer. = toPlayer;
        }
        // addKnownRef@5305
        this.__host.clients.array[0].ctx.addKnownRef(toPlayer);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 17, onResult.<none>.<none>));
      }
      return;
    }
    if (onResult.length <= 0) {
    }
    if (onResult.array[0] == null) {
      // closure : <none>@41630
      if (onResult.length <= 0) {
        // __expand@84
        onResult.__expand(0);
      }
      onResult.array[0] = (_: Bool) -> {
      };
    }
    if (onResult.length <= 0) {
    }
    // rpcTransferAsset__impl@6761
    this.rpcTransferAsset__impl(asset, toPlayer, onResult.array[0]);
  }

  function unlockLicense(onResult: <none>, _: Function) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = onResult;
    // <none>@334
    onResult = <none>(alloc_array([missing expr], 1));
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@6735
      if (!this.networkAllow(1, 18, this.__host.self.ownerObject)) {
        // networkGetName@6881
        var fieldName = this.networkGetName(18, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 18);
      // closure : <none>@41631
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 18, onResult.<none>.<none>)) {
          continue;
        }
        // addString@5139
        this.__host.clients.array[0].ctx.addString(l);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 18, onResult.<none>.<none>));
      }
      return;
    }
    if (onResult.length <= 0) {
    }
    if (onResult.array[0] == null) {
      // closure : <none>@41632
      if (onResult.length <= 0) {
        // __expand@84
        onResult.__expand(0);
      }
      onResult.array[0] = (_: Bool) -> {
      };
    }
    if (onResult.length <= 0) {
    }
    // unlockLicense__impl@6769
    this.unlockLicense__impl(l, onResult.array[0]);
  }

  function adminAddValue(value: <none>, onResult: Int, _: Function) {
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = onResult;
    // <none>@334
    onResult = <none>(alloc_array([missing expr], 1));
    if (this.__host == null) {
      return;
    }
    if (!this.__host.isAuth) {
      // networkAllow@6735
      if (!this.networkAllow(1, 19, this.__host.self.ownerObject)) {
        // networkGetName@6881
        var fieldName = this.networkGetName(19, true);
        // __add__@21
        // __add__@21
        this.__host.logError("Calling the RPC " + fieldName + " on a not allowed object", null);
        return;
      }
      if (this. == null) {
        this. = this;
      }
      // beforeRPC@5262
      this.__host.beforeRPC(this, 19);
      // closure : <none>@41633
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
        if (0 > beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 19, onResult.<none>.<none>)) {
          continue;
        }
        // addString@5139
        this.__host.clients.array[0].ctx.addString(item);
        // addInt@5121
        this.__host.clients.array[0].ctx.addInt(value);
        // endRPC@5264
        this.__host.endRPC(this.__host.clients.array[0].ctx, beginRPC(this.__host, this.__host.clients.array[0].ctx, this, 19, onResult.<none>.<none>));
      }
      return;
    }
    if (onResult.length <= 0) {
    }
    if (onResult.array[0] == null) {
      // closure : <none>@41634
      if (onResult.length <= 0) {
        // __expand@84
        onResult.__expand(0);
      }
      onResult.array[0] = (_: Bool) -> {
      };
    }
    if (onResult.length <= 0) {
    }
    // adminAddValue__impl@6771
    this.adminAddValue__impl(item, value, onResult.array[0]);
  }

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@5099
    this.networkFlush(ctx);
    if (b1 && 2 != 0) {
      // addString@5139
      ctx.addString(this.faction);
    }
    if (b1 && 4 != 0) {
      if (this.singlePlayer == null) {
      } else {
        if (this.singlePlayer. == null) {
          this.singlePlayer. = this.singlePlayer;
        }
      }
      ctx.input(this.singlePlayer);
    }
    if (b1 && 8 != 0) {
      // addString@5139
      ctx.addString(this.customName);
    }
    if (b1 && 16 != 0) {
      // addString@5139
      ctx.addString(this.publicDescription);
    }
    if (b1 && 32 != 0) {
      // addString@5139
      ctx.addString(this.internalInfos);
    }
    if (b1 && 64 != 0) {
      // addInt@5121
      ctx.addInt(this.reputation);
    }
    if (b1 && 128 != 0) {
      // addInt@5121
      ctx.addInt(this.rankingTier);
    }
    if (b1 && 256 != 0) {
      // addInt@5121
      ctx.addInt(this.memberCount);
    }
    if (b1 && 512 != 0) {
      // addInt@5121
      ctx.addInt(this.maxContractLevel);
    }
    if (b1 && 1024 != 0) {
      // addInt@5121
      ctx.addInt(this.licensePoints);
    }
    if (b1 && 2048 != 0) {
      if (this.members == null) {
      }
      if (this.members.array == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // addInt@5121
        ctx.addInt(this.members.array.length + 1);
        while (this.members.array.length > 0) {
          if (this.members.array.length <= 0) {
          }
          0++;
          if (this.members.array.array[0] == null) {
            // addByte@5118
            ctx.addByte(0);
          }
          // serialize@20056
          this.members.array.array[0].serialize(ctx);
        }
      }
    }
    if (b1 && 4096 != 0) {
      if (this.groups == null) {
      }
      if (this.groups.array == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // addInt@5121
        ctx.addInt(this.groups.array.length + 1);
        while (this.groups.array.length > 0) {
          if (this.groups.array.length <= 0) {
          }
          0++;
          if (this.groups.array.array[0] == null) {
            // addByte@5118
            ctx.addByte(0);
          }
          // serialize@11618
          this.groups.array.array[0].serialize(ctx);
        }
      }
    }
    if (b1 && 8192 != 0) {
      // addInt64@5123
      ctx.addInt64(this.__credits);
    }
    if (b1 && 16384 != 0) {
      // addInt@5121
      ctx.addInt(this.currentDebt);
    }
    if (b1 && 32768 != 0) {
      if (this.ownedShips == null) {
      }
      if (this.ownedShips.array == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // addInt@5121
        ctx.addInt(this.ownedShips.array.length + 1);
        while (this.ownedShips.array.length > 0) {
          if (this.ownedShips.array.length <= 0) {
          }
          0++;
          if (this.ownedShips.array.array[0] == null) {
          }
          if (this.ownedShips.array.array[0]. == null) {
            this.ownedShips.array.array[0]. = this.ownedShips.array.array[0];
          }
          ctx.input(this.ownedShips.array.array[0]);
        }
      }
    }
    if (b1 && 65536 != 0) {
      if (this.ownedBases == null) {
      }
      if (this.ownedBases.array == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // addInt@5121
        ctx.addInt(this.ownedBases.array.length + 1);
        while (this.ownedBases.array.length > 0) {
          if (this.ownedBases.array.length <= 0) {
          }
          0++;
          if (this.ownedBases.array.array[0] == null) {
          }
          if (this.ownedBases.array.array[0]. == null) {
            this.ownedBases.array.array[0]. = this.ownedBases.array.array[0];
          }
          ctx.input(this.ownedBases.array.array[0]);
        }
      }
    }
    if (b1 && 131072 != 0) {
      if (this.pendingInvites == null) {
      }
      if (this.pendingInvites.array == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // addInt@5121
        ctx.addInt(this.pendingInvites.array.length + 1);
        while (this.pendingInvites.array.length > 0) {
          if (this.pendingInvites.array.length <= 0) {
          }
          0++;
          if (this.pendingInvites.array.array[0] == null) {
          }
          if (this.pendingInvites.array.array[0]. == null) {
            this.pendingInvites.array.array[0]. = this.pendingInvites.array.array[0];
          }
          ctx.input(this.pendingInvites.array.array[0]);
        }
      }
    }
    if (b1 && 262144 != 0) {
      if (this.activeContracts == null) {
      }
      if (this.activeContracts.array == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // addInt@5121
        ctx.addInt(this.activeContracts.array.length + 1);
        while (this.activeContracts.array.length > 0) {
          if (this.activeContracts.array.length <= 0) {
          }
          0++;
          if (this.activeContracts.array.array[0] == null) {
            // addByte@5118
            ctx.addByte(0);
          }
          // serialize@20703
          this.activeContracts.array.array[0].serialize(ctx);
        }
      }
    }
    if (b1 && 524288 != 0) {
      if (this._completedContractsThisCycle == null) {
      }
      if (this._completedContractsThisCycle.array == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // addInt@5121
        ctx.addInt(this._completedContractsThisCycle.array.length + 1);
        while (this._completedContractsThisCycle.array.length > 0) {
          if (this._completedContractsThisCycle.array.length <= 0) {
          }
          0++;
          if (this._completedContractsThisCycle.array.array[0] == null) {
            // addByte@5118
            ctx.addByte(0);
          }
          // serialize@20703
          this._completedContractsThisCycle.array.array[0].serialize(ctx);
        }
      }
    }
    if (b1 && 1048576 != 0) {
      if (this.activityLog == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // addInt@5121
        ctx.addInt(this.activityLog.length + 1);
        while (this.activityLog.length > 0) {
          if (this.activityLog.length <= 0) {
          }
          0++;
          if (this.activityLog.array[0] == null) {
            // addByte@5118
            ctx.addByte(0);
          }
          if (this.activityLog.array[0].msg != null) {
          }
          if (this.activityLog.array[0].who != null) {
          }
          // addInt@5121
          ctx.addInt(0 || 1 || 2 + 1);
          if (0 || 1 || 2 && 1 != 0) {
            // set@533
            ctx.usedEnums.set("st.CorpoLogMessage", true);
            // doSerialize@36200
            doSerialize(ctx, this.activityLog.array[0].msg);
          }
          // addFloat@5124
          ctx.addFloat(this.activityLog.array[0].time);
          if (0 || 1 || 2 && 2 != 0) {
            if (this.activityLog.array[0].who == null) {
            }
            if (this.activityLog.array[0].who. == null) {
              this.activityLog.array[0].who. = this.activityLog.array[0].who;
            }
            ctx.input(this.activityLog.array[0].who);
          }
        }
      }
    }
    if (b1 && 2097152 != 0) {
      if (this.unlocked == null) {
      }
      if (this.unlocked.array == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // addInt@5121
        ctx.addInt(this.unlocked.array.length + 1);
        while (this.unlocked.array.length > 0) {
          if (this.unlocked.array.length <= 0) {
          }
          0++;
          // addInt64@5123
          ctx.addInt64(this.unlocked.array.bytes[0 << 3]);
        }
      }
    }
    if (b1 && 4194304 != 0) {
      // addInt@5121
      ctx.addInt(this.completedContracts);
    }
    if (b1 && 8388608 != 0) {
      if (this.storages == null) {
      }
      if (this.storages.array == null) {
        // addByte@5118
        ctx.addByte(0);
      } else {
        // addInt@5121
        ctx.addInt(this.storages.array.length + 1);
        while (this.storages.array.length > 0) {
          if (this.storages.array.length <= 0) {
          }
          0++;
          if (this.storages.array.array[0] == null) {
          }
          if (this.storages.array.array[0]. == null) {
            this.storages.array.array[0]. = this.storages.array.array[0];
          }
          ctx.input(this.storages.array.array[0]);
        }
      }
    }
    if (b1 && 16777216 != 0) {
      // addInt@5121
      ctx.addInt(this.lastDailyCheck);
    }
    if (b1 && 33554432 != 0) {
      // addFloat@5124
      ctx.addFloat(this.totalMarketBuy);
    }
    if (b1 && 67108864 != 0) {
      // addFloat@5124
      ctx.addFloat(this.totalMarketSell);
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5100
    this.networkSync(ctx);
    if (this.__bits1 && 2 != 0) {
      this.__host.isSyncingProperty = 1;
      // getString@5142
      var v0 = ctx.getString();
      // set_faction@6780
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 4 != 0) {
      this.__host.isSyncingProperty = 2;
      // set_singlePlayer@6783
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 8 != 0) {
      this.__host.isSyncingProperty = 3;
      // getString@5142
      // set_customName@6786
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 16 != 0) {
      this.__host.isSyncingProperty = 4;
      // getString@5142
      // set_publicDescription@6789
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 32 != 0) {
      this.__host.isSyncingProperty = 5;
      // getString@5142
      // set_internalInfos@6792
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 64 != 0) {
      this.__host.isSyncingProperty = 6;
      // getInt@5133
      // set_reputation@6795
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 128 != 0) {
      this.__host.isSyncingProperty = 7;
      // getInt@5133
      // set_rankingTier@6798
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 256 != 0) {
      this.__host.isSyncingProperty = 8;
      // getInt@5133
      // set_memberCount@6801
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 512 != 0) {
      this.__host.isSyncingProperty = 9;
      // getInt@5133
      // set_maxContractLevel@6804
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 1024 != 0) {
      this.__host.isSyncingProperty = 10;
      // getInt@5133
      // set_licensePoints@6807
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 2048 != 0) {
      this.__host.isSyncingProperty = 11;
      // getInt@5133
      if (ctx.getInt() == 0) {
      } else {
        ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (ctx.getInt() > 0) {
          reg17++;
          reg20++;
          ctx.inPos = reg20;
          // get@351
          if (ctx.input.get(ctx.inPos) == 0) {
            var e0 = null;
          }
          ctx.inPos--;
          ctx.inPos = ctx.inPos;
          // doUnserialize@20062
          e0 = doUnserialize(ctx);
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
            // bindHost@6884
            <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
          }
        }
      }
      // set_members@6810
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 4096 != 0) {
      this.__host.isSyncingProperty = 12;
      // getInt@5133
      if (ctx.getInt() == 0) {
      } else {
        ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (ctx.getInt() > 0) {
          reg17++;
          reg20++;
          ctx.inPos = reg20;
          // get@351
          if (ctx.input.get(ctx.inPos) == 0) {
            e0 = null;
          }
          ctx.inPos--;
          ctx.inPos = ctx.inPos;
          // doUnserialize@11624
          e0 = doUnserialize(ctx);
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
            // bindHost@6884
            <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
          }
        }
      }
      // set_groups@6813
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 8192 != 0) {
      this.__host.isSyncingProperty = 13;
      // getInt64@362
      v0 = ctx.input.getInt64(ctx.inPos);
      ctx.inPos = ctx.inPos + 8;
      // set___credits@6708
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 16384 != 0) {
      this.__host.isSyncingProperty = 14;
      // getInt@5133
      // set_currentDebt@6818
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 32768 != 0) {
      this.__host.isSyncingProperty = 15;
      // getInt@5133
      if (ctx.getInt() == 0) {
      } else {
        ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (ctx.getInt() > 0) {
          reg17++;
          e0 = ctx.usedStructs(ent.$Ship, ent.$Ship.__clid);
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      if (<none>(alloc_array([missing expr], 0)) == null) {
      }
      // set_ownedShips@6821
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 65536 != 0) {
      this.__host.isSyncingProperty = 16;
      // getInt@5133
      if (ctx.getInt() == 0) {
      } else {
        ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (ctx.getInt() > 0) {
          reg17++;
          e0 = ctx.usedStructs(ent.$SpaceBase, ent.$SpaceBase.__clid);
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      if (<none>(alloc_array([missing expr], 0)) == null) {
      }
      // set_ownedBases@6824
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 131072 != 0) {
      this.__host.isSyncingProperty = 17;
      // getInt@5133
      if (ctx.getInt() == 0) {
      } else {
        ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (ctx.getInt() > 0) {
          reg17++;
          e0 = ctx.usedStructs(st.$CorpoInvite, st.$CorpoInvite.__clid);
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      if (<none>(alloc_array([missing expr], 0)) == null) {
      }
      // set_pendingInvites@6827
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 262144 != 0) {
      this.__host.isSyncingProperty = 18;
      // getInt@5133
      if (ctx.getInt() == 0) {
      } else {
        ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (ctx.getInt() > 0) {
          reg17++;
          reg20++;
          ctx.inPos = reg20;
          // get@351
          if (ctx.input.get(ctx.inPos) == 0) {
            e0 = null;
          }
          ctx.inPos--;
          ctx.inPos = ctx.inPos;
          // doUnserialize@20755
          e0 = doUnserialize(ctx);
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
            // bindHost@6884
            <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
          }
        }
      }
      // set_activeContracts@6830
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 524288 != 0) {
      this.__host.isSyncingProperty = 19;
      // getInt@5133
      if (ctx.getInt() == 0) {
      } else {
        ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (ctx.getInt() > 0) {
          reg17++;
          reg20++;
          ctx.inPos = reg20;
          // get@351
          if (ctx.input.get(ctx.inPos) == 0) {
            e0 = null;
          }
          ctx.inPos--;
          ctx.inPos = ctx.inPos;
          // doUnserialize@20755
          e0 = doUnserialize(ctx);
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
            // bindHost@6884
            <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
          }
        }
      }
      // set__completedContractsThisCycle@6833
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 1048576 != 0) {
      this.__host.isSyncingProperty = 20;
      // getInt@5133
      if (ctx.getInt() == 0) {
      } else {
        ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (ctx.getInt() > 0) {
          reg17++;
          // getInt@5133
          if (ctx.getInt() == 0) {
            e0 = null;
          }
          ctx.getInt()--;
          if (ctx.getInt() && 1 != 0) {
            // doUnserialize@36201
          }
          // getFloat@358
          ctx.inPos = ctx.inPos + 4;
          if (ctx.getInt() && 2 != 0) {
          }
          e0 = {msg: doUnserialize(ctx), time: ctx.input.getFloat(ctx.inPos), who: ctx.usedStructs(st.$Player, st.$Player.__clid)};
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      // set_activityLog@6836
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 2097152 != 0) {
      this.__host.isSyncingProperty = 21;
      // getInt@5133
      if (ctx.getInt() == 0) {
      } else {
        ctx.getInt()--;
        // alloc_bytes@14396
        // allocGUID@59
        while (ctx.getInt() > 0) {
          reg17++;
          // getInt64@362
          ctx.inPos = ctx.inPos + 8;
          e0 = ctx.input.getInt64(ctx.inPos);
          if (allocGUID(alloc_bytes(0), 0).length <= 0) {
            // __expand@128
            allocGUID(alloc_bytes(0), 0).__expand(0);
          }
          allocGUID(alloc_bytes(0), 0).bytes[0 << 3] = e0;
        }
      }
      if (allocGUID(alloc_bytes(0), 0) == null) {
      }
      // set_unlocked@6765
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 4194304 != 0) {
      this.__host.isSyncingProperty = 22;
      // getInt@5133
      // set_completedContracts@6841
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 8388608 != 0) {
      this.__host.isSyncingProperty = 23;
      // getInt@5133
      if (ctx.getInt() == 0) {
      } else {
        ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (ctx.getInt() > 0) {
          reg17++;
          e0 = ctx.usedStructs(st.$CorpoStorage, st.$CorpoStorage.__clid);
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      if (<none>(alloc_array([missing expr], 0)) == null) {
      }
      // set_storages@6844
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 16777216 != 0) {
      this.__host.isSyncingProperty = 24;
      // getInt@5133
      // set_lastDailyCheck@6847
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 33554432 != 0) {
      this.__host.isSyncingProperty = 25;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_totalMarketBuy@6850
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 67108864 != 0) {
      this.__host.isSyncingProperty = 26;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_totalMarketSell@6853
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@5101
    var mask = this.getVisibilityMask(groups) || 990;
    if (groups && 1 != 0) {
      mask = mask || 117440512;
    }
    if (groups && 16 != 0) {
      mask = mask || 16776224;
    }
    return mask;
  }

  function networkInitProxys() {
    // networkInitProxys@5014
    this.networkInitProxys();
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
          // bindHost@6884
          <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
        }
      }
    }
    // set_members@6810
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
          // bindHost@6884
          <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
        }
      }
    }
    // set_groups@6813
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_ownedShips@6821
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_ownedBases@6824
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_pendingInvites@6827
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
          // bindHost@6884
          <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
        }
      }
    }
    // set_activeContracts@6830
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
          // bindHost@6884
          <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
        }
      }
    }
    // set__completedContractsThisCycle@6833
    // alloc_bytes@14396
    // allocGUID@59
    if (allocGUID(alloc_bytes(0), 0) == null) {
    }
    // set_unlocked@6765
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    // set_storages@6844
  }

  function networkRPC(__id: hxbit.NetworkSerializer, __clientResult: Int, _: hxbit.NetworkClient): Bool {
    if (1 > __id) {
      // networkRPC@5103
      return reg4.networkRPC(__ctx, __id, __clientResult);
    }
    switch (__id) {
      default:
        // itos@24
        // __alloc__@16
        // __add__@21
        // thrown@23
        throw thrown("Unknown RPC identifier " + __id)
        var msg = null;
        // getString@5142
        msg = __ctx.getString();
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
            // networkAllow@6735
          }
        }
        if (!reg4.networkAllow(1, 1, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // chat__impl@6740
        reg4.chat__impl(msg);
      case 2:
        var l = null;
        // getInt@5133
        var fbits = __ctx.getInt();
        l = if (fbits == 0) {
          null;
        } else {
          fbits--;
          var who_ = null;
          var msg_ = null;
          if (fbits && 1 != 0) {
            // doUnserialize@36201
            var __e = doUnserialize(__ctx);
            msg_ = __e;
          }
          // getFloat@358
          var time_ = __ctx.input.getFloat(__ctx.inPos);
          __ctx.inPos = __ctx.inPos + 4;
          if (fbits && 2 != 0) {
            // getRef@5162
            who_ = __ctx.getRef(st.$Player, st.$Player.__clid);
          }
          {msg: msg_, time: time_, who: who_};
        };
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
            // networkAllow@6735
            if (!reg4.networkAllow(0, 2, this.__host.get_rpcClient().ownerObject)) {
              return false;
            }
            if (reg4. == null) {
              reg4. = reg4;
            }
            // beforeRPC@5262
            this.__host.beforeRPC(reg4, 2);
            this.__host.totalSentBytes();
            this.__host.isDispatching = true;
            while (this.__host.clients.length > 0) {
              if (this.__host.clients.length <= 0) {
              }
              reg7++;
              // networkAllow@6735
              if (this.networkAllow(2, 2, this.__host.clients.array[0].ownerObject)) {
                if (this.__host.clients.array[0] == null) {
                  if (this.__host.isAuth) {
                  }
                }
                this.__host.ctx = this.__host.clients.array[0].ctx;
                this.__host.targetClient = this.__host.clients.array[0];
                if (this == null) {
                }
                if (this. == null) {
                  this. = this;
                }
                // beginRPC@5263
                if (0 <= beginRPC(this.__host, this.__host.ctx, this, 2, null)) {
                  if (l == null) {
                    // addByte@5118
                    this.__host.ctx.addByte(0);
                  }
                  if (l.msg != null) {
                  }
                  if (l.who != null) {
                  }
                  // addInt@5121
                  this.__host.ctx.addInt(0 || 1 || 2 + 1);
                  if (0 || 1 || 2 && 1 != 0) {
                    // set@533
                    this.__host.ctx.usedEnums.set("st.CorpoLogMessage", true);
                    // doSerialize@36200
                    doSerialize(this.__host.ctx, l.msg);
                  }
                  // addFloat@5124
                  this.__host.ctx.addFloat(l.time);
                  if (0 || 1 || 2 && 2 != 0) {
                    if (l.who == null) {
                    }
                    if (l.who. == null) {
                      l.who. = l.who;
                    }
                    // addKnownRef@5305
                    this.__host.ctx.addKnownRef(l.who);
                  }
                  // endRPC@5264
                  this.__host.endRPC(this.__host.ctx, beginRPC(this.__host, this.__host.ctx, this, 2, null));
                  if (!this.__host.isAuth) {
                    // flushSend@5284
                    this.__host.flushSend();
                  }
                }
              }
            }
            this.__host.isDispatching = false;
            if (this.__host.targetClient == null) {
              if (this.__host.isAuth) {
              }
            }
            this.__host.ctx = this.__host.targetClient.ctx;
            this.__host.targetClient = this.__host.targetClient;
            // networkAllow@6735
            if (!reg4.networkAllow(2, 2, this.__host.self.ownerObject)) {
              return true;
            }
          }
        }
        // syncActivity__impl@6741
        reg4.syncActivity__impl(l);
      case 3:
        var text = null;
        var __v = null;
        // getString@5142
        text = __ctx.getString();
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
            // networkAllow@6735
          }
        }
        if (!reg4.networkAllow(1, 3, this.__host.get_rpcClient().ownerObject)) {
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
        // closure : <none>@41635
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
        // editInternalInfos__impl@6742
        reg4.editInternalInfos__impl(text, onResult);
      case 4:
        text = null;
        __v = null;
        // getString@5142
        text = __ctx.getString();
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
            // networkAllow@6735
          }
        }
        if (!reg4.networkAllow(1, 4, this.__host.get_rpcClient().ownerObject)) {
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
        // closure : <none>@41636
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
        // editPublicDescription__impl@6743
        reg4.editPublicDescription__impl(text, onResult);
      case 5:
        var userName = null;
        __v = null;
        // getString@5142
        userName = __ctx.getString();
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
            // networkAllow@6735
          }
        }
        if (!reg4.networkAllow(1, 5, this.__host.get_rpcClient().ownerObject)) {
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
        // closure : <none>@41637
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
        // addInvite__impl@6744
        reg4.addInvite__impl(userName, onResult);
      case 6:
        var p = null;
        __v = null;
        // getRef@5162
        p = __ctx.getRef(st.$Player, st.$Player.__clid);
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
            // networkAllow@6735
          }
        }
        if (!reg4.networkAllow(1, 6, this.__host.get_rpcClient().ownerObject)) {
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
        // closure : <none>@41638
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
        // cancelInvite__impl@6748
        reg4.cancelInvite__impl(p, onResult);
      case 7:
        p = null;
        __v = null;
        // getRef@5162
        p = __ctx.getRef(st.$Player, st.$Player.__clid);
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
            // networkAllow@6735
          }
        }
        if (!reg4.networkAllow(1, 7, this.__host.get_rpcClient().ownerObject)) {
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
        // closure : <none>@41639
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
        // removeUser__impl@6749
        reg4.removeUser__impl(p, onResult);
      case 8:
        p = null;
        var newGid = null;
        __v = null;
        // getRef@5162
        p = __ctx.getRef(st.$Player, st.$Player.__clid);
        // getInt@5133
        newGid = __ctx.getInt();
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
            // networkAllow@6735
          }
        }
        if (!reg4.networkAllow(1, 8, this.__host.get_rpcClient().ownerObject)) {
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
        // closure : <none>@41640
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
        // changeUserGroup__impl@6750
        reg4.changeUserGroup__impl(p, newGid, onResult);
      case 9:
        var count = null;
        // getFloat@358
        count = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos = __ctx.inPos + 4;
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
            // networkAllow@6735
          }
        }
        if (!reg4.networkAllow(1, 9, this.__host.get_rpcClient().ownerObject)) {
          return false;
        }
        // adminAddMoney__impl@6751
        reg4.adminAddMoney__impl(count);
      case 10:
        __v = null;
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
            // networkAllow@6735
          }
        }
        if (!reg4.networkAllow(1, 10, this.__host.get_rpcClient().ownerObject)) {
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
        // closure : <none>@41641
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
        // leave__impl@6752
        reg4.leave__impl(onResult);
      case 11:
        var name = null;
        __v = null;
        // getString@5142
        name = __ctx.getString();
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
            // networkAllow@6735
          }
        }
        if (!reg4.networkAllow(1, 11, this.__host.get_rpcClient().ownerObject)) {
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
        // closure : <none>@41642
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
        // rename__impl@6753
        reg4.rename__impl(name, onResult);
      case 12:
        var index = null;
        __v = null;
        // getInt@5133
        index = __ctx.getInt();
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
            // networkAllow@6735
          }
        }
        if (!reg4.networkAllow(1, 12, this.__host.get_rpcClient().ownerObject)) {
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
        // closure : <none>@41643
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
        // deleteGroup__impl@6754
        reg4.deleteGroup__impl(index, onResult);
      case 13:
        name = null;
        __v = null;
        // getString@5142
        name = __ctx.getString();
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
            // networkAllow@6735
          }
        }
        if (!reg4.networkAllow(1, 13, this.__host.get_rpcClient().ownerObject)) {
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
        // closure : <none>@41644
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
        // createGroup__impl@6755
        reg4.createGroup__impl(name, onResult);
      case 14:
        var gid = null;
        var up = null;
        __v = null;
        // getInt@5133
        gid = __ctx.getInt();
        reg19++;
        __ctx.inPos = reg19;
        // get@351
        if (__ctx.input.get(__ctx.inPos) != 0) {
        }
        up = false;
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
            // networkAllow@6735
          }
        }
        if (!reg4.networkAllow(1, 14, this.__host.get_rpcClient().ownerObject)) {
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
        // closure : <none>@41645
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
        // promoteGroup__impl@6756
        reg4.promoteGroup__impl(gid, up, onResult);
      case 15:
        gid = null;
        var opts = null;
        __v = null;
        // getInt@5133
        gid = __ctx.getInt();
        // getInt@5133
        fbits = __ctx.getInt();
        opts = if (fbits == 0) {
          null;
        } else {
          fbits--;
          var rights_ = null;
          var name_ = null;
          if (fbits && 1 != 0) {
            // getString@5142
            name_ = __ctx.getString();
          }
          if (fbits && 2 != 0) {
            // getInt@5133
            if (__ctx.getInt() == 0) {
            } else {
              __ctx.getInt()--;
              // alloc_array@333
              // <none>@334
              while (__ctx.getInt() > 0) {
                reg37++;
                // getString@5142
                var e1 = __ctx.getString();
                if (<none>(alloc_array([missing expr], 0)).length <= 0) {
                  // __expand@84
                  <none>(alloc_array([missing expr], 0)).__expand(0);
                }
                <none>(alloc_array([missing expr], 0)).array[0] = e1;
              }
            }
            rights_ = <none>(alloc_array([missing expr], 0));
          }
          {name: name_, rights: rights_};
        };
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
            // networkAllow@6735
          }
        }
        if (!reg4.networkAllow(1, 15, this.__host.get_rpcClient().ownerObject)) {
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
        // closure : <none>@41646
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
        // editGroup__impl@6758
        reg4.editGroup__impl(gid, opts, onResult);
      case 16:
        var amount = null;
        var toPlayer = null;
        __v = null;
        // getFloat@358
        amount = __ctx.input.getFloat(__ctx.inPos);
        __ctx.inPos = __ctx.inPos + 4;
        // getRef@5162
        toPlayer = __ctx.getRef(st.$Player, st.$Player.__clid);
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
            // networkAllow@6735
          }
        }
        if (!reg4.networkAllow(1, 16, this.__host.get_rpcClient().ownerObject)) {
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
        // closure : <none>@41647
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
        // transferCredits__impl@6759
        reg4.transferCredits__impl(amount, toPlayer, onResult);
      case 17:
        var asset = null;
        toPlayer = null;
        __v = null;
        // getRef@5162
        asset = __ctx.getRef(st.$State, st.$State.__clid);
        // getRef@5162
        toPlayer = __ctx.getRef(st.$Player, st.$Player.__clid);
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
            // networkAllow@6735
          }
        }
        if (!reg4.networkAllow(1, 17, this.__host.get_rpcClient().ownerObject)) {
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
        // closure : <none>@41648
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
        // rpcTransferAsset__impl@6761
        reg4.rpcTransferAsset__impl(asset, toPlayer, onResult);
      case 18:
        l = null;
        __v = null;
        // getString@5142
        var v0 = __ctx.getString();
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
            // networkAllow@6735
          }
        }
        if (!reg4.networkAllow(1, 18, this.__host.get_rpcClient().ownerObject)) {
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
        // closure : <none>@41649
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
        // unlockLicense__impl@6769
        reg4.unlockLicense__impl(v0, onResult);
      case 19:
        var item = null;
        var value = null;
        __v = null;
        // getString@5142
        v0 = __ctx.getString();
        // getInt@5133
        value = __ctx.getInt();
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
            // networkAllow@6735
          }
        }
        if (!reg4.networkAllow(1, 19, this.__host.get_rpcClient().ownerObject)) {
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
        // closure : <none>@41650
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
        // adminAddValue__impl@6771
        reg4.adminAddValue__impl(v0, value, onResult);
    }
    return true;
  }

  function getRPCSchema(): hxbit.Schema {
    // getRPCSchema@5104
    var schema = this.getRPCSchema();
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    // alloc_array@333
    alloc_array([missing expr], 3)[0] = {name: "msg", opt: false, type: PEnum("st.CorpoLogMessage")};
    alloc_array([missing expr], 3)[1] = {name: "time", opt: false, type: [unknown enum variant]};
    alloc_array([missing expr], 3)[2] = {name: "who", opt: false, type: PSerializable("st.Player")};
    // <none>@334
    alloc_array([missing expr], 1)[0] = PObj(<none>(alloc_array([missing expr], 3)));
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PSerializable("st.Player");
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = PSerializable("st.Player");
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = PSerializable("st.Player");
    alloc_array([missing expr], 2)[1] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = [unknown enum variant];
    alloc_array([missing expr], 2)[1] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = [unknown enum variant];
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = {name: "name", opt: true, type: [unknown enum variant]};
    alloc_array([missing expr], 2)[1] = {name: "rights", opt: true, type: PArray([unknown enum variant])};
    // <none>@334
    alloc_array([missing expr], 2)[1] = PObj(<none>(alloc_array([missing expr], 2)));
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = [unknown enum variant];
    alloc_array([missing expr], 2)[1] = PSerializable("st.Player");
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = PSerializable("st.State");
    alloc_array([missing expr], 2)[1] = PSerializable("st.Player");
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 1)[0] = [unknown enum variant];
    // <none>@334
    // push@64
    // push@64
    // alloc_array@333
    alloc_array([missing expr], 2)[0] = [unknown enum variant];
    alloc_array([missing expr], 2)[1] = [unknown enum variant];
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
        return "faction";
        return "singlePlayer";
        return "customName";
        return "publicDescription";
        return "internalInfos";
        return "reputation";
        return "rankingTier";
        return "memberCount";
        return "maxContractLevel";
        return "licensePoints";
        return "members";
        return "groups";
        return "__credits";
        return "currentDebt";
        return "ownedShips";
        return "ownedBases";
        return "pendingInvites";
        return "activeContracts";
        return "_completedContractsThisCycle";
        return "activityLog";
        return "unlocked";
        return "completedContracts";
        return "storages";
        return "lastDailyCheck";
        return "totalMarketBuy";
        return "totalMarketSell";
        return "chat";
        return "syncActivity";
        return "editInternalInfos";
        return "editPublicDescription";
        return "addInvite";
        return "cancelInvite";
        return "removeUser";
        return "changeUserGroup";
        return "adminAddMoney";
        return "leave";
        return "rename";
        return "deleteGroup";
        return "createGroup";
        return "promoteGroup";
        return "editGroup";
        return "transferCredits";
        return "rpcTransferAsset";
        return "unlockLicense";
        return "adminAddValue";
    }
  }
}

class st.$CorpoLogMessage extends hl.Enum {
  var MemberJoined: other;
  var MemberLeft: other;

  dynamic function CompletedContract(): other {
    return CompletedContract(reg0);
  }

  dynamic function ChatMessage(): other {
    return ChatMessage(reg0);
  }

  dynamic function FailedContract(): other {
    return FailedContract(reg0);
  }
}

class st.$Corpo extends hl.Class {
  var getNameKey_NO_SOUND_CHARS: haxe.ds.IntMap;
  var getGroup_NULL_GROUP: st.CorpoGroup;
  var __clid: Int;

  dynamic function doSerialize(__this: st.Corpo) {
    // addString@5139
    __ctx.addString(__this.faction);
    if (__this.singlePlayer == null) {
    } else {
      if (__this.singlePlayer. == null) {
        __this.singlePlayer. = __this.singlePlayer;
      }
    }
    __ctx.input(__this.singlePlayer);
    // addString@5139
    __ctx.addString(__this.customName);
    // addString@5139
    __ctx.addString(__this.publicDescription);
    if (__ctx.visibilityGroups && 16 != 0) {
      // addString@5139
      __ctx.addString(__this.internalInfos);
    }
    // addInt@5121
    __ctx.addInt(__this.reputation);
    // addInt@5121
    __ctx.addInt(__this.rankingTier);
    // addInt@5121
    __ctx.addInt(__this.memberCount);
    // addInt@5121
    __ctx.addInt(__this.maxContractLevel);
    if (__ctx.visibilityGroups && 16 != 0) {
      // addInt@5121
      __ctx.addInt(__this.licensePoints);
    }
    if (__ctx.visibilityGroups && 16 != 0) {
      if (__this.members == null) {
      }
      if (__this.members.array == null) {
        // addByte@5118
        __ctx.addByte(0);
      } else {
        // addInt@5121
        __ctx.addInt(__this.members.array.length + 1);
        while (__this.members.array.length > 0) {
          if (__this.members.array.length <= 0) {
          }
          0++;
          if (__this.members.array.array[0] == null) {
            // addByte@5118
            __ctx.addByte(0);
          }
          // serialize@20056
          __this.members.array.array[0].serialize(__ctx);
        }
      }
    }
    if (__ctx.visibilityGroups && 16 != 0) {
      if (__this.groups == null) {
      }
      if (__this.groups.array == null) {
        // addByte@5118
        __ctx.addByte(0);
      } else {
        // addInt@5121
        __ctx.addInt(__this.groups.array.length + 1);
        while (__this.groups.array.length > 0) {
          if (__this.groups.array.length <= 0) {
          }
          0++;
          if (__this.groups.array.array[0] == null) {
            // addByte@5118
            __ctx.addByte(0);
          }
          // serialize@11618
          __this.groups.array.array[0].serialize(__ctx);
        }
      }
    }
    if (__ctx.visibilityGroups && 16 != 0) {
      // addInt64@5123
      __ctx.addInt64(__this.__credits);
    }
    if (__ctx.visibilityGroups && 16 != 0) {
      // addInt@5121
      __ctx.addInt(__this.currentDebt);
    }
    if (__ctx.visibilityGroups && 16 != 0) {
      if (__this.ownedShips == null) {
      }
      if (__this.ownedShips.array == null) {
        // addByte@5118
        __ctx.addByte(0);
      } else {
        // addInt@5121
        __ctx.addInt(__this.ownedShips.array.length + 1);
        while (__this.ownedShips.array.length > 0) {
          if (__this.ownedShips.array.length <= 0) {
          }
          0++;
          if (__this.ownedShips.array.array[0] == null) {
          }
          if (__this.ownedShips.array.array[0]. == null) {
            __this.ownedShips.array.array[0]. = __this.ownedShips.array.array[0];
          }
          __ctx.input(__this.ownedShips.array.array[0]);
        }
      }
    }
    if (__ctx.visibilityGroups && 16 != 0) {
      if (__this.ownedBases == null) {
      }
      if (__this.ownedBases.array == null) {
        // addByte@5118
        __ctx.addByte(0);
      } else {
        // addInt@5121
        __ctx.addInt(__this.ownedBases.array.length + 1);
        while (__this.ownedBases.array.length > 0) {
          if (__this.ownedBases.array.length <= 0) {
          }
          0++;
          if (__this.ownedBases.array.array[0] == null) {
          }
          if (__this.ownedBases.array.array[0]. == null) {
            __this.ownedBases.array.array[0]. = __this.ownedBases.array.array[0];
          }
          __ctx.input(__this.ownedBases.array.array[0]);
        }
      }
    }
    if (__ctx.visibilityGroups && 16 != 0) {
      if (__this.pendingInvites == null) {
      }
      if (__this.pendingInvites.array == null) {
        // addByte@5118
        __ctx.addByte(0);
      } else {
        // addInt@5121
        __ctx.addInt(__this.pendingInvites.array.length + 1);
        while (__this.pendingInvites.array.length > 0) {
          if (__this.pendingInvites.array.length <= 0) {
          }
          0++;
          if (__this.pendingInvites.array.array[0] == null) {
          }
          if (__this.pendingInvites.array.array[0]. == null) {
            __this.pendingInvites.array.array[0]. = __this.pendingInvites.array.array[0];
          }
          __ctx.input(__this.pendingInvites.array.array[0]);
        }
      }
    }
    if (__ctx.visibilityGroups && 16 != 0) {
      if (__this.activeContracts == null) {
      }
      if (__this.activeContracts.array == null) {
        // addByte@5118
        __ctx.addByte(0);
      } else {
        // addInt@5121
        __ctx.addInt(__this.activeContracts.array.length + 1);
        while (__this.activeContracts.array.length > 0) {
          if (__this.activeContracts.array.length <= 0) {
          }
          0++;
          if (__this.activeContracts.array.array[0] == null) {
            // addByte@5118
            __ctx.addByte(0);
          }
          // serialize@20703
          __this.activeContracts.array.array[0].serialize(__ctx);
        }
      }
    }
    if (__ctx.visibilityGroups && 16 != 0) {
      if (__this._completedContractsThisCycle == null) {
      }
      if (__this._completedContractsThisCycle.array == null) {
        // addByte@5118
        __ctx.addByte(0);
      } else {
        // addInt@5121
        __ctx.addInt(__this._completedContractsThisCycle.array.length + 1);
        while (__this._completedContractsThisCycle.array.length > 0) {
          if (__this._completedContractsThisCycle.array.length <= 0) {
          }
          0++;
          if (__this._completedContractsThisCycle.array.array[0] == null) {
            // addByte@5118
            __ctx.addByte(0);
          }
          // serialize@20703
          __this._completedContractsThisCycle.array.array[0].serialize(__ctx);
        }
      }
    }
    if (__ctx.visibilityGroups && 16 != 0) {
      if (__this.activityLog == null) {
        // addByte@5118
        __ctx.addByte(0);
      } else {
        // addInt@5121
        __ctx.addInt(__this.activityLog.length + 1);
        while (__this.activityLog.length > 0) {
          if (__this.activityLog.length <= 0) {
          }
          0++;
          if (__this.activityLog.array[0] == null) {
            // addByte@5118
            __ctx.addByte(0);
          }
          if (__this.activityLog.array[0].msg != null) {
          }
          if (__this.activityLog.array[0].who != null) {
          }
          // addInt@5121
          __ctx.addInt(0 || 1 || 2 + 1);
          if (0 || 1 || 2 && 1 != 0) {
            // set@533
            __ctx.usedEnums.set("st.CorpoLogMessage", true);
            // doSerialize@36200
            doSerialize(__ctx, __this.activityLog.array[0].msg);
          }
          // addFloat@5124
          __ctx.addFloat(__this.activityLog.array[0].time);
          if (0 || 1 || 2 && 2 != 0) {
            if (__this.activityLog.array[0].who == null) {
            }
            if (__this.activityLog.array[0].who. == null) {
              __this.activityLog.array[0].who. = __this.activityLog.array[0].who;
            }
            __ctx.input(__this.activityLog.array[0].who);
          }
        }
      }
    }
    if (__ctx.visibilityGroups && 16 != 0) {
      if (__this.unlocked == null) {
      }
      if (__this.unlocked.array == null) {
        // addByte@5118
        __ctx.addByte(0);
      } else {
        // addInt@5121
        __ctx.addInt(__this.unlocked.array.length + 1);
        while (__this.unlocked.array.length > 0) {
          if (__this.unlocked.array.length <= 0) {
          }
          0++;
          // addInt64@5123
          __ctx.addInt64(__this.unlocked.array.bytes[0 << 3]);
        }
      }
    }
    if (__ctx.visibilityGroups && 16 != 0) {
      // addInt@5121
      __ctx.addInt(__this.completedContracts);
    }
    if (__ctx.visibilityGroups && 16 != 0) {
      if (__this.storages == null) {
      }
      if (__this.storages.array == null) {
        // addByte@5118
        __ctx.addByte(0);
      } else {
        // addInt@5121
        __ctx.addInt(__this.storages.array.length + 1);
        while (__this.storages.array.length > 0) {
          if (__this.storages.array.length <= 0) {
          }
          0++;
          if (__this.storages.array.array[0] == null) {
          }
          if (__this.storages.array.array[0]. == null) {
            __this.storages.array.array[0]. = __this.storages.array.array[0];
          }
          __ctx.input(__this.storages.array.array[0]);
        }
      }
    }
    if (__ctx.visibilityGroups && 1 != 0) {
      // addInt@5121
      __ctx.addInt(__this.lastDailyCheck);
    }
    if (__ctx.visibilityGroups && 1 != 0) {
      // addFloat@5124
      __ctx.addFloat(__this.totalMarketBuy);
    }
    if (__ctx.visibilityGroups && 1 != 0) {
      // addFloat@5124
      __ctx.addFloat(__this.totalMarketSell);
    }
  }

  dynamic function doUnserialize(__this: st.Corpo) {
    // getString@5142
    var v0 = __ctx.getString();
    // set_faction@6780
    // set_singlePlayer@6783
    // getString@5142
    // set_customName@6786
    // getString@5142
    // set_publicDescription@6789
    if (__ctx.visibilityGroups && 16 != 0) {
      // getString@5142
      // set_internalInfos@6792
    } else {
      // set_internalInfos@6792
    }
    // getInt@5133
    // set_reputation@6795
    // getInt@5133
    // set_rankingTier@6798
    // getInt@5133
    // set_memberCount@6801
    // getInt@5133
    // set_maxContractLevel@6804
    if (__ctx.visibilityGroups && 16 != 0) {
      // getInt@5133
      // set_licensePoints@6807
    } else {
      // set_licensePoints@6807
    }
    if (__ctx.visibilityGroups && 16 != 0) {
      // getInt@5133
      if (__ctx.getInt() == 0) {
      } else {
        __ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (__ctx.getInt() > 0) {
          reg17++;
          reg20++;
          __ctx.inPos = reg20;
          // get@351
          if (__ctx.input.get(__ctx.inPos) == 0) {
            var e0 = null;
          }
          __ctx.inPos--;
          __ctx.inPos = __ctx.inPos;
          // doUnserialize@20062
          e0 = doUnserialize(__ctx);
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
            // bindHost@6884
            <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
          }
        }
      }
      // set_members@6810
    } else {
      // set_members@6810
    }
    if (__ctx.visibilityGroups && 16 != 0) {
      // getInt@5133
      if (__ctx.getInt() == 0) {
      } else {
        __ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (__ctx.getInt() > 0) {
          reg17++;
          reg20++;
          __ctx.inPos = reg20;
          // get@351
          if (__ctx.input.get(__ctx.inPos) == 0) {
            e0 = null;
          }
          __ctx.inPos--;
          __ctx.inPos = __ctx.inPos;
          // doUnserialize@11624
          e0 = doUnserialize(__ctx);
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
            // bindHost@6884
            <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
          }
        }
      }
      // set_groups@6813
    } else {
      // set_groups@6813
    }
    if (__ctx.visibilityGroups && 16 != 0) {
      // getInt64@362
      v0 = __ctx.input.getInt64(__ctx.inPos);
      __ctx.inPos = __ctx.inPos + 8;
      // set___credits@6708
    } else {
      // set___credits@6708
    }
    if (__ctx.visibilityGroups && 16 != 0) {
      // getInt@5133
      // set_currentDebt@6818
    } else {
      // set_currentDebt@6818
    }
    if (__ctx.visibilityGroups && 16 != 0) {
      // getInt@5133
      if (__ctx.getInt() == 0) {
      } else {
        __ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (__ctx.getInt() > 0) {
          reg17++;
          e0 = __ctx.usedStructs(ent.$Ship, ent.$Ship.__clid);
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      if (<none>(alloc_array([missing expr], 0)) == null) {
      }
      // set_ownedShips@6821
    } else {
      // set_ownedShips@6821
    }
    if (__ctx.visibilityGroups && 16 != 0) {
      // getInt@5133
      if (__ctx.getInt() == 0) {
      } else {
        __ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (__ctx.getInt() > 0) {
          reg17++;
          e0 = __ctx.usedStructs(ent.$SpaceBase, ent.$SpaceBase.__clid);
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      if (<none>(alloc_array([missing expr], 0)) == null) {
      }
      // set_ownedBases@6824
    } else {
      // set_ownedBases@6824
    }
    if (__ctx.visibilityGroups && 16 != 0) {
      // getInt@5133
      if (__ctx.getInt() == 0) {
      } else {
        __ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (__ctx.getInt() > 0) {
          reg17++;
          e0 = __ctx.usedStructs(st.$CorpoInvite, st.$CorpoInvite.__clid);
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      if (<none>(alloc_array([missing expr], 0)) == null) {
      }
      // set_pendingInvites@6827
    } else {
      // set_pendingInvites@6827
    }
    if (__ctx.visibilityGroups && 16 != 0) {
      // getInt@5133
      if (__ctx.getInt() == 0) {
      } else {
        __ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (__ctx.getInt() > 0) {
          reg17++;
          reg20++;
          __ctx.inPos = reg20;
          // get@351
          if (__ctx.input.get(__ctx.inPos) == 0) {
            e0 = null;
          }
          __ctx.inPos--;
          __ctx.inPos = __ctx.inPos;
          // doUnserialize@20755
          e0 = doUnserialize(__ctx);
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
            // bindHost@6884
            <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
          }
        }
      }
      // set_activeContracts@6830
    } else {
      // set_activeContracts@6830
    }
    if (__ctx.visibilityGroups && 16 != 0) {
      // getInt@5133
      if (__ctx.getInt() == 0) {
      } else {
        __ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (__ctx.getInt() > 0) {
          reg17++;
          reg20++;
          __ctx.inPos = reg20;
          // get@351
          if (__ctx.input.get(__ctx.inPos) == 0) {
            e0 = null;
          }
          __ctx.inPos--;
          __ctx.inPos = __ctx.inPos;
          // doUnserialize@20755
          e0 = doUnserialize(__ctx);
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
            // bindHost@6884
            <none>(alloc_array([missing expr], 0)).array[0].bindHost(new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))), 0);
          }
        }
      }
      // set__completedContractsThisCycle@6833
    } else {
      // set__completedContractsThisCycle@6833
    }
    if (__ctx.visibilityGroups && 16 != 0) {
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
            e0 = null;
          }
          __ctx.getInt()--;
          if (__ctx.getInt() && 1 != 0) {
            // doUnserialize@36201
          }
          // getFloat@358
          __ctx.inPos = __ctx.inPos + 4;
          if (__ctx.getInt() && 2 != 0) {
          }
          e0 = {msg: doUnserialize(__ctx), time: __ctx.input.getFloat(__ctx.inPos), who: __ctx.usedStructs(st.$Player, st.$Player.__clid)};
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      // set_activityLog@6836
    } else {
      // set_activityLog@6836
    }
    if (__ctx.visibilityGroups && 16 != 0) {
      // getInt@5133
      if (__ctx.getInt() == 0) {
      } else {
        __ctx.getInt()--;
        // alloc_bytes@14396
        // allocGUID@59
        while (__ctx.getInt() > 0) {
          reg17++;
          // getInt64@362
          __ctx.inPos = __ctx.inPos + 8;
          e0 = __ctx.input.getInt64(__ctx.inPos);
          if (allocGUID(alloc_bytes(0), 0).length <= 0) {
            // __expand@128
            allocGUID(alloc_bytes(0), 0).__expand(0);
          }
          allocGUID(alloc_bytes(0), 0).bytes[0 << 3] = e0;
        }
      }
      if (allocGUID(alloc_bytes(0), 0) == null) {
      }
      // set_unlocked@6765
    } else {
      // set_unlocked@6765
    }
    if (__ctx.visibilityGroups && 16 != 0) {
      // getInt@5133
      // set_completedContracts@6841
    } else {
      // set_completedContracts@6841
    }
    if (__ctx.visibilityGroups && 16 != 0) {
      // getInt@5133
      if (__ctx.getInt() == 0) {
      } else {
        __ctx.getInt()--;
        // alloc_array@333
        // <none>@334
        while (__ctx.getInt() > 0) {
          reg17++;
          e0 = __ctx.usedStructs(st.$CorpoStorage, st.$CorpoStorage.__clid);
          if (<none>(alloc_array([missing expr], 0)).length <= 0) {
            // __expand@84
            <none>(alloc_array([missing expr], 0)).__expand(0);
          }
          <none>(alloc_array([missing expr], 0)).array[0] = e0;
        }
      }
      if (<none>(alloc_array([missing expr], 0)) == null) {
      }
      // set_storages@6844
    } else {
      // set_storages@6844
    }
    if (__ctx.visibilityGroups && 1 != 0) {
      // getInt@5133
      // set_lastDailyCheck@6847
    } else {
      // set_lastDailyCheck@6847
    }
    if (__ctx.visibilityGroups && 1 != 0) {
      // getFloat@358
      __ctx.inPos = __ctx.inPos + 4;
      // set_totalMarketBuy@6850
    } else {
      // set_totalMarketBuy@6850
    }
    if (__ctx.visibilityGroups && 1 != 0) {
      // getFloat@358
      __ctx.inPos = __ctx.inPos + 4;
      // set_totalMarketSell@6853
    } else {
      // set_totalMarketSell@6853
    }
  }

  dynamic function getNameKey(): haxe.io.Bytes {
    if (st.$Corpo.getNameKey_NO_SOUND_CHARS == null) {
      var str = " !"#$%&'()*+,-./:;<=>?[\]^_`{|}~¡¢£¤¥¦§¨©ª«¬-®¯°±²³´µ¶·¸¹º»¼½¾¿";
      st.$Corpo.getNameKey_NO_SOUND_CHARS = new haxe.ds.IntMap@344();
      while (str.length > 0) {
        var i = 0;
        i++;
        // charCodeAt@3
        if (st.$Corpo.getNameKey_NO_SOUND_CHARS["set"] == null) {
        }
        // closure : <none>@20790
        st.$Corpo.getNameKey_NO_SOUND_CHARS["set"].<none>(str.charCodeAt(i), true);
      }
    }
    // toLowerCase@1
    name = name.toLowerCase();
    // split@7
    // join@61
    // split@7
    // join@61
    name = name.split("l").join("i").split("0").join("o");
    var b = new StringBuf@3665();
    while (name.length > 0) {
      reg6++;
      if (55296 <= 0 << 1) {
        if (0 << 1 <= 56319) {
          var c = 0 << 1 - 55232 << 10 || 0 + 1 << 1 && 1023;
        }
      }
      if (65536 <= c) {
        reg6++;
      }
      if (!st.$Corpo.getNameKey_NO_SOUND_CHARS["exists"](c)) {
        // addChar@379
        b.addChar(c);
      }
    }
    // toString@380
    // ofString@368
    return ofString(b.toString(), null);
  }

  dynamic function __constructor__(player: other, key: st.Player, _: haxe.io.Bytes) {
    this.totalMarketSell = 0;
    this.totalMarketBuy = 0;
    this.lastDailyCheck = -1;
    // alloc_array@333
    // <none>@334
    this.activityLog = <none>(alloc_array([missing expr], 0));
    this.licensePoints = 0;
    this.memberCount = 0;
    this.rankingTier = 0;
    this.reputation = 0;
    // set___credits@6708
    // set_singlePlayer@6783
    // set_databaseKey@5026
    // __constructor__@5334
    __constructor__(this, null);
    // getClass@15771
    if (getClass(this) == st.$Corpo) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

class st.CorpoGroup extends st.dat.Struct {
  var index: Int;
  var name: <none>;
  var rights: hxbit.ArrayProxyData;
  static var __variants: hl.types.ArrayObj;
  static var __clid: Int;

  static function __constructor__(index: st.CorpoGroup, _: Int) {
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    if (this.obj != null) {
    }
    if (this.rights != null) {
      // unbindHost@6885
      this.rights.unbindHost();
    }
    this.rights = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
    if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) != null) {
      if (this. == null) {
        this. = this;
      }
      // bindHost@6884
      new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))).bindHost(this, 0);
    }
    if (this.obj != null) {
    }
    this.index = index;
  }

  static function doUnserialize(ctx: hxbit.Serializer): other {
    reg3++;
    ctx.inPos = reg3;
    // get@351
    var clid = ctx.input.get(ctx.inPos) - 1;
    if (0 > clid) {
      return null;
    }
    // get@532
    var conv = ctx.typeConvert.get("st.CorpoGroup");
    if (conv != null) {
      if (conv.constructs.length <= clid) {
      }
      if (conv.constructs.array[clid] != null) {
        // convertType@5168
        return ctx.convertType(conv);
      }
    }
    var cl = if (st.$CorpoGroup.__variants.length <= clid) {
      null;
    } else {
      st.$CorpoGroup.__variants.array[clid];
    };
    // createEmptyInstance@16346
    var v = createEmptyInstance(cl);
    return v;
  }

  static function getMultiSchema(forSave: other): hxbit.Schema {
    if (forSave == null) {
    }
    var s = new hxbit.Schema@825();
    while (st.$CorpoGroup.__variants.length > 0) {
      if (st.$CorpoGroup.__variants.length <= 0) {
        var v = null;
      }
      v = st.$CorpoGroup.__variants.array[0];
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

  function getName(): <none> {
    if (this.name != null) {
      return this.name;
    }
    if (0 > this.index) {
      return $Texts.corpo_null_group;
    }
    if (this.index == 0) {
      return $Texts.corpo_admin_group;
    }
    return $Texts.corpo_member_group;
  }

  function hasRight(_: <none>): Bool {
    if (r == "CorpoDefaultGroup") {
      if (this.index == 0) {
        return false;
      }
    }
    if (this.index != 0) {
      // indexOf@75
    }
    if (0 > this.rights.array.indexOf(r, null)) {
    }
    return true;
  }

  function set_index(_: Int): Int {
    if (this.obj != null) {
    }
    this.index = v;
    return v;
  }

  function set_name(_: <none>): <none> {
    if (this.obj != null) {
    }
    this.name = v;
    return v;
  }

  function set_rights(_: hxbit.ArrayProxyData): hxbit.ArrayProxyData {
    if (this.obj != null) {
    }
    if (this.rights != null) {
      // unbindHost@6885
      this.rights.unbindHost();
    }
    this.rights = v;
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
    return st.$CorpoGroup.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // set@533
    __ctx.usedStructs.set("st.CorpoGroup", true);
    // getCLID@11617
    // addByte@5118
    __ctx.addByte(this.getCLID());
    // addInt@5121
    __ctx.addInt(this.index);
    // addString@5139
    __ctx.addString(this.name);
    if (this.rights == null) {
    }
    if (this.rights.array == null) {
      // addByte@5118
      __ctx.addByte(0);
    } else {
      // addInt@5121
      __ctx.addInt(this.rights.array.length + 1);
      while (this.rights.array.length > 0) {
        if (this.rights.array.length <= 0) {
        }
        0++;
        // addString@5139
        __ctx.addString(this.rights.array.array[0]);
      }
    }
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
    // push@64
    schema.isFinal = true;
    return schema;
  }

  function markReferences(from: Int, _: other) {}

  function clearReferences(_: Int) {}

  function unserializeInit() {
    // alloc_array@333
    // <none>@334
    if (<none>(alloc_array([missing expr], 0)) == null) {
    }
    if (this.obj != null) {
    }
    if (this.rights != null) {
      // unbindHost@6885
      this.rights.unbindHost();
    }
    this.rights = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
    if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) != null) {
      if (this. == null) {
        this. = this;
      }
      // bindHost@6884
      new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))).bindHost(this, 0);
    }
  }

  function unserialize(_: hxbit.Serializer) {
    // getInt@5133
    if (this.obj != null) {
    }
    this.index = __ctx.getInt();
    // getString@5142
    if (this.obj != null) {
    }
    this.name = __ctx.getString();
    // getInt@5133
    if (__ctx.getInt() == 0) {
    } else {
      __ctx.getInt()--;
      // alloc_array@333
      // <none>@334
      while (__ctx.getInt() > 0) {
        reg12++;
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
    if (this.rights != null) {
      // unbindHost@6885
      this.rights.unbindHost();
    }
    this.rights = new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0)));
    if (new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))) != null) {
      if (this. == null) {
        this. = this;
      }
      // bindHost@6884
      new hxbit.ArrayProxyData@935(<none>(alloc_array([missing expr], 0))).bindHost(this, 0);
    }
  }
}

class st.$CorpoInvite extends hl.Class {
  var __clid: Int;

  dynamic function doUnserialize(__this: st.CorpoInvite) {
    // set_corpo@21069
    // set_by@21072
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_when@21075
  }

  dynamic function doSerialize(__this: st.CorpoInvite) {
    if (__this.corpo == null) {
    } else {
      if (__this.corpo. == null) {
        __this.corpo. = __this.corpo;
      }
    }
    __ctx.input(__this.corpo);
    if (__this.by == null) {
    } else {
      if (__this.by. == null) {
        __this.by. = __this.by;
      }
    }
    __ctx.input(__this.by);
    // addFloat@5124
    __ctx.addFloat(__this.when);
  }

  dynamic function __constructor__(player: st.Corpo, by: st.Player, _: st.Player) {
    // __constructor__@5334
    __constructor__(this, player.nameRef);
    // set_corpo@21069
    // set_by@21072
    // getTime@418
    // set_when@21075
    // getClass@15771
    if (getClass(this) == st.$CorpoInvite) {
      // afterNew@5092
      this.afterNew();
    }
  }
}

class st.CorpoInvite extends st.State {
  var corpo: st.Corpo;
  var by: st.Player;
  var when: Float;
  static var __clid: Int;

  static function doUnserialize(__ctx: hxbit.Serializer, __this: st.CorpoInvite) {
    // set_corpo@21069
    // set_by@21072
    // getFloat@358
    __ctx.inPos = __ctx.inPos + 4;
    // set_when@21075
  }

  static function doSerialize(__ctx: hxbit.Serializer, __this: st.CorpoInvite) {
    if (__this.corpo == null) {
    } else {
      if (__this.corpo. == null) {
        __this.corpo. = __this.corpo;
      }
    }
    __ctx.input(__this.corpo);
    if (__this.by == null) {
    } else {
      if (__this.by. == null) {
        __this.by. = __this.by;
      }
    }
    __ctx.input(__this.by);
    // addFloat@5124
    __ctx.addFloat(__this.when);
  }

  static function __constructor__(corpo: st.CorpoInvite, player: st.Corpo, by: st.Player, _: st.Player) {
    // __constructor__@5334
    __constructor__(this, player.nameRef);
    // set_corpo@21069
    // set_by@21072
    // getTime@418
    // set_when@21075
    // getClass@15771
    if (getClass(this) == st.$CorpoInvite) {
      // afterNew@5092
      this.afterNew();
    }
  }

  function get_player(): st.Player {
    return this.parentState.parentState;
  }

  function isValid(): Bool {
    if (this.by != null) {
      // get_player@21058
      if (this.get_player() != null) {
      }
    }
    if (this.corpo == null) {
      return false;
    }
    // getTime@418
    // canAddMember@6713
    if (this.corpo.canAddMember()) {
    }
    return false;
  }

  function cancel() {
    // closure : <none>@41569
    // transaction@5082
    this.corpo.transaction(this.<none>, null);
  }

  function hasTransaction(): Bool {
    return true;
  }

  function getCLID(): Int {
    return st.$CorpoInvite.__clid;
  }

  function serialize(_: hxbit.Serializer) {
    // serialize@5039
    this.serialize(__ctx);
    // doSerialize@21082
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
    schema.isFinal = isClassFinal(st.$CorpoInvite.__clid);
    return schema;
  }

  function markReferences(from: Int, _: other) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // markReferences@5102
    this.markReferences(mark, from);
    if (this.corpo != null) {
      // markReferences@6775
      this.corpo.markReferences(mark, from);
    }
    if (this.by != null) {
      // markReferences@6925
      this.by.markReferences(mark, from);
    }
    if (from == null) {
    }
  }

  function clearReferences(_: Int) {
    if (this.__mark && mark && 65535 == mark && 65535) {
      return;
    }
    // clearReferences@5042
    this.clearReferences(mark);
    if (this.corpo != null) {
      if (this.corpo.__mark && -2147483648 != 0) {
        // set_corpo@21069
      } else {
        // clearReferences@6776
        this.corpo.clearReferences(mark);
      }
    }
    if (this.by != null) {
      if (this.by.__mark && -2147483648 != 0) {
        // set_by@21072
      } else {
        // clearReferences@7001
        this.by.clearReferences(mark);
      }
    }
  }

  function unserialize(_: hxbit.Serializer) {
    // unserialize@5072
    this.unserialize(__ctx);
    // doUnserialize@21083
    doUnserialize(__ctx, this);
  }

  function __net_mark_corpo(_: st.Corpo): st.Corpo {
    if (this.corpo != v) {
      // networkSetBit@5031
      this.networkSetBit(1);
    }
    return v;
  }

  function set_corpo(_: st.Corpo): st.Corpo {
    if (this.corpo != v) {
      // networkSetBit@5031
      this.networkSetBit(1);
    }
    this.corpo = v;
    return v;
  }

  function get_networkPropCorpo(): Int {
    return 1;
  }

  function __net_mark_by(_: st.Player): st.Player {
    if (this.by != v) {
      // networkSetBit@5031
      this.networkSetBit(2);
    }
    return v;
  }

  function set_by(_: st.Player): st.Player {
    if (this.by != v) {
      // networkSetBit@5031
      this.networkSetBit(2);
    }
    this.by = v;
    return v;
  }

  function get_networkPropBy(): Int {
    return 2;
  }

  function __net_mark_when(_: Float): Float {
    if (this.when != v) {
      // networkSetBit@5031
      this.networkSetBit(3);
    }
    return v;
  }

  function set_when(_: Float): Float {
    if (this.when != v) {
      // networkSetBit@5031
      this.networkSetBit(3);
    }
    this.when = v;
    return v;
  }

  function get_networkPropWhen(): Int {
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

  function networkFlush(_: hxbit.Serializer) {
    var b1 = this.__bits1;
    var b2 = this.__bits2;
    // networkFlush@5099
    this.networkFlush(ctx);
    if (b1 && 2 != 0) {
      if (this.corpo == null) {
      } else {
        if (this.corpo. == null) {
          this.corpo. = this.corpo;
        }
      }
      ctx.input(this.corpo);
    }
    if (b1 && 4 != 0) {
      if (this.by == null) {
      } else {
        if (this.by. == null) {
          this.by. = this.by;
        }
      }
      ctx.input(this.by);
    }
    if (b1 && 8 != 0) {
      // addFloat@5124
      ctx.addFloat(this.when);
    }
  }

  function networkSync(_: hxbit.Serializer) {
    // networkSync@5100
    this.networkSync(ctx);
    if (this.__bits1 && 2 != 0) {
      this.__host.isSyncingProperty = 1;
      // set_corpo@21069
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 4 != 0) {
      this.__host.isSyncingProperty = 2;
      // set_by@21072
      this.__host.isSyncingProperty = -1;
    }
    if (this.__bits1 && 8 != 0) {
      this.__host.isSyncingProperty = 3;
      // getFloat@358
      ctx.inPos = ctx.inPos + 4;
      // set_when@21075
      this.__host.isSyncingProperty = -1;
    }
  }

  function getVisibilityMask(_: Int): other {
    // getVisibilityMask@5101
    var mask = this.getVisibilityMask(groups) || 14;
    return mask;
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
        return "corpo";
        return "by";
        return "when";
    }
  }
}

static function <none>(_: st.CorpoInvite) {
  // remove@74
  if (reg0.corpo.pendingInvites.array.remove(reg0)) {
    if (reg0.corpo.pendingInvites.obj != null) {
    }
  }
  // remove@5078
  reg0.remove();
}

static function <none>(_: st.Corpo) {
  while (true) {
    // remove@74
    if (reg0.ownedBases.array.remove(null)) {
      if (reg0.ownedBases.obj != null) {
      }
    }
    if (!reg0.ownedBases.array.remove(null)) {
      break;
    }
  }
  while (true) {
    // remove@74
    if (reg0.ownedShips.array.remove(null)) {
      if (reg0.ownedShips.obj != null) {
      }
    }
    if (!reg0.ownedShips.array.remove(null)) {
      break;
    }
  }
}

static function <none>(b: Bool) {}

static function <none>(_: other) {
  // set___credits@6708
}

static function <none>(_: other) {
  // addMoney@6723
  reg0.2.addMoney(reg0.0, reg0.1);
}

static function <none>(_: st.Corpo) {
  // get_value@15807
  switch (get_value(st.$State.CURRENT_MODE).constructorIndex) {
    case 0:
    case 1:
  }
  // getDay@12764
  var day = get_value(st.$State.CURRENT_MODE).0.state.getDay();
  while (day > reg0.lastDailyCheck) {
    // nextDay@6732
    reg0.nextDay();
    if (0 > reg0.lastDailyCheck) {
      // set_lastDailyCheck@6847
    }
    // set_lastDailyCheck@6847
  }
}

static function <none>(_: other) {
  // getPlayer@5073
  // activity@6738
  reg0.1.activity(reg0.1.getPlayer(), ChatMessage(reg0.0));
}

static function <none>(_: other) {
  // get_value@15807
  if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
  } else {
    // thrown@23
    throw thrown("Can't access server on client")
  }
  // checkPurity@12689
  // trim@15799
  // set_internalInfos@6792
  if (reg0.2.internalInfos.length == 0) {
    // set_internalInfos@6792
  }
  reg0.1(true);
}

static function <none>(_: other) {
  // get_value@15807
  if (get_value(st.$State.CURRENT_MODE).constructorIndex == 0) {
  } else {
    // thrown@23
    throw thrown("Can't access server on client")
  }
  // checkPurity@12689
  // trim@15799
  // set_publicDescription@6789
  if (reg0.2.publicDescription.length == 0) {
    // set_publicDescription@6789
  }
  reg0.1(true);
}

static function <none>(_: other) {
  // clearInvites@6745
  reg0.3.clearInvites();
  if (reg0.3.pendingInvites == null) {
  }
  while (reg0.3.pendingInvites.array.length > 0) {
    reg7++;
    if (reg0.3.pendingInvites.array.length <= 0) {
      var i = null;
    }
    i = reg0.3.pendingInvites.array.array[0];
    // get_player@21058
    if (i.get_player() == reg0.2) {
      reg0.0(true);
      return;
    }
  }
  // push@64
  if (reg0.3.pendingInvites.obj != null) {
  }
  reg0.0(true);
}

static function <none>(p: other, _: st.Player) {
  if (reg1 == null) {
    // notify@6924
    notify(p.1, "GenericMessage", "UserNotFound", null, null);
    p.0(false);
    return;
  }
  if (reg1.nameRef.corpo != null) {
    // notify@6924
    notify(p.1, "Corpo", "AlreadyInCorpo", null, null);
    p.0(false);
    return;
  }
  // closure capture
  <construct0>().0 = p.0;
  // closure capture
  <construct0>().1 = p.1;
  // closure capture
  <construct0>().2 = reg1;
  // closure capture
  <construct0>().3 = p.2;
  // closure : <none>@41579
  // transaction@5082
  p.2.transaction((_: other) -> {
    // clearInvites@6745
    reg0.3.clearInvites();
    if (reg0.3.pendingInvites == null) {
    }
    while (reg0.3.pendingInvites.array.length > 0) {
      reg7++;
      if (reg0.3.pendingInvites.array.length <= 0) {
        var i = null;
      }
      i = reg0.3.pendingInvites.array.array[0];
      // get_player@21058
      if (i.get_player() == reg0.2) {
        reg0.0(true);
        return;
      }
    }
    // push@64
    if (reg0.3.pendingInvites.obj != null) {
    }
    reg0.0(true);
  }, null);
}

static function <none>(_: other) {
  if (reg0.2.pendingInvites == null) {
  }
  while (reg0.2.pendingInvites.array.length > 0) {
    reg7++;
    if (reg0.2.pendingInvites.array.length <= 0) {
      var i = null;
    }
    i = reg0.2.pendingInvites.array.array[0];
    if (i != null) {
      // get_player@21058
    }
    if (null == reg0.0) {
      // cancel@21060
      i.cancel();
      reg0.1(true);
      return;
    }
  }
  reg0.1(false);
}

static function <none>(_: other) {
  if (reg0.3.members == null) {
  }
  while (reg0.3.members.array.length > 0) {
    reg7++;
    if (reg0.3.members.array.length <= 0) {
      var m = null;
    }
    m = reg0.3.members.array.array[0];
    if (m.player == reg0.0) {
      if (m.obj != null) {
      }
      m.group = reg0.1;
      break;
    }
  }
  reg0.2(true);
}

static function <none>(_: other) {
  // set___credits@6708
}

static function <none>(_: other) {
  // deleteUser@6716
  reg0.0(true);
}

static function <none>(_: st.Player) {
  if (reg0.selfCorpo.ownedBases == null) {
  }
  while (reg0.selfCorpo.ownedBases.array.length > 0) {
    reg7++;
    if (reg0.selfCorpo.ownedBases.array.length <= 0) {
      var sb = null;
    }
    sb = reg0.selfCorpo.ownedBases.array.array[0];
    if (sb != null) {
      // cancelRoutesForOwnershipChange@17449
      sb.spaceRoutes.cancelRoutesForOwnershipChange();
    }
  }
}

static function <none>(_: other) {
  // set_customName@6786
  // set_databaseKey@5026
  reg0.1(true);
}

static function <none>(_: other) {
  // spend@6721
}

static function <none>(c: other, _: st.Corpo) {
  if (reg1 != null) {
    if (reg1 == c.5) {
    }
    c.1(false);
    return;
  }
  // closure : <none>@41587
  // transaction@5082
  c.5.transaction((_: other) -> {
    // set_customName@6786
    // set_databaseKey@5026
    reg0.1(true);
  }, null);
  // closure : <none>@41588
  // transaction@5082
  c.2.selfCorpo.transaction((_: other) -> {
    // spend@6721
  }, null);
}

static function <none>(_: other) {
  if (reg0.3.members == null) {
  }
  while (reg0.3.members.array.length > 0) {
    reg8++;
    if (reg0.3.members.array.length <= 0) {
      var m = null;
    }
    m = reg0.3.members.array.array[0];
    if (m.group == reg0.0) {
      // notify@6924
      notify(reg0.2, "Corpo", "GroupIsUsed", null, null);
      reg0.1(false);
      return;
    }
  }
  if (reg0.3.groups.array.length <= reg0.0) {
  }
  // remove@74
  if (reg0.3.groups.array.remove(reg0.3.groups.array.array[reg0.0])) {
    if (reg0.3.groups.array.array[reg0.0] != null) {
      // unbindHost@6885
      reg0.3.groups.array.array[reg0.0].unbindHost();
    }
    if (reg0.3.groups.obj != null) {
    }
  }
  while (reg0.3.groups.array.length > reg0.0) {
    var i = reg0.0;
    i++;
    if (reg0.3.groups.array.length <= i) {
    }
    if (reg0.3.groups.array.array[i].obj != null) {
    }
    reg0.3.groups.array.array[i].index = reg0.3.groups.array.array[i].index - 1;
  }
  if (reg0.3.members == null) {
  }
  while (reg0.3.members.array.length > 0) {
    reg8++;
    if (reg0.3.members.array.length <= 0) {
      m = null;
    }
    m = reg0.3.members.array.array[0];
    if (m.group > reg0.0) {
      if (m.obj != null) {
      }
      m.group = m.group - 1;
    }
  }
  reg0.1(true);
}

static function <none>(_: other) {
  if (reg0.3.groups == null) {
  }
  while (reg0.3.groups.array.length > 0) {
    reg7++;
    if (reg0.3.groups.array.length <= 0) {
      var g = null;
    }
    g = reg0.3.groups.array.array[0];
    if (g.name == reg0.0) {
      // notify@6924
      notify(reg0.2, "Corpo", "GroupInvalidName", null, null);
      reg0.1(false);
      return;
    }
  }
  g = new st.CorpoGroup@1832(reg0.3.groups.array.length);
  if (reg0.3.groups.array.length == 1) {
    // push@64
    if (g.rights.obj != null) {
    }
  }
  if (g.obj != null) {
  }
  g.name = reg0.0;
  if (g != null) {
    if (reg0.3.groups == null) {
    } else {
      if (reg0.3.groups. == null) {
        reg0.3.groups. = reg0.3.groups;
      }
    }
    // bindHost@6884
    g.bindHost(reg0.3.groups, 0);
  }
  // push@64
  if (reg0.3.groups.obj != null) {
  }
  reg0.1(true);
}

static function <none>(_: other) {
  if (reg0.1) {
  }
  var tid = reg0.0 + 1;
  var g = if (reg0.3.groups.array.length <= reg0.0) {
    null;
  } else {
    reg0.3.groups.array.array[reg0.0];
  };
  var other = if (reg0.3.groups.array.length <= tid) {
    null;
  } else {
    reg0.3.groups.array.array[tid];
  };
  if (other != null) {
    if (reg0.0 != 0) {
    }
  }
  if (tid == 0) {
    reg0.2(false);
    return;
  }
  if (reg0.3.groups.array.length <= tid) {
  }
  if (reg0.3.groups.array.array[tid] != null) {
    // unbindHost@6885
    reg0.3.groups.array.array[tid].unbindHost();
  }
  if (g != null) {
    if (reg0.3.groups == null) {
    } else {
      if (reg0.3.groups. == null) {
        reg0.3.groups. = reg0.3.groups;
      }
    }
    // bindHost@6884
    g.bindHost(reg0.3.groups, 0);
  }
  if (reg0.3.groups.array.length <= tid) {
    // __expand@84
    reg0.3.groups.array.__expand(tid);
  }
  reg0.3.groups.array.array[tid] = g;
  if (reg0.3.groups.obj != null) {
  }
  if (reg0.3.groups.array.length <= reg0.0) {
  }
  if (reg0.3.groups.array.array[reg0.0] != null) {
    // unbindHost@6885
    reg0.3.groups.array.array[reg0.0].unbindHost();
  }
  if (other != null) {
    if (reg0.3.groups == null) {
    } else {
      if (reg0.3.groups. == null) {
        reg0.3.groups. = reg0.3.groups;
      }
    }
    // bindHost@6884
    other.bindHost(reg0.3.groups, 0);
  }
  if (reg0.3.groups.array.length <= reg0.0) {
    // __expand@84
    reg0.3.groups.array.__expand(reg0.0);
  }
  reg0.3.groups.array.array[reg0.0] = other;
  if (reg0.3.groups.obj != null) {
  }
  if (g.obj != null) {
  }
  g.index = tid;
  if (other.obj != null) {
  }
  other.index = reg0.0;
  if (reg0.3.members == null) {
  }
  while (reg0.3.members.array.length > 0) {
    reg9++;
    if (reg0.3.members.array.length <= 0) {
      var m = null;
    }
    m = reg0.3.members.array.array[0];
    if (m.group == reg0.0) {
      if (m.obj != null) {
      }
      m.group = tid;
    }
    if (m.group == tid) {
      if (m.obj != null) {
      }
      m.group = reg0.0;
    }
  }
  reg0.2(true);
}

static function <none>(_: other) {
  if (reg0.5.groups.array.length <= reg0.0) {
  }
  if (reg0.3.length <= 0) {
    // __expand@84
    reg0.3.__expand(0);
  }
  reg0.3.array[0] = reg0.5.groups.array.array[reg0.0];
  if (reg0.4 != null) {
    if (reg0.4 == "") {
    }
    if (reg0.3.length <= 0) {
    }
    if (reg0.3.array[0].obj != null) {
      if (reg0.3.length <= 0) {
      }
      if (reg0.3.length <= 0) {
      }
    }
    if (reg0.3.length <= 0) {
    }
    reg0.3.array[0].name = reg0.4;
  }
  if (reg0.1.rights != null) {
    if (reg0.0 != 0) {
      // alloc_array@333
      // <none>@334
      var out = <none>(alloc_array([missing expr], 0));
      while (reg0.1.rights.length > 0) {
        if (reg0.1.rights.length <= 0) {
          var r = null;
        }
        r = reg0.1.rights.array[0];
        0++;
        // isRightAvailable@6757
        if (reg0.5.isRightAvailable(r)) {
          // indexOf@75
          if (0 > out.indexOf(r, null)) {
            // push@64
          }
        }
      }
      if (reg0.3.length <= 0) {
      }
      // hasRight@11613
      if (reg0.3.array[0].hasRight("CorpoDefaultGroup")) {
        // indexOf@75
        if (0 > out.indexOf("CorpoDefaultGroup", null)) {
          // push@64
        }
      }
      if (out == null) {
      }
      if (reg0.3.length <= 0) {
      }
      if (reg0.3.array[0].obj != null) {
        if (reg0.3.length <= 0) {
        }
        if (reg0.3.length <= 0) {
        }
      }
      if (reg0.3.length <= 0) {
      }
      if (reg0.3.array[0].rights != null) {
        if (reg0.3.length <= 0) {
        }
        // unbindHost@6885
        reg0.3.array[0].rights.unbindHost();
      }
      if (reg0.3.length <= 0) {
      }
      reg0.3.array[0].rights = new hxbit.ArrayProxyData@935(out);
      if (new hxbit.ArrayProxyData@935(out) != null) {
        if (reg0.3.length <= 0) {
        }
        if (reg0.3.array[0] == null) {
        } else {
          if (reg0.3.array[0]. == null) {
            reg0.3.array[0]. = reg0.3.array[0];
          }
        }
        // bindHost@6884
        new hxbit.ArrayProxyData@935(out).bindHost(reg0.3.array[0], 0);
      }
      if (reg0.3.length <= 0) {
      }
      // hasRight@11613
      if (reg0.3.array[0].hasRight("CorpoDefaultGroup")) {
        if (reg0.5.groups == null) {
        }
        while (reg0.5.groups.array.length > 0) {
          reg7++;
          if (reg0.5.groups.array.length <= 0) {
            var g2 = null;
          }
          g2 = reg0.5.groups.array.array[0];
          if (g2.index != 0) {
            if (g2.index != reg0.0) {
              // remove@74
              if (g2.rights.array.remove("CorpoDefaultGroup")) {
                if (g2.rights.obj != null) {
                }
              }
            }
          }
        }
      }
    }
  }
  reg0.2(true);
}

static function <none>(_: other) {
  if (reg0.0.length <= 0) {
  }
  var from = reg0.1.selfCorpo;
  var to = reg0.3;
  if (reg0.0.length <= 0) {
  }
  if (reg0.0.length <= 0) {
    // __expand@196
    reg0.0.__expand(0);
  }
  reg0.0.bytes[0 << 3] = -reg0.0.bytes[0 << 3];
  from = reg0.3;
  to = reg0.1.selfCorpo;
  if (reg0.0.length <= 0) {
  }
  reg0.2(false);
  if (reg0.0.length <= 0) {
  }
  // set___credits@6708
  if (reg0.0.length <= 0) {
  }
  // set___credits@6708
  reg0.2(true);
}

static function <none>(_: other) {
  // ownsAsset@6762
  if (reg0.2.ownsAsset(reg0.0)) {
    reg0.1(true);
    return;
  }
  if (reg0.5.length <= 0) {
    // __expand@332
    reg0.5.__expand(0);
  }
  reg0.5.bytes[0 << 2]++;
  reg0.5.bytes[0 << 2] = reg0.5.bytes[0 << 2];
  if (reg0.5.length <= 0) {
  }
  if (reg0.5.bytes[0 << 2] > reg0.4) {
    reg0.1(false);
    return;
  }
  if (reg0.6.length <= 0) {
  }
  // delay@2867
}

static function <none>(_: other) {
  if (!reg0.0.<field22>()) {
    // __add__@21
    new dynobj@10325()["fileName"] = "src/lib/Error.hx";
    new dynobj@10325()["lineNumber"] = 101;
    new dynobj@10325()["className"] = "lib.Error";
    new dynobj@10325()["methodName"] = "logError";
    trace("[ERROR] " + "Should change ownership on the asset's server");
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
    logError("spacecraft", getVersion(), "Should change ownership on the asset's server", false, new dynobj@10325(), null, null);
    return;
  }
  if (reg0.0.parentState != reg0.2) {
    // __add__@21
    new dynobj@10325()["fileName"] = "src/lib/Error.hx";
    new dynobj@10325()["lineNumber"] = 101;
    new dynobj@10325()["className"] = "lib.Error";
    new dynobj@10325()["methodName"] = "logError";
    trace("[ERROR] " + "Can't transfer asset not owned by corpo");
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
    logError("spacecraft", getVersion(), "Can't transfer asset not owned by corpo", false, new dynobj@10325(), null, null);
    return;
  }
  // check@14
  var base = if (ent.$SpaceBase.check(reg0.0)) {
    reg0.0;
  } else {
    null;
  };
  if (base != null) {
    // indexOf@75
    if (0 <= reg0.2.ownedBases.array.indexOf(base, null)) {
      // getAttribute@6720
      return;
      // isOverBuildLimit@17170
      if (base.isOverBuildLimit(reg0.1)) {
        return;
      }
      if (reg0.1.singlePlayer != null) {
        if (base.buildings == null) {
        }
        while (base.buildings.array.length > 0) {
          reg29++;
          if (base.buildings.array.length <= 0) {
            var b = null;
          }
          b = base.buildings.array.array[0];
          if (b.configFlags && 1 << 14 != 0) {
            return;
          }
        }
      }
      // set_parentState@5027
      // remove@74
      if (reg0.2.ownedBases.array.remove(base)) {
        if (reg0.2.ownedBases.obj != null) {
        }
      }
      // indexOf@75
      if (0 > reg0.1.ownedBases.array.indexOf(base, null)) {
        // push@64
        if (reg0.1.ownedBases.obj != null) {
        }
      }
      // broadcastSync@5035
      base.broadcastSync();
      // onTransfer@17167
      base.onTransfer(reg0.2, reg0.1);
      if (reg0.3.length <= 0) {
        // __expand@84
        reg0.3.__expand(0);
      }
      reg0.3.array[0] = true;
      return;
    }
  }
  // check@14
  var ship = if (ent.$Ship.check(reg0.0)) {
    reg0.0;
  } else {
    null;
  };
  if (ship != null) {
    // indexOf@75
    if (0 <= reg0.2.ownedShips.array.indexOf(ship, null)) {
      // getAttribute@6720
      return;
      if (reg0.2.ownedShips.array.length == 1) {
        if (reg0.2.singlePlayer != null) {
          return;
        }
      }
      if (reg0.1.singlePlayer != null) {
        if (ship.lastUser != null) {
        }
        if (null == ship) {
        }
        if (null != null) {
        }
      }
      if (false) {
        if (ship.lastUser != null) {
        }
        if (null == ship) {
        }
        if (null != reg0.1.singlePlayer) {
        }
      }
      if (false) {
        return;
      }
      // set_parentState@5027
      // remove@74
      if (reg0.2.ownedShips.array.remove(ship)) {
        if (reg0.2.ownedShips.obj != null) {
        }
      }
      // indexOf@75
      if (0 > reg0.1.ownedShips.array.indexOf(ship, null)) {
        // push@64
        if (reg0.1.ownedShips.obj != null) {
        }
      }
      // broadcastSync@5035
      ship.broadcastSync();
      if (reg0.3.length <= 0) {
        // __expand@84
        reg0.3.__expand(0);
      }
      reg0.3.array[0] = true;
      return;
    }
  }
}

static function <none>(_: other) {
  if (reg0.2.length <= 0) {
  }
  if (reg0.2.array[0]) {
    // check@14
    var sb = if (ent.$SpaceBase.check(reg0.0)) {
      reg0.0;
    } else {
      null;
    };
    if (sb != null) {
      // cancelRoutesForOwnershipChange@17449
      sb.spaceRoutes.cancelRoutesForOwnershipChange();
    }
  }
  if (reg0.2.length <= 0) {
  }
  reg0.1(reg0.2.array[0]);
}

static function <none>(_: other) {
  if (reg0.1.length <= 0) {
    // __expand@332
    reg0.1.__expand(0);
  }
  reg0.1.bytes[0 << 2]++;
  reg0.1.bytes[0 << 2] = reg0.1.bytes[0 << 2];
  // destroy@6764
  reg0.3.destroy(reg0.0, reg0.1.bytes[0 << 2]);
}

static function <none>(_: other) {
  if (reg0.3.ownedBases == null) {
  }
  while (reg0.3.ownedBases.array.length > 0) {
    reg7++;
    if (reg0.3.ownedBases.array.length <= 0) {
      var b = null;
    }
    b = reg0.3.ownedBases.array.array[0];
    // isCurrentServer@17120
    if (!b.isCurrentServer()) {
      // serverBroadcast@14278
      $Main.CNX.serverBroadcast([unknown enum variant], b.__uid);
      if (reg0.2.length <= 0) {
        // __expand@84
        reg0.2.__expand(0);
      }
      reg0.2.array[0] = true;
    }
  }
  if (reg0.2.length <= 0) {
  }
  if (reg0.2.array[0]) {
    if (reg0.1.length <= 0) {
    }
    if (reg0.1.bytes[0 << 2] > 4) {
      // __add__@21
      new dynobj@10325()["fileName"] = "src/lib/Error.hx";
      new dynobj@10325()["lineNumber"] = 101;
      new dynobj@10325()["className"] = "lib.Error";
      new dynobj@10325()["methodName"] = "logError";
      trace("[ERROR] " + "Failed to destroy corpo");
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
      logError("spacecraft", getVersion(), "Failed to destroy corpo", false, new dynobj@10325(), null, null);
      reg0.0(false);
      return;
    }
    // closure : <none>@41599
    // delay@2867
    return;
  }
  // copy@22559
  if (copy(reg0.3.ownedBases) == null) {
  }
  while (copy(reg0.3.ownedBases).array.length > 0) {
    reg7++;
    if (copy(reg0.3.ownedBases).array.length <= 0) {
      b = null;
    }
    b = copy(reg0.3.ownedBases).array.array[0];
    // doAbandon@17151
    b.doAbandon();
  }
  // copy@22559
  if (copy(reg0.3.ownedShips) == null) {
  }
  while (copy(reg0.3.ownedShips).array.length > 0) {
    reg7++;
    if (copy(reg0.3.ownedShips).array.length <= 0) {
      var s = null;
    }
    s = copy(reg0.3.ownedShips).array.array[0];
    // remove@5078
    s.remove();
  }
  // remove@5078
  reg0.3.remove();
}

static function <none>(_: other) {
  if (reg0.1.length <= 0) {
  }
  if (!reg0.1.array[0]) {
    reg0.0(true);
  }
}

static function <none>(_: other) {
  // get@532
  var inf = $Data.permit.byId.get(reg0.0);
  if (inf.group == 6) {
    // hasLicense@6767
    if (reg0.3.hasLicense(reg0.0)) {
      var isReq = false;
      if (reg0.3.unlocked == null) {
      }
      while (reg0.3.unlocked.array.length > 0) {
        reg10++;
        if (reg0.3.unlocked.array.length <= 0) {
          var p = 0;
        }
        p = reg0.3.unlocked.array.bytes[0 << 3];
        // get@1917
        while (get(p).requires.length > 0) {
          reg16++;
          if (get(p).requires.length <= 0) {
            var req = null;
          }
          req = get(p).requires.array[0];
          if (req.permit == reg0.0) {
            isReq = true;
          }
        }
      }
      if (isReq) {
        reg0.1(false);
        return;
      }
      // addMoney@6723
      reg0.3.addMoney(inf.cost * $Const.CorpoPermitRefundFactor, Permit(reg0.0));
      // fromKind@1919
      // remove@109
      if (reg0.3.unlocked.array.remove(fromKind(reg0.0))) {
        if (reg0.3.unlocked.obj != null) {
        }
      }
      reg0.3._unlocked = null;
      // updatePermitsChanges@6766
      reg0.3.updatePermitsChanges();
      reg0.1(true);
      return;
    }
  }
  // checkLicenseRequirement@6768
  if (reg0.3.checkLicenseRequirement(reg0.2, inf) != null) {
    reg0.1(false);
    return;
  }
  if (inf.group == 5) {
    if (inf.cost > reg0.3.licensePoints) {
      reg0.1(false);
      return;
    }
    // set_licensePoints@6807
  } else {
    reg0.1(false);
    return;
    // spend@6721
  }
  // fromKind@1919
  // push@98
  if (reg0.3.unlocked.obj != null) {
  }
  reg0.3._unlocked = null;
  // updatePermitsChanges@6766
  reg0.3.updatePermitsChanges();
  // notify@11429
  reg0.2.progress.notify(PermitUnlock(inf.id));
  reg0.1(true);
}

static function <none>(_: other) {
  if (reg0.0 != null) {
    if (reg0.0.length == 12) {
      // string_compare@2484
    }
  }
  if (string_compare(reg0.0.bytes, "CorpoCredits", reg0.0.length) != 0) {
    if (reg0.0 != null) {
      if (reg0.0.length == 15) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(reg0.0.bytes, "CorpoReputation", reg0.0.length) != 0) {
    if (reg0.0 != null) {
      if (reg0.0.length == 13) {
        // string_compare@2484
      }
    }
  }
  if (string_compare(reg0.0.bytes, "LicensePoints", reg0.0.length) != 0) {
    reg0.2(false);
    return;
    // set___credits@6708
  } else {
    // addReputation@6739
    reg0.3.addReputation(reg0.1);
    // set_licensePoints@6807
  }
  reg0.2(true);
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

