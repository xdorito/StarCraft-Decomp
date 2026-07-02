// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class mpman.client.$Message extends hl.Enum {
  var ChangeUser: other;
  var ConnectionFailure: other;
  var InvitationRefused: other;
  var InviteInProgress: other;
  var Kicked: other;
  var PadDisconnected: other;
  var PadDisconnectedJp: other;
  var SaveFailure: other;
  var SessionFull: other;
  var XblRestrictedCommunication: other;
  var XblRestrictedCrossplay: other;
  var XblRestrictedMultiplayer: other;

  dynamic function Custom(): other {
    return Custom(reg0);
  }
}

