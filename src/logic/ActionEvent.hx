// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class logic.$ActionEvent extends hl.Enum {
  var DockingComplete: other;

  dynamic function CompleteContract(): other {
    return CompleteContract(reg0);
  }

  dynamic function Study(_: Int): other {
    return Study(reg0, reg1);
  }

  dynamic function ScanResource(_: Int): other {
    return ScanResource(reg0, reg1);
  }

  dynamic function ShipCreated(): other {
    return ShipCreated(reg0);
  }

  dynamic function CompleteInstance(): other {
    return CompleteInstance(reg0);
  }

  dynamic function Discover(): other {
    return Discover(reg0);
  }

  dynamic function FTL(_: ent.System): other {
    return FTL(reg0, reg1);
  }

  dynamic function Drop(_: Int): other {
    return Drop(reg0, reg1);
  }

  dynamic function GainXP(_: Int): other {
    return GainXP(reg0, reg1);
  }

  dynamic function ShipRemoved(): other {
    return ShipRemoved(reg0);
  }

  dynamic function CraftFinished(): other {
    return CraftFinished(reg0);
  }

  dynamic function DeployBuilding(): other {
    return DeployBuilding(reg0);
  }

  dynamic function GatherResource(_: Int): other {
    return GatherResource(reg0, reg1);
  }

  dynamic function ShipSkillsModified(): other {
    return ShipSkillsModified(reg0);
  }

  dynamic function UnlockedPermit(): other {
    return UnlockedPermit(reg0);
  }

  dynamic function PlanetDiscoverProgress(): other {
    return PlanetDiscoverProgress(reg0);
  }

  dynamic function FarmUnroot(): other {
    return FarmUnroot(reg0);
  }

  dynamic function FarmGather(): other {
    return FarmGather(reg0);
  }

  dynamic function RevealResource(_: Int): other {
    return RevealResource(reg0, reg1);
  }

  dynamic function MissionComplete(_: Bool): other {
    return MissionComplete(reg0, reg1);
  }

  dynamic function LeaveOrbit(): other {
    return LeaveOrbit(reg0);
  }

  dynamic function LocationChanged(): other {
    return LocationChanged(reg0);
  }

  dynamic function ObtainResource(_: Int, _: ent.Planet, _: other): other {
    return ObtainResource(reg0, reg1, reg2, reg3);
  }

  dynamic function Trade(_: Int, _: Float): other {
    return Trade(reg0, reg1, reg2);
  }

  dynamic function ShipModified(_: other): other {
    return ShipModified(reg0, reg1);
  }

  dynamic function Craft(_: Int): other {
    return Craft(reg0, reg1);
  }

  dynamic function EnterOrbit(): other {
    return EnterOrbit(reg0);
  }

  dynamic function SpecialAction(): other {
    return SpecialAction(reg0);
  }
}

