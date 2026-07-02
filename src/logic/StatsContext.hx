// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class logic.$StatsContext extends hl.Enum {
  var Bus: other;
  var ContractCompleted: other;
  var Fee: other;
  var LocateResource: other;
  var MarketplaceGoods: other;
  var MarketplaceTax: other;
  var Respawn: other;
  var Upkeep: other;

  dynamic function Sell(): other {
    return Sell(reg0);
  }

  dynamic function Special(): other {
    return Special(reg0);
  }

  dynamic function Permit(): other {
    return Permit(reg0);
  }

  dynamic function Buy(): other {
    return Buy(reg0);
  }

  dynamic function MissionReward(): other {
    return MissionReward(reg0);
  }

  dynamic function Action(): other {
    return Action(reg0);
  }
}

