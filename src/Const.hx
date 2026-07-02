// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class $Const extends hl.Class {
  var STENCIL_NONE: Int;
  var STENCIL_OUTLINE: Int;
  var STENCIL_SHIP_DECAL: Int;
  var LAYER_ARROW: Int;
  var LAYER_HUD: Int;
  var LAYER_UI: Int;
  var LAYER_POPUP: Int;
  var LAYER_DROPDOWN: Int;
  var LAYER_TIP: Int;
  var LAYER_CURSOR: Int;
  var NETWORK_VERSION: Int;
  var DISTANCE_TO_NANOPARSEC: Float;
  var NANOPARSEC_TO_DISTANCE: Float;
  var HOUR: Int;
  var DAY: Int;
  var WEEK: Int;
  var EDITOR_RISK_COLOR: <none>;
  var EDITOR_WARNING_COLOR: <none>;
  var EDITOR_PRIMARY_MATERIAL: hl.types.ArrayObj;
  var EDITOR_SECONDARY_MATERIAL: hl.types.ArrayObj;
  var GAME_VERSION: <none>;
  var WATERMARK: <none>;
  var VERSION_SUFFIX: Dynamic;
  var STEAM_APP_ID: Int;
  var MPMAN_GAME_NAME: <none>;
  var ANALYTICS_ENDPOINT: <none>;
  var VERSION: <none>;
  var S3D_CELL_SIZE: Float;
  var ROM_VALUES: hl.types.ArrayBytes_Int;
  var ROM_STRS: hl.types.ArrayObj;
  var SpeedAttenuationFactor: Float;
  var MinModuleConsumptionDuration: Float;
  var ThrustPower: Float;
  var LowEnergyPowerThreshold: Float;
  var ResourceScanningTimeBase: Float;
  var ResourceScanningTimePerTier: Float;
  var LowEnergyBoostAlert: Float;
  var MinThrustTrail: Float;
  var MaxThrustTrail: Float;
  var ThrustTrail_CombatScale: Float;
  var PersonaDeployMaxDistance: Float;
  var PersonaDismantleMaxDistance: Float;
  var ShipInteractDistance: Float;
  var MaxStorageInteractionDistance: Float;
  var MaxCapsuleInteractionDistance: Float;
  var PopupTime: Float;
  var CombatPopupTime: Float;
  var EntitySyncInterpolatePosSpeed: Float;
  var EntitySyncInterpolatePosDist: Float;
  var EntitySyncInterpolateTurnSpeed: Float;
  var EntityDynamicSyncDuration: Float;
  var LiquidTransitionSpeed: Float;
  var InstanceDiscoverRange: Float;
  var PlayerAttributeBaseXP: Float;
  var PlayerAttributeMultiplierXP: Float;
  var PlayerAttributeMultiplierXP_2: Float;
  var PlayerAttributeMaxLevel: Int;
  var RadioactivityAttenuation: Float;
  var RadioactivityToHealth: Float;
  var RadioactivityToDurability: Float;
  var RadioactivityDamageLimit: Float;
  var HeatToDurability: Float;
  var InstanceDeathRespawnHealthPercent: Float;
  var PersonaDeathRespawnHealthPercent: Float;
  var DeathTowingCargoLossProbability: Float;
  var RespawnTowingDelay: Float;
  var TorchlightBatteryDrainSpeed: Float;
  var ShipOnBoardSmelterTimeFactor: Float;
  var PersonaDefaultEquipPoints: Float;
  var PersonaMaxDamages: Float;
  var PersonaHealStartDelay: Float;
  var PersonaHealTickDelay: Float;
  var PersonaHealAmount: Float;
  var PersonaHandsDamage: Float;
  var Persona_RoamingHandlingDistance: Float;
  var PersonaTemperatureDisplayLag: Float;
  var PersonaBaseColdProtection: Float;
  var PersonaBaseHeatProtection: Float;
  var PersonaTemperatureToDamage: Float;
  var PersonaUnderwaterDamage: Float;
  var PersonaUnderwaterDamageCooldown: Float;
  var PersonaFreezeCamDistance: Float;
  var PersonaFPS_PitchOffset: Float;
  var PersonaFPS_BobHorizontalAmount: Float;
  var PersonaFPS_BobVerticalAmount: Float;
  var PersonaFPS_BobRollAmount: Float;
  var PersonaFPS_BobFrequency: Float;
  var PersonaFPS_BobLag: Float;
  var PersonaFPS_BobFactorInBuilding: Float;
  var PersonaResourceCollectTime: Float;
  var PersonaResourceUnrootTime: Float;
  var Roaming_MeleeMinDist: Float;
  var Roaming_AggroMinDist: Float;
  var Roaming_RepelRange: Float;
  var PersonaBusBaseCost: Float;
  var PersonaBusPerDistanceCost: Float;
  var PersonaBusPerJumpCost: Float;
  var PersonaBusInventoryCost: Float;
  var PersonaBusInventoryFranchise: Float;
  var LandingZCalculationStepSize: Float;
  var LandingZAreaRatioThreshold: Float;
  var LandingPointsRemovePercent: Float;
  var LandingPointsStepSizeX: Float;
  var LandingPointsStepSizeY: Float;
  var LandingGroundDistanceCheck: Float;
  var LandingGroundDistanceCheckDiscard: Float;
  var LandingGroundVariationThreshold: Float;
  var LandingPitchThreshold: Float;
  var LandingPersonaGroundDistanceCheck: Float;
  var Landing_LevitateFrequency: Float;
  var Landing_LevitateAxisAmplitude: hl.types.ArrayBytes_Float;
  var TakeOffAboveDistance: Float;
  var TakeOffPower: Float;
  var TakeOffPowerPad: Float;
  var TakeOffDelay: Float;
  var TakeOffDuration: Float;
  var HeatToTemperatureRatio: Float;
  var NaturalHeatPlanetAdjustScale: Float;
  var NaturalHeatSpaceAdjustScale: Float;
  var ByproductHeatProdColdPlanetScale: Float;
  var ByproductHeatDiffHotPlanetScale: Float;
  var PlanetExternalTemperatureThreshold: Float;
  var PlanetExternalTemperatureAltitudeOffset: Float;
  var PlanetExternalTemperatureDarknessPower: Float;
  var PlanetExternalTemperatureDarknessOffset: Float;
  var PlanetExternalTemperatureDarknessLight: other;
  var SystemHotTemperature: other;
  var StarHeatMinDistance: Float;
  var StarHeatMaxDistance: Float;
  var StarTemperature: Float;
  var DeathByStarDistance: Float;
  var VisibleTempAtTrueTemp0: Float;
  var VisibleTempAtTrueTempNeg100: Float;
  var VisibleTempAtTrueTempPos100: Float;
  var VisibleTempSlopeAt0: Float;
  var OverheatTemperature: Float;
  var CriticalHeatTemperature: Float;
  var ColdTemperature: Float;
  var FreezeTemperature: Float;
  var CriticalColdTemperature: Float;
  var OverheatSkillAccidentalityScale: Float;
  var OverheatSkillAccidentalityHullDamageMin: Float;
  var OverheatSkillAccidentalityHullDamageMax: Float;
  var OverheatCooldown: Float;
  var HullHeatDamageScale: Float;
  var HullHeatDamagePower: Float;
  var ToolColdFactorScale: Float;
  var HeatFxTrigger: Float;
  var HeatFxMultiplier: Float;
  var HeatFxMax: Float;
  var FrostFxTrigger: Float;
  var FrostFxMultiplier: Float;
  var FrostFxMax: Float;
  var OverheatProgressWidgetVisible: Float;
  var FreezeProgressWidgetVisible: Float;
  var BaseOverpressure: Float;
  var MetersPerPressureUnderwater: Float;
  var PressureCrushingPerSecond: Float;
  var PressureRestorationSpeed: Float;
  var PressureRestorationPower: Float;
  var AverageTimeBetweenPressureHit: Float;
  var MinTimeBetweenPressureHit: Float;
  var CrushingPerPressureHit: Float;
  var DamagePerPressureHit: Float;
  var PressureShipResistance: Float;
  var ResourceRadarAltitudeFar: Float;
  var ResourceRadarAltitudeFarFadeDistance: Float;
  var ResourceRadarProximityDistance: Float;
  var ResourceRadarDiscoveryDistance: Float;
  var ResourceRadarMaxScale: Float;
  var ResourceRadarMinScale: Float;
  var ResourceRadarFar: Float;
  var ResourceRadarGaugeFadeInSpeed: Float;
  var ResourceRadarIconFadeInSpeed: Float;
  var ResourceRadarIconFadeOutSpeed: Float;
  var ResourceRadarMaskingFadeSpeed: Float;
  var ResourceRadarIconActivationDelay: Float;
  var ResourceRadarIconStickSpeed: Float;
  var ResourceRadarFxDuration: Float;
  var ResourceRadarFxFadeDuration: Float;
  var ResourceRadarSplitThreshold: Float;
  var ResourceRadarMergeThreshold: Float;
  var ResourceRadarImportantRandomPos: Float;
  var ResourceRadarImportantDistFactor: Float;
  var ResourceRadarDepositRangeBonus: Float;
  var ShipRadarDetectDistance: Float;
  var ShipAutoDetectDistance: Float;
  var RadarRotSpeed: Float;
  var RadarRotCurve: hl.types.ArrayBytes_Float;
  var RadarRotFxSpeed: Float;
  var NearbyRadarLookFrontDistance: Float;
  var NearbyRadarFrequency: Float;
  var NearbyRadarAmplitude: Float;
  var NearbyRadarTimeOffset: Float;
  var RadarWreckFinderDistanceFactor: Float;
  var ResourceRadarBlipAngle: Float;
  var ResourceRadarBlipFadeInSpeed: Float;
  var ResourceRadarBlipDuration: Float;
  var ResourceRadarBlipFadeOutSpeed: Float;
  var DismantleDuration: Float;
  var DiscoveryHudDuration: Float;
  var RespawnPopupDelay: Float;
  var DiscoveryRange: Float;
  var StationDistance: Float;
  var StationDistanceLightVisibility: Float;
  var DistanceImpostor: Float;
  var DisplayResHudShipRangeScale: Float;
  var ShipGatherDistance: Float;
  var ResourceInteractiveRadiusCoef: Float;
  var MinResourceInteractiveRadius: Float;
  var MiningBaseTime: Float;
  var DepositMiningBaseTime: Float;
  var OfflineProduceSpeed: Float;
  var ToolSlowdownLowTier: Float;
  var ToolSpeedupHighTier: Float;
  var MultiLaserPowerScale: Float;
  var MiningIdleTimeout: Float;
  var ResourceLocateTimeout: Float;
  var OreMiningAspirationTime: Float;
  var OreMiningProgressUpdateBeam: Float;
  var OreMiningBeamMoveAdjust: Float;
  var MiningShakeMaxTime: Float;
  var MiningShakeStartAmplitude: Float;
  var TargetInputFacingDeactivationThreshold: Float;
  var ResourceRegenTime: Float;
  var ResourceAntiStarvationMinRatio: Float;
  var PlanetWaterPumpingRatio: Float;
  var MiningDefaultPower: Float;
  var TurretRotationSpeed: Float;
  var TurretFireDelay: Float;
  var MissileMinDistance: Float;
  var FTLAnimMinTravelDelay: Float;
  var FTLShieldStartTime: Float;
  var FTLJumpPlanetProximity: Float;
  var FTLJumpMinPlanetAngle: Float;
  var FTLJumpMaxPlanetAngle: Float;
  var FTOilStaticCost: Float;
  var FTOilCostPerNP: Float;
  var FTOilWeightCostPower: Float;
  var FTOilCostUndiscovered: Float;
  var FTLMinDamageRatio: Float;
  var FTLMaxDamageRatio: Float;
  var FTLMinCritDamageRatio: Float;
  var FTLMaxCritDamageRatio: Float;
  var FTLMaxUsefulOverflowRatio: Float;
  var FTLMaxCritProba: Float;
  var FTLDamageFactor: Float;
  var FTLMaxCritDamageRatioAnomaly: Float;
  var FTLMaxUsefulOverflowRatioAnomaly: Float;
  var FTLOilUsageOffsetAnomaly: Float;
  var TowingBaseCost: Float;
  var TowingPerDistanceCost: Float;
  var TowingPerJumpCost: Float;
  var CombatDeathSequenceTime: Float;
  var CombatMaxEngageDist: Float;
  var CombatEvasionDistance: Float;
  var GroupHudSplitDistance: Float;
  var CombatMaxRange: Float;
  var Combat_EquilibriumSpeed_Ratio: Float;
  var Combat_AttractSpeedWeight: Float;
  var CombatManeuveringBaseValue: Float;
  var CombatManeuveringExponent: Float;
  var GainAccuracyFromTagShortRange: Float;
  var GainAccuracyFromShortRangeBack: Float;
  var GainAgilityFromSpeed: Float;
  var LoseAgilityFromWeight: Float;
  var GainAgilityFromSlippery: Float;
  var MaxWeightPercentIgnoredForAgility: Float;
  var HitChanceExpScale: Float;
  var BaseCriticalProba: Float;
  var BaseMissProba: Float;
  var CriticalHitDamageMultiplier: Float;
  var SustainPhase_BaseMinDuration: Float;
  var SustainPhase_BaseMaxDuration: Float;
  var TransitionPhase_BaseMinDuration: Float;
  var TransitionPhase_BaseMaxDuration: Float;
  var TransitionPhase_RandCoeffMax: Float;
  var TransitionPhase_BonusForBestScore: Float;
  var TransitionPhase_LowScoreCutoff: Float;
  var TransitionPhase_DisplayRemainingTime: Float;
  var PositioningDistance_ShortRange_Min_Scale: Float;
  var PositioningDistance_ShortRange_Min_Margin: Float;
  var PositioningDistance_ShortRange_Max_Scale: Float;
  var PositioningDistance_ShortRange_Max_Margin: Float;
  var PositioningDistance_LongRange_Min_Scale: Float;
  var PositioningDistance_LongRange_Min_Margin: Float;
  var PositioningDistance_LongRange_Max_Scale: Float;
  var PositioningDistance_LongRange_Max_Margin: Float;
  var PositioningDistance_Approaching_Min_Scale: Float;
  var PositioningDistance_Approaching_Min_Margin: Float;
  var PositioningDistance_Approaching_Max_Scale: Float;
  var PositioningDistance_Approaching_Max_Margin: Float;
  var PositioningProgressSustain_SlopeAtZero: Float;
  var LightEnableDarkThreshold: Float;
  var ShadowFactorMax: Float;
  var LightToggleSpeed: Float;
  var LightMaxPower: Float;
  var NoLightProductionAlertThreshold: Float;
  var LightInfoFormula_LightDotFactor: Float;
  var LightInfoFormula_HeightLightFactor: Float;
  var SystemDisplayDistance: Float;
  var SystemReducedScaleDistance: Float;
  var SystemFarReducedScaleDistance: Float;
  var SystemMaxDepthScaleBias: Float;
  var PlanetPropsMaskRadius: Float;
  var PlanetPropsUnloadDistance: Float;
  var OuterSpaceTemperatureGradientDistance: Float;
  var OuterSpaceTemperature: Float;
  var OuterSpaceStarDistance: Float;
  var OuterSpacePlanetDistance: Float;
  var OuterSpaceIntercomWarningDistance: Float;
  var OuterSpaceTurnBackDistance: Float;
  var OuterSpaceTurnBackDuration: Float;
  var ModelPreviewRotationSpeed: Float;
  var ModelPreviewMinHeight: Float;
  var WarningDefaultDuration: Float;
  var BatteryGaugeColorRefreshSampleRate: Float;
  var BatteryGaugeColorRefreshSampleCount: Float;
  var BatteryGaugeColorRefreshAmount: Float;
  var BatteryGaugeColorMaxChange: Float;
  var DialogSpeed: Float;
  var DialogSkipSpeed: Float;
  var DialogPauseTime: Float;
  var PinnedDeltaTimeDelay: Float;
  var PinnedDeltaTimeDelayCredits: Float;
  var DistantHudHorizonLowAngle: Float;
  var DistantHudHorizonHighAngle: Float;
  var SceneViewerDragRotationSpeed: Float;
  var ItemViewerMaxLength: Float;
  var NumberPushTimeDelay: Float;
  var NumberPushTimeRepeat: Float;
  var NameLength: other;
  var CorpoNameLength: other;
  var PriorityHairs: hl.types.ArrayObj;
  var ChatHudMessageDuration: Float;
  var ChatHudMaxMessages: Int;
  var ChatMaxProximityMessages: Int;
  var ChatMaxCorpoMessages: Int;
  var ChatProximityPersonaDistance: Float;
  var ChatProximityShipDistance: Float;
  var ChatMaxCharacters: Int;
  var ChatCorpoMaxCharacters: Int;
  var ItemGenYaw: Float;
  var ItemGenPitch: Float;
  var GalaxyCameraSmooth: Float;
  var GalaxyTransitionTime: Float;
  var GalaxyMouseWheelSpeedFactor: Float;
  var GalaxyCameraDefaultDistance: Float;
  var GalaxyCameraDragSpeed: Float;
  var GalaxyCameraMoveSpeed: Float;
  var GalaxyCameraMarginBounds: Float;
  var GalaxyConstantScreenSizeFactor: Float;
  var GalaxyGlobalScale: Float;
  var GalaxyStarFarMaxScale: Float;
  var GalaxyStarFarMinScale: Float;
  var GalaxyStarFarMaxScaleZoom: Float;
  var GalaxyStarFarMinScaleZoom: Float;
  var GalaxyCameraMarginZoomMin: Float;
  var GalaxyCameraZoomMax: Float;
  var GalaxyCameraFovMin: Float;
  var GalaxyCameraFovMax: Float;
  var GalaxySectorEllipseWidth: Float;
  var GalaxySectorEllipseHeight: Float;
  var GalaxySectorDistanceFadeBorder: Float;
  var GalaxyCameraZoomMinSystems: Float;
  var GalaxyCameraZoomMaxSystems: Float;
  var GalaxyCameraZoomMaxSystemsName: Float;
  var GalaxyCameraZoomMaxSectorName: Float;
  var GalaxyCameraZoomMaxSegments: Float;
  var GalaxyUnknownSegDarken: Float;
  var GalaxyUnknownSegSize: Float;
  var GalaxyPathFadeMinDist: Float;
  var GalaxyPathFadeMaxDist: Float;
  var GalaxyPathFadeBlendRange: Float;
  var GalaxyPathDotLength: Float;
  var GalaxyCameraZoomMinMaxRatio: Float;
  var GalaxyCameraZoomMinLimit: Float;
  var GalaxyStarLinkInteractScale: Float;
  var GalaxySectorColors: hl.types.ArrayBytes_Int;
  var GalaxySegmentPathColor: Int;
  var GalaxySegmentColor: Int;
  var GalaxyParallaxSpeed: Float;
  var GalaxyParallaxZoomScale_Galaxy: Float;
  var GalaxyParallaxZoomScale_System: Float;
  var GalaxyParallaxZoomScale_Planet: Float;
  var GalaxyParallaxStarsBloomMin: Float;
  var GalaxyParallaxStarsBloomMax: Float;
  var GalaxyParallaxSystemBloom: Float;
  var GalaxyMap_StationHoverScale: Float;
  var GalaxyMap_PlanetHoverScale: Float;
  var GalaxyMap_AsteroidHoverScale: Float;
  var GalaxyMap_StarHoverScale: Float;
  var GalaxyMap_StarHoverMinSize: Int;
  var GalaxyMap_StarHoverMaxSize: Int;
  var GalaxyMap_BodyHudHeightFactor: Float;
  var GalaxyMap_BodyHudMinHeight: Float;
  var GalaxyMap_BodyHudMaxHeight: Float;
  var GalaxyMap_Backgrounds: hl.types.ArrayObj;
  var GalaxySystemScale: Float;
  var GalaxyStarScale: Float;
  var GalaxyPlanetScale: Float;
  var GalaxyAsteroidScale: Float;
  var SolarSystemScaleDistanceToStar: Float;
  var SolarSystemCameraZoomMax: Float;
  var SolarSystemCameraFovMin: Float;
  var SolarSystemCameraFovMax: Float;
  var GalaxyCameraAngle: Float;
  var Station_TextColor: Int;
  var BeaconWheelRadius: Float;
  var GalaxyCameraZoomFactor: Float;
  var PlanetDefaultFaceFactor: Float;
  var PlanetOceanThreshold: Float;
  var PlanetMaxVerticalTilt: Float;
  var PlanetRotationFriction: Float;
  var PlanetSpringForce: Float;
  var Planet_ExplorationPoints_Explored: Int;
  var Asteroid_ExplorationPoints_Explored: Int;
  var Planet_ExplorationPoints_Resource: Int;
  var SystemMinCount: Int;
  var SystemMaxCount: Int;
  var SystemMinDist: Float;
  var SystemsDistanceScale: Float;
  var SystemsMaxZ: Float;
  var StarMinSize: Float;
  var StarMaxSize: Float;
  var SystemSpreadRadiusBegin: Float;
  var GraphML_Scale: Float;
  var SystemAngle: Float;
  var SystemAngleIncr: Float;
  var SystemMinPlanets: Float;
  var SystemMaxPlanets: Float;
  var PlanetMinSunDistance: Float;
  var PlanetMaxSunDistance: Float;
  var PlanetZSpacingCoef: Float;
  var PlanetMinSpacing: Float;
  var PlanetMinSpacing2D: Float;
  var PlanetMaxSpacing: Float;
  var PlanetMinSpacingIncrease: Float;
  var PlanetZRange: Float;
  var StarZOffset: Float;
  var PlanetResGenWreckProba: Float;
  var PlanetResGenWreckCyclePeriodDays: Float;
  var PlanetResGenWreckCycleRemovalFactor: Float;
  var PlanetResGenWreckMinTimeToRemoveDays: Float;
  var PlanetResGenMaxInitialWrecks: Int;
  var MaxWreckPerPlanet: Int;
  var PlanetResGenExplorationProba: Float;
  var PlanetResourcesLines: Int;
  var PlanetMinResources: Float;
  var PlanetMaxResources: Float;
  var PlanetMinPOI: Float;
  var PlanetMaxPOI: Float;
  var POIMinResources: Float;
  var POIMaxResources: Float;
  var PlanetMaxDistinctResources: Float;
  var POIMaxDistinctResources: Float;
  var AsteroidField_ResourcesLines: Int;
  var AsteroidField_MinResources: Float;
  var AsteroidField_MaxResources: Float;
  var AsteroidField_Scale: Float;
  var System_AsteroidField_GenProba: Float;
  var System_AsteroidField_Max: Int;
  var StarDisplayScale: Float;
  var OrbitDistance: Float;
  var OrbitWidth: Float;
  var SystemColliderScreenHeightAmount: Float;
  var StationColliderSize: Float;
  var EmptySystemEntryDist: Float;
  var InWorldDistance: Float;
  var SyncWorldCheckDistance: Float;
  var StartMoney: Float;
  var StartDebt: Int;
  var SoldValueDailyRegen: Int;
  var SoldValueMaxCap: Int;
  var CraftPriceFactor: Float;
  var FTLRefillPrice: Float;
  var StructureRepairPrice: Float;
  var LocatePriceNewResource: Float;
  var LocatePriceNewDeposit: Float;
  var LocatePriceKnownItem: Float;
  var LocatePriceKnownResource: Float;
  var LocatePriceKnownDeposit: Float;
  var LocateAbandonedBasePrice: Float;
  var LocateInstanceBasePrice: Float;
  var LocateInstanceIncrementUse: Float;
  var LocateInstanceIncrementPow: Float;
  var CorpoCreateCost: Int;
  var CorpoRenameCost: Int;
  var CorpoStorageCost: hl.types.ArrayBytes_Float;
  var CorpoStorageCapacity: hl.types.ArrayBytes_Float;
  var CorpoInviteTimeoutHours: Float;
  var CorpoPermitRefundFactor: Float;
  var CorpoPermitUpkeepFactor: Float;
  var CorpoPermitUpkeepPlayerScalePow: Float;
  var CorpoPermitUpkeepPlayerOffset: Float;
  var MaxCorpoUpkeepDaysNeg: Float;
  var CorpoLicenseToReputConvert: Int;
  var AttachedPatchPriceModifier: Float;
  var RecyclingPatchProba: Float;
  var RecyclingPriceFactor: Float;
  var MarketMinPriceFactor: Float;
  var MarketBuyTaxPercent: Float;
  var MarketSellTaxFixed: Float;
  var MarketSellTaxVariable: Float;
  var MarketSellTaxPower: Float;
  var MarkerOrderTimeoutDays: Float;
  var FTOilPerBottle: Float;
  var ContractsDrawnPerLevel: Int;
  var ContractLevelBaseXP: Int;
  var ContractXPPerLevel: Int;
  var ContractXPPer1000G: Int;
  var ContratXPDiminish: Float;
  var ContratXPBonus: Float;
  var ContractXPCompetitiveFactor: Float;
  var MaxNXTStock: Int;
  var NXTGainLevelBase: Int;
  var NXTGainLevelIncrease: Int;
  var RankingMinReput: Int;
  var RankingResultPerPage: Int;
  var DockingShipBaseZ: Float;
  var DockingParkingSpeed: Float;
  var DockingApproachSpeed: Float;
  var DockingSlowdownSpeed: Float;
  var DockingCorridorSpeed: Float;
  var DockingFinalDistance: Float;
  var DockingSlowdownDistance: Float;
  var DockingPadApproachSpeed: Float;
  var DockingPadDownSpeed: Float;
  var DockingPadZPathAnchor: Float;
  var UndockBackwardDistance: Float;
  var UndockBackwardSpeed: Float;
  var UndockRotateDistance: Float;
  var UndockRotateSpeed: Float;
  var UndockFullSpeed: Float;
  var ElevatorMaxSpeed: Float;
  var ElevatorAccelerate: Float;
  var ElevatorDeceleratePower: Float;
  var ElevatorDuration: Float;
  var ElevatorDoorSpeed: Float;
  var PlanetPseudoGravity: Float;
  var PlanetLowGravityAmount: Float;
  var PlanetJetpackPower: Float;
  var PlanetJumpPower: Float;
  var FallingTerminalSpeed: Float;
  var CameraRotationTurn: Float;
  var CameraRotationTilt: Float;
  var CameraRotationLag: Float;
  var CameraRotationMaxTilt: Float;
  var CameraConstrainedTurn: Float;
  var CameraConstrainedTilt: Float;
  var CameraRotationMaxTiltOrbit: Float;
  var CameraRotationMinTilt: Float;
  var CameraAdjustDirectionLag: Float;
  var CameraRecalForwardSpeed: Float;
  var CameraTargetRecalMove: Float;
  var CameraZoomFactor: Float;
  var CameraZoomMin: Float;
  var CameraDefaultZoom: Float;
  var CameraZoomMax: Float;
  var CameraZoomLag: Float;
  var CameraBoostLag: Float;
  var CameraFov: Float;
  var CameraFovAdjustZoom: Float;
  var CameraFovAdjustBoost: Float;
  var CameraNear: Float;
  var CameraFar: Float;
  var CockpitCameraNear: Float;
  var CockpitCameraRotationLag: Float;
  var CockpitCameraMaxTurn: Float;
  var CockpitCameraTilt: other;
  var CockpitCameraDragReleaseLag: Float;
  var CockpitCameraTransitionDuration: Float;
  var CockpitViewToggleThreshold: Float;
  var CameraFrontAngleScale: Float;
  var CameraBackAngleScale: Float;
  var CameraFlyOffsetZ: Float;
  var CameraOrbitRotationY: Float;
  var CameraOrbitTransitionDuration: Float;
  var CameraOrbitZoomTransitionSpeed: Float;
  var CameraOrbitZoomMin: Float;
  var DeathCamRotationSpeed: Float;
  var CameraElasticity: Float;
  var CameraMaxBackwardElasticityOffset: Float;
  var CameraTiltOffsetSpeed: Float;
  var CameraTiltOffsetX: Float;
  var CameraTiltOffsetY: Float;
  var FixedCameraTransitionLag: Float;
  var FixedCameraTransitionLag_Death: Float;
  var MaxHorizonStickiness: Float;
  var MaxPitchForHorizonStickiness: Float;
  var MinPitchForHorizonStickiness: Float;
  var PersonaRunSpeed: Float;
  var PersonaWalkSpeed: Float;
  var PersonaCrouchSpeed: Float;
  var PersonaWalkAnimSpeed: Float;
  var PersonaRunAnimSpeed: Float;
  var PersonaMoveSpeedAdjust: Float;
  var PersonaStopSpeedAdjust: Float;
  var PersonaFallSpeedAdjust: Float;
  var PersonaRotationSpeed: Float;
  var PersonaRotationZSpeed: Float;
  var PersonaZoomSpeed: Float;
  var PersonaTransitionZoomSpeed: Float;
  var PersonaTransitionZoomTarget: Float;
  var PersonadDeadTransitionZoomTarget: Float;
  var PersonaRotationZMin: Float;
  var PersonaRotationZMax: Float;
  var PersonaRotationZLag: Float;
  var PersonaCrouchCamAdjust: Float;
  var PersonaCrouchAttemptCamMagnitude: Float;
  var PersonaInteractDistance: Float;
  var InteractPhysicsRayHitDistanceMargin: Float;
  var PersonaNpcTalkDistance: Float;
  var PersonaConnectorPlacementStartDistance: Float;
  var PersonaShipBoardDistance: Float;
  var PersonaShipBoardDistancePlanet: Float;
  var PersonaResourceCollectDistance: Float;
  var PersonaBaseBuildingInteractDistance: Float;
  var PersonaMaxStepHeight: Float;
  var PersonaMaxFallHeight: Float;
  var PersonaSlopeThreshold: Float;
  var PersonaStairsThreshold: Float;
  var PersonaFallingThreshold: Float;
  var PersonaFallingFromJumpThreshold: Float;
  var PersonaCollisionMinimumDepth: Float;
  var PersonaCollisionMaxSteps: Int;
  var PersonaSkillDefaultInteractDistance: Float;
  var PersonaSkillDismantleInteractDistance: Float;
  var PersonaSkillDroneRouteSetupInteractDistance: Float;
  var LadderClimbSpeed: Float;
  var LadderJumpPower: Float;
  var LadderUpDownMarginAngle: Float;
  var LadderCenterAlignSpeed: Float;
  var LadderYawAlignSpeed: Float;
  var LadderMaxYaw: Float;
  var LadderMaxPitch: Float;
  var LadderEntryMinAngle: Float;
  var PersonaLadderClimbAnimSpeed: Float;
  var PersonaCrouchAttemptTime: Float;
  var PersonaLocomotionWalkingThreshold: Float;
  var PersonaLocomotionMoveSpeedCutoff: Float;
  var ShipControlTargetDeadZone: Float;
  var ShipControlTargetSnapZone: Float;
  var ShipControlTargetSnapAmount: Float;
  var ShipControlTargetHudMaxDist: Float;
  var ShipControlTargetHudLag: Float;
  var ShipControlTargetHudDrag: Float;
  var ShipControlTargetRecalDrag: Float;
  var ShipControlTargetHudSpeed: Float;
  var ShipControlTargetPointFadeSpeed: Float;
  var ShipControlMovementCap: Float;
  var ShipControlTiltAmountX: Float;
  var ShipControlTiltAmountY: Float;
  var ShipControlTiltDelay: Float;
  var CockpitControlTiltAmountX: Float;
  var CockpitControlTiltAmountY: Float;
  var ShipSpaceDustSpeedFadeInStart: Float;
  var ShipSpaceDustSpeedFadeInEnd: Float;
  var ShipSpaceDustSpeedRatio: Float;
  var ShipSpaceDustSpawnDistRatio: Float;
  var ShipSpaceDustEmitRate: hl.types.ArrayBytes_Float;
  var ShipEngineStartThreshold: Float;
  var ShipMaxThrust: other;
  var ShipAddMaxThrustAmount: Float;
  var ShipAutoBoostDelay: Float;
  var ShipAutoMineDelay: Float;
  var ShipOrientTurn: Float;
  var ShipOrientTilt: Float;
  var ShipOrientUpForceSpace: Float;
  var ShipFollowPathMaxRollInDegrees: Float;
  var ShipFollowPathMaxPitchInDegrees: Float;
  var ShipOrientUpForceOrbit: Float;
  var ShipOrientUpSpeed: Float;
  var ShipOrientUpControlThreshold: Float;
  var ShipOrientSlowDownLimit: Float;
  var ShipOrientPitchControlAngle: Float;
  var ShipOrientPitchControlSpeed: Float;
  var ShipDeadZoneStabilizationSpeed: Float;
  var ShipNegativePitchYawControl: Float;
  var ShipManeuvrabilityScale: Float;
  var ShipManeuvrabilityWeightPower: Float;
  var ShipAutoAlignHorizonThreshold: Float;
  var ShipStartSpeed: Float;
  var ShipStopSpeed: Float;
  var ShipAcceleration: Float;
  var ShipBoostAcceleration: Float;
  var ShipAccelCurve: hl.types.ArrayBytes_Float;
  var ShipDecelCurve: hl.types.ArrayBytes_Float;
  var ShipDeceleration: Float;
  var ShipBraking: Float;
  var ShipBoostGaugeAdjust: Float;
  var ShipMaxThrustControlLag: Float;
  var ShipMaxThrustOverweight: Float;
  var ShipMaxThrustLowPower: Float;
  var ShipProgressiveSpeedCoeff: Float;
  var ShipThrustCurve: hl.types.ArrayBytes_Float;
  var ShipThrusterEmissive: hl.types.ArrayBytes_Float;
  var ShipBoostUpCurve: hl.types.ArrayBytes_Float;
  var ShipBoostDownPower: Float;
  var ShipPlanetMassRay: Float;
  var ShipStationMassInnerRay: Float;
  var ShipStationMassRay: Float;
  var ShipStationSpeedLimit: Float;
  var ShipBuildingMassInnerRay: Float;
  var ShipBuildingMassRay: Float;
  var ShipBuildingSpeedLimit: Float;
  var ShipStrafeXSpeed: Float;
  var ShipStrafeZSpeed: Float;
  var ShipStrafeSpaceYaw: Float;
  var ShipStrafeSpaceSpeedMult: Float;
  var ShipStrafeXLiquidSpeed: Float;
  var ShipStrafeZLiquidSpeed: Float;
  var ShipStrafeAccelX: Float;
  var ShipStrafeAccelY: Float;
  var ShipStrafeAccelZ: Float;
  var ShipStrafeLandingAccelZ: Float;
  var ShipStrafeToTiltScale: Float;
  var ShipStrafeUpAlignSpeed: Float;
  var ShipStrafeUpAlignCloseGroundSpeed: Float;
  var ShipStrafeUpAlignGroundDistance: Float;
  var ShipStrafeUpAlignMinGroundDistance: Float;
  var ShipStrafeTargetControlGroundDistance: Float;
  var ShipStrafeMinTargetControl: Float;
  var StrafeBrakingStartingGroundDistance: Float;
  var StrafeBrakingGroundDistancePow: Float;
  var StrafeBrakingGroundDistancePowTakeoff: Float;
  var StrafeMinBraking: Float;
  var GroundDamages: Float;
  var ShipCollisionThreshold: Float;
  var ShipBouncePowerThreshold: Float;
  var ShipBounceThrustRatio: Float;
  var ShipCollisionForceDuration: Float;
  var ShipCollisionAccelerationScale: Float;
  var ShipCollisionRecoveryTime: Float;
  var ShipBounceMinVAngle: Float;
  var ShipBounceMinHAngle: Float;
  var ShipBounceMaxHAngle: Float;
  var ShipLock_Orient_CloseRangeScale: Float;
  var ShipLock_Orient_MediumRangeScale: Float;
  var ShipLock_Range_SpeedScale: Float;
  var ShipLock_EngagedReposition_SpeedScale: Float;
  var ShipLock_AvoidRange: Float;
  var ShipLock_AvoidScale: Float;
  var ShipLock_SteeringSmooth_Scale: Float;
  var ShipLock_SteeringSmooth_Exponent: Float;
  var ShipLock_lockImpulse_SpeedScale: Float;
  var ShipLock_lockImpulse_DecreasePower: Float;
  var NpcDialogCameraOffsetX: Float;
  var NpcDialogCameraOffsetY: Float;
  var NpcDialogCameraOffsetZ: Float;
  var NpcDialogCameraRoll: Float;
  var NpcDialogCameraPitch: Float;
  var NpcDialogCameraYaw: Float;
  var NpcDialogCameraFov: Float;
  var NpcDialogCameraNear: Float;
  var NpcDialogCameraFar: Float;
  var NpcDialogTurnSpeed: Float;
  var NPCDialogTurnMaxAngle: Float;
  var NPCDialogTurnMinAngle: Float;
  var LipSyncThreshold: Float;
  var LookAt_HeadWeight: Float;
  var LookAt_NeckWeight: Float;
  var LookAt_MaxHorizontalAngle: Float;
  var LookAt_MaxVerticalAngle: Float;
  var LookAt_HorizontalSmooth: Float;
  var LookAt_VerticalSmooth: Float;
  var LookAt_DelayBeforeReset: Float;
  var LookAt_ResetFactor: Float;
  var POIRefSize: Float;
  var POIDarkSidePercent: Float;
  var PlanetReferenceSize: Float;
  var PlanetSizeGalaxyMapVariation: Float;
  var PlanetLowGravityScale: Float;
  var PlanetGlobalResourceDensityAmount: Float;
  var PlanetDensityPOIScale: Float;
  var ResGenSlotSize: Float;
  var ResGenSlopeAmount: Float;
  var FlatTerrainResGenSlopeAmount: Float;
  var InstanceLookAroundSize: Float;
  var InstanceFlatRequirements: Float;
  var AsteroidCount: Int;
  var ConnectorMaxRange: Float;
  var ConnectorInteractiveOffsetFromPoint: Float;
  var ConnectorInteractiveLength: Float;
  var ConnectorInteractiveRadius: Float;
  var BuildingPlacementCellsize: Float;
  var ExtractorDeploymentSnappingRadius: Float;
  var DeployBuildingRotateSpeed: Float;
  var CapsuleLifeTime: Float;
  var CapsuleOtherPlayersDistance: Float;
  var ControlBaseOtherPlayersDistance: Float;
  var ControlBaseHudMinDistance: Float;
  var AbandonedBaseRadarDistance: Float;
  var PathwayPointInteractDistanceInSpace: Float;
  var PathwayPointInteractDistanceInOrbit: Float;
  var PathwayDeployDistance: Float;
  var CapsuleDropOffsetDistance: Float;
  var ConnectedBuildingHUDDistance: Float;
  var CapsuleDropOffsetServerDistance: Float;
  var CapsuleReuseRadius: Float;
  var BuildingConstructionOffset: Float;
  var BuildingMinSpaceBetween: Float;
  var FoundationWidth: Float;
  var FoundationHeightSnap: Float;
  var FoundationMargin: Float;
  var FoundationDefaultHeightRatio: Float;
  var FoundationFirstBuildingHeightStepBias: Float;
  var FoundationMaxStairSteps: Int;
  var ConstructionDuration: Float;
  var SolarPanelArmMaxSpeed: Float;
  var SolarPanelBaseMaxSpeed: Float;
  var SolarPanelBaseOffset: Float;
  var SolarPanelArmOffset: Float;
  var SolarPanelMinLightDot: Float;
  var SolarPanelDotPower: Float;
  var SolarPanelOptimalLight: Float;
  var SolarPanelOptimalLightPower: Float;
  var SolarPanelRotationSpeedLag: Float;
  var WorkshopAutoCraftDelay: Float;
  var WorkshopEndCraftDuration: Float;
  var WorkshopEndSmeltDuration: Float;
  var WorkshopDelayUI: Float;
  var WorkshopManualCrafterHeadSpeed: Float;
  var TechXPCoefficient: Float;
  var TechXPExponent: Float;
  var FootprintToTechXP: Float;
  var FarmEnergyScale: Float;
  var FarmLightEnergy: Float;
  var FarmZoneSupplementCount: Int;
  var FarmZoneStorageCapacityPerSupplement: Float;
  var FarmZoneLiquidConsumption: Float;
  var FarmZoneSupplementsConsumption: Float;
  var FarmZoneGrowthUpdateRate: Float;
  var FarmZoneConsumptionUpdateRate: Float;
  var FarmPlantDeathTime: Float;
  var FarmPlantDiscoverEnrichmentTime: Float;
  var FarmPlantInvasiveSpreadEmptyChance: Float;
  var FarmPlantInvasiveSpreadOccupiedChance: Float;
  var FarmBaseLiquidGradient: other;
  var PowerStateOverloaded: Float;
  var PowerStateCritical: Float;
  var PowerRatioToEfficiencyCurve: hl.types.ArrayBytes_Float;
  var RouteTransfertDuration: Float;
  var DistancePerDrone: Float;
  var DroneCarryItemScale: Float;
  var DroneEntryInDistance: Float;
  var DroneEntryOutDistance: Float;
  var DroneMinGroundDistance: Float;
  var DroneMaxGroundDistance: Float;
  var DroneSpawnDelay: Float;
  var DroneBaseSpeed: Float;
  var DroneSlowSpeed: Float;
  var DroneSpeedAdjust: Float;
  var DroneMaxSteerForce: Float;
  var DroneTargetDistanceSq: Float;
  var DroneTargetWeight: Float;
  var DroneAvoidWeight: Float;
  var DroneCollisionAvoidDistance: Float;
  var SteeringDirAdjust: Float;
  var SteeringUpAdjust: Float;
  var SteeringTiltAngleControl: Float;
  var SteeringTiltAdjust: Float;
  var EnemyPatrolSpeed: Float;
  var EnemyPatrolRadius: Float;
  var EnemyPatrolLeaderSpeedMimic: Float;
  var EnemyBaseTopSpeed: Float;
  var EnemyBaseOrientSpeed: Float;
  var EnemyAggroRange: Float;
  var EnemyAggroRange_Region: Float;
  var EnemyBaseAttackRange: Float;
  var EnemyTargetOrbitRatio: Float;
  var StarNearFlareDist: Float;
  var StarMidFlareDist: Float;
  var StarNearFlareFadeSpeed: Float;
  var TexturesMipbiasBuildings: Float;
  var TexturesMipbiasEnviro: Float;
  var TexturesMipbiasVehicule: Float;
  var TexturesMipbiasTrimSheets: Float;
  var AtmosphereEntryLow: Float;
  var AtmosphereEntryHigh: Float;
  var AtmosphereExitLow: Float;
  var AtmosphereExitHigh: Float;
  var AtmosphereSmooth: Float;
  var AtmosphereMinAngle: Float;
  var AtmosphereOverSpeedMin: Float;
  var AtmosphereOverSpeedMax: Float;
  var AtmosphereOverSpeedMinAlt: Float;
  var AtmosphereOverSpeedMaxAlt: Float;
  var MinAtmosphereBurnSpeed: Float;
  var AtmosphereHeatAdjust: Float;
  var FxBaseDisplayDist: Float;
  var ShipMinHeightDustFX: Float;
  var ShipMaxHeightDustFX: Float;
  var ShipDustFXGroundOffset: Float;
  var ShipBoostFxTransitionMultiplier: Float;
  var ResourceMaxScaleDiminution: Float;
  var DecalDepthBias: Float;
  var FarCloudsDepthBias: Float;
  var ShipFxSize: Float;
  var ShipShieldMargin: Float;
  var ShipShieldEllipsoidFactor: Float;
  var BaseWireGravity: Float;
  var BaseWireWind: Float;
  var SMCascadeCount: hl.types.ArrayBytes_Int;
  var SMFirstCascade: hl.types.ArrayBytes_Float;
  var SMMaxDist: hl.types.ArrayBytes_Float;
  var PlanetFXTop: Float;
  var PlanetFXBottom: Float;
  var AsteroidFXFar: Float;
  var CameraSpeed: Float;
  var EditorMinZoom: Float;
  var EditorMaxZoom: Int;
  var EditorMaxZoomLimit: Int;
  var ConnectorsDistance: Float;
  var SnapDistance: Float;
  var OutlineScale: Float;
  var EditorSmoothMotionFactor: Float;
  var ScaleLinearMin: Float;
  var ScaleLinearMax: Float;
  var ScaleRatioMax: Float;
  var ScaleThicknessMin: Float;
  var ScaleThicknessMax: Float;
  var OutlinePieceOver: Int;
  var OutlinePieceOver_Invalid: Int;
  var OutlinePieceSelected: Int;
  var OutlinePieceSelected_Invalid: Int;
  var UnlinkedPiece: Int;
  var DragPieceColor: Int;
  var DragPieceCollide: Int;
  var ModuleEquipable: Int;
  var ShipDecalPbrTexture: <none>;
  var ShipMaterialsPrefab: <none>;
  var StateBuilding_Disconnected: Int;
  var StateBuilding_Idle: Int;
  var StateBuilding_Working: Int;
  var StateBuilding_Warning: Int;
  var ShipStatSysSupportNormalization: Float;
  var ShipStatSysSupportScale: Float;
  var ShipStatIntegrityFactor: Float;
  var ShipStatMinIntegrity: Float;
  var ShipStatMinHullRequirement: Float;
  var ShipStatMultiThrustScale: Float;
  var ShipStatMultiBoostThrustScale: Float;
  var ShipStatHeatInterfaceScale: Float;
  var ShipStatHeatInterfacePower: Float;
  var ShipPointsCoeff: Float;
  var ShipDecoSupportCoeff: Float;
  var ShipPointsHullCoeff: Float;
  var ShipPointsSupportCoeff: Float;
  var ItemDurabilityWarningThreshold: Float;
  var ItemDurabilityCriticalThreshold: Float;
  var ShipStatAccelFactorPower: Float;
  var ShipStatAccelFactorMult: Float;
  var ShipStatSpeedFactorScale: Float;
  var ShipStatBoostSpeedFactorScale: Float;
  var ShipStatSpeedFactorThrustScale: Float;
  var ShipStatBoostSpeedFactorThrustScale: Float;
  var ShipStatSpeedFactorForceScale: Float;
  var ShipStatDefaultSpaceSpeed: Float;
  var ShipStatSpaceSpeedFactor: Float;
  var ShipStatSpaceSpeedPower: Float;
  var ShipStatDefaultSpaceBoostSpeed: Float;
  var ShipStatSpaceBoostSpeedPower: Float;
  var ShipStatDefaultOrbitSpeed: Float;
  var ShipStatOrbitSpeedFactor: Float;
  var ShipStatOrbitSpeedPower: Float;
  var ShipStatDefaultOrbitBoostSpeed: Float;
  var ShipStatOrbitBoostSpeedPower: Float;
  var ShipStatDefaultLiquidSpeed: Float;
  var ShipStatLiquidSpeedFactor: Float;
  var ShipStatLiquidSpeedPower: Float;
  var ShipStatDefaultLiquidBoostSpeed: Float;
  var ShipStatLiquidBoostSpeedPower: Float;
  var ShipStatDefaultCombatSpeed: Float;
  var ShipStatCombatSpeedFactor: Float;
  var ShipStatCombatSpeedPower: Float;
  var ShipStatDefaultCombatBoostSpeed: Float;
  var ShipStatCombatBoostSpeedPower: Float;
  var DefaultBlendDuration: Float;
  var Jump_BlendDuration: Float;
  var JumpEnd_BlendDuration: Float;
  var Punch_BlendDuration: Float;
  var Locomotion_FromCrouchWalk_BlendDuration: Float;
  var Locomotion_FromJumpEnd_BlendDuration: Float;
  var FallLoop_FromLocomotion_BlendDuration: Float;
  var FallLoop_FromJump_BlendDuration: Float;
  var MaxAudioVolume: Float;
  var AudioCameraDistanceRatio: Float;
  var FmodMaxChannels: Int;
  var MinRoamingCountForDangerMaxMood: Float;
  var FallingSoundParamRatio: Float;
  var MaxDistanceShipSfx: Float;
  var AsteroidDotMinDurationBetweenHits: Float;
  var AsteroidDotAverageTimeBetweenHits: Float;
  var AsteroidHitChance: Float;
  var AsteroidAverageDot: Float;
  var AsteroidDotMaxMultiplicator: Float;
  var SystemDebrisDensity: Float;
  var AsteroidResSizeScale: Float;
  var AsteroidResDensityScale: Float;
  var AsteroidHitPrefab: <none>;
  var AsteroidFogDisplayDist: other;
  var Loot_Secondary_Overflow: Float;
  var Loot_Secondary_SmallestStack: Float;
  var Loot_Primary_ItemTypeLevel_ToolModule: Float;
  var Loot_Primary_ItemTypeLevel_Patch: Float;
  var Loot_Primary_ItemTypeLevel_Blueprint: Float;
  var Loot_Primary_ItemTypeLevel_ShipDecorative: Float;
  var Loot_MinDurabilityNorm: Float;
  var Loot_RefPrice: hl.types.ArrayBytes_Float;
  var InterplanetaryLogistics_RouteDuration_C1: Float;
  var InterplanetaryLogistics_RouteDuration_C2: Float;
  var InterplanetaryLogistics_RouteDuration_C3: Float;
  var InterplanetaryLogistics_RouteDuration_Min: Float;
  var ShopTopIllustration: <none>;
  var EmoteCameraRadius: Float;
  var EmoteCameraHeight: Float;
  var EmoteCameraTargetHeight: Float;
  var EmoteCameraTransitionSpeed: Float;
  var EmoteStartDelay: Float;
  var EmoteEndDelay: Float;

  dynamic function getHours(): Int {
    return seconds / 3600 % 24;
  }

  dynamic function toHours(): Int {
    return seconds / 3600;
  }

  dynamic function formatNumberString(): <none> {
    // fromCharCode@15
    var separator = fromCharCode(160);
    // closure : <none>@617
    // map@615
    return new EReg@256("[0-9]+\.?[0-9]*", "g").map(str, separator.<none>);
  }

  dynamic function roundFloat(maxDigits: Int): Float {
    var neg = -1;
    v = -v;
    neg = 1;
    // math_isnan@622
    if (!math_isnan(v)) {
      // math_isfinite@623
    }
    if (!math_isfinite(v)) {
      return v;
    }
    // math_log@624
    // math_log@624
    var digits = maxDigits - math_log(v) / math_log(10);
    if (1 > digits) {
      digits = 2;
    } else {
      if (maxDigits <= digits) {
        digits = maxDigits - 1;
      }
    }
    // math_pow@620
    var exp = math_pow(10, digits);
    // math_ffloor@625
    var rounded = math_ffloor(v * exp + 0.49999) * neg / exp;
    rounded = 0;
    return rounded;
  }

  dynamic function toMinutes(): Int {
    return seconds / 60;
  }

  dynamic function resolveValue(): other {
    // get@532
    // get_val@531
    var c = get_val($Data.constant.byId.get(i));
    if (c == null) {
      if (i == null) {
      }
      // __add__@21
      // __add__@21
      // thrown@23
      throw thrown("Missing constant " + i + " (recompile)")
    }
    return c;
  }

  dynamic function getSpeedFactor(power: Float): Float {
    var k = speed * power * 0.1;
    if (k == 0) {
      return 0;
    }
    var attFactor = $Const.SpeedAttenuationFactor;
    var factor = 1 + k * attFactor / 1 + attFactor;
    return factor;
  }

  dynamic function fmtDistance(): <none> {
    // math_ffloor@625
    var vint = math_ffloor(v);
    // itos@24
    // __alloc__@16
    // __add__@21
    return vint / 1000 + "K";
    // ftos@618
    // __alloc__@16
    // __add__@21
    return "" + __alloc__(ftos(vint, 100), 100);
    // ftos@618
    // __alloc__@16
    // __add__@21
    // math_ffloor@625
    // ftos@618
    // __alloc__@16
    // __add__@21
    return __alloc__(ftos(vint, 10), 10) + "." + __alloc__(ftos(math_ffloor(v % 1 * 10), 10), 10);
    v = 0;
    // fmt@504
    return fmt(v, 2, null, null, null);
  }

  dynamic function getVersionText(): <none> {
    // __add__@21
    if ($Const.VERSION_SUFFIX != null) {
      // string@388
      // __add__@21
    }
    // __add__@21
    return "v" + $Const.VERSION + "";
  }

  dynamic function ceilPrice(): Float {
    // math_ceil@621
    return math_ceil(v * 10) / 10;
    // math_ceil@621
    return math_ceil(v);
  }

  dynamic function reload() {
    // get@532
    var __o = $Data.constant.byId.get("SpeedAttenuationFactor");
    var SpeedAttenuationFactor_val = __o["val"];
    $Const.SpeedAttenuationFactor = SpeedAttenuationFactor_val["float"];
    // get@532
    __o = $Data.constant.byId.get("MinModuleConsumptionDuration");
    var MinModuleConsumptionDuration_val = __o["val"];
    $Const.MinModuleConsumptionDuration = MinModuleConsumptionDuration_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ThrustPower");
    var ThrustPower_val = __o["val"];
    $Const.ThrustPower = ThrustPower_val["float"];
    // get@532
    __o = $Data.constant.byId.get("LowEnergyPowerThreshold");
    var LowEnergyPowerThreshold_val = __o["val"];
    $Const.LowEnergyPowerThreshold = LowEnergyPowerThreshold_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ResourceScanningTimeBase");
    var ResourceScanningTimeBase_val = __o["val"];
    $Const.ResourceScanningTimeBase = ResourceScanningTimeBase_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ResourceScanningTimePerTier");
    var ResourceScanningTimePerTier_val = __o["val"];
    $Const.ResourceScanningTimePerTier = ResourceScanningTimePerTier_val["float"];
    // get@532
    __o = $Data.constant.byId.get("LowEnergyBoostAlert");
    var LowEnergyBoostAlert_val = __o["val"];
    $Const.LowEnergyBoostAlert = LowEnergyBoostAlert_val["float"];
    // get@532
    __o = $Data.constant.byId.get("MinThrustTrail");
    var MinThrustTrail_val = __o["val"];
    $Const.MinThrustTrail = MinThrustTrail_val["float"];
    // get@532
    __o = $Data.constant.byId.get("MaxThrustTrail");
    var MaxThrustTrail_val = __o["val"];
    $Const.MaxThrustTrail = MaxThrustTrail_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ThrustTrail_CombatScale");
    var ThrustTrail_CombatScale_val = __o["val"];
    $Const.ThrustTrail_CombatScale = ThrustTrail_CombatScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaDeployMaxDistance");
    var PersonaDeployMaxDistance_val = __o["val"];
    $Const.PersonaDeployMaxDistance = PersonaDeployMaxDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaDismantleMaxDistance");
    var PersonaDismantleMaxDistance_val = __o["val"];
    $Const.PersonaDismantleMaxDistance = PersonaDismantleMaxDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipInteractDistance");
    var ShipInteractDistance_val = __o["val"];
    $Const.ShipInteractDistance = ShipInteractDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("MaxStorageInteractionDistance");
    var MaxStorageInteractionDistance_val = __o["val"];
    $Const.MaxStorageInteractionDistance = MaxStorageInteractionDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("MaxCapsuleInteractionDistance");
    var MaxCapsuleInteractionDistance_val = __o["val"];
    $Const.MaxCapsuleInteractionDistance = MaxCapsuleInteractionDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PopupTime");
    var PopupTime_val = __o["val"];
    $Const.PopupTime = PopupTime_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CombatPopupTime");
    var CombatPopupTime_val = __o["val"];
    $Const.CombatPopupTime = CombatPopupTime_val["float"];
    // get@532
    __o = $Data.constant.byId.get("EntitySyncInterpolatePosSpeed");
    var EntitySyncInterpolatePosSpeed_val = __o["val"];
    $Const.EntitySyncInterpolatePosSpeed = EntitySyncInterpolatePosSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("EntitySyncInterpolatePosDist");
    var EntitySyncInterpolatePosDist_val = __o["val"];
    $Const.EntitySyncInterpolatePosDist = EntitySyncInterpolatePosDist_val["float"];
    // get@532
    __o = $Data.constant.byId.get("EntitySyncInterpolateTurnSpeed");
    var EntitySyncInterpolateTurnSpeed_val = __o["val"];
    $Const.EntitySyncInterpolateTurnSpeed = EntitySyncInterpolateTurnSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("EntityDynamicSyncDuration");
    var EntityDynamicSyncDuration_val = __o["val"];
    $Const.EntityDynamicSyncDuration = EntityDynamicSyncDuration_val["float"];
    // get@532
    __o = $Data.constant.byId.get("LiquidTransitionSpeed");
    var LiquidTransitionSpeed_val = __o["val"];
    $Const.LiquidTransitionSpeed = LiquidTransitionSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("InstanceDiscoverRange");
    var InstanceDiscoverRange_val = __o["val"];
    $Const.InstanceDiscoverRange = InstanceDiscoverRange_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PlayerAttributeBaseXP");
    var PlayerAttributeBaseXP_val = __o["val"];
    $Const.PlayerAttributeBaseXP = PlayerAttributeBaseXP_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PlayerAttributeMultiplierXP");
    var PlayerAttributeMultiplierXP_val = __o["val"];
    $Const.PlayerAttributeMultiplierXP = PlayerAttributeMultiplierXP_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PlayerAttributeMultiplierXP_2");
    var PlayerAttributeMultiplierXP_2_val = __o["val"];
    $Const.PlayerAttributeMultiplierXP_2 = PlayerAttributeMultiplierXP_2_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PlayerAttributeMaxLevel");
    var PlayerAttributeMaxLevel_val = __o["val"];
    $Const.PlayerAttributeMaxLevel = PlayerAttributeMaxLevel_val["int"];
    // get@532
    __o = $Data.constant.byId.get("RadioactivityAttenuation");
    var RadioactivityAttenuation_val = __o["val"];
    $Const.RadioactivityAttenuation = RadioactivityAttenuation_val["float"];
    // get@532
    __o = $Data.constant.byId.get("RadioactivityToHealth");
    var RadioactivityToHealth_val = __o["val"];
    $Const.RadioactivityToHealth = RadioactivityToHealth_val["float"];
    // get@532
    __o = $Data.constant.byId.get("RadioactivityToDurability");
    var RadioactivityToDurability_val = __o["val"];
    $Const.RadioactivityToDurability = RadioactivityToDurability_val["float"];
    // get@532
    __o = $Data.constant.byId.get("RadioactivityDamageLimit");
    var RadioactivityDamageLimit_val = __o["val"];
    $Const.RadioactivityDamageLimit = RadioactivityDamageLimit_val["float"];
    // get@532
    __o = $Data.constant.byId.get("HeatToDurability");
    var HeatToDurability_val = __o["val"];
    $Const.HeatToDurability = HeatToDurability_val["float"];
    // get@532
    __o = $Data.constant.byId.get("InstanceDeathRespawnHealthPercent");
    var InstanceDeathRespawnHealthPercent_val = __o["val"];
    $Const.InstanceDeathRespawnHealthPercent = InstanceDeathRespawnHealthPercent_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaDeathRespawnHealthPercent");
    var PersonaDeathRespawnHealthPercent_val = __o["val"];
    $Const.PersonaDeathRespawnHealthPercent = PersonaDeathRespawnHealthPercent_val["float"];
    // get@532
    __o = $Data.constant.byId.get("DeathTowingCargoLossProbability");
    var DeathTowingCargoLossProbability_val = __o["val"];
    $Const.DeathTowingCargoLossProbability = DeathTowingCargoLossProbability_val["float"];
    // get@532
    __o = $Data.constant.byId.get("RespawnTowingDelay");
    var RespawnTowingDelay_val = __o["val"];
    $Const.RespawnTowingDelay = RespawnTowingDelay_val["float"];
    // get@532
    __o = $Data.constant.byId.get("TorchlightBatteryDrainSpeed");
    var TorchlightBatteryDrainSpeed_val = __o["val"];
    $Const.TorchlightBatteryDrainSpeed = TorchlightBatteryDrainSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipOnBoardSmelterTimeFactor");
    var ShipOnBoardSmelterTimeFactor_val = __o["val"];
    $Const.ShipOnBoardSmelterTimeFactor = ShipOnBoardSmelterTimeFactor_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaDefaultEquipPoints");
    var PersonaDefaultEquipPoints_val = __o["val"];
    $Const.PersonaDefaultEquipPoints = PersonaDefaultEquipPoints_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaMaxDamages");
    var PersonaMaxDamages_val = __o["val"];
    $Const.PersonaMaxDamages = PersonaMaxDamages_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaHealStartDelay");
    var PersonaHealStartDelay_val = __o["val"];
    $Const.PersonaHealStartDelay = PersonaHealStartDelay_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaHealTickDelay");
    var PersonaHealTickDelay_val = __o["val"];
    $Const.PersonaHealTickDelay = PersonaHealTickDelay_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaHealAmount");
    var PersonaHealAmount_val = __o["val"];
    $Const.PersonaHealAmount = PersonaHealAmount_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaHandsDamage");
    var PersonaHandsDamage_val = __o["val"];
    $Const.PersonaHandsDamage = PersonaHandsDamage_val["float"];
    // get@532
    __o = $Data.constant.byId.get("Persona_RoamingHandlingDistance");
    var Persona_RoamingHandlingDistance_val = __o["val"];
    $Const.Persona_RoamingHandlingDistance = Persona_RoamingHandlingDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaTemperatureDisplayLag");
    var PersonaTemperatureDisplayLag_val = __o["val"];
    $Const.PersonaTemperatureDisplayLag = PersonaTemperatureDisplayLag_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaBaseColdProtection");
    var PersonaBaseColdProtection_val = __o["val"];
    $Const.PersonaBaseColdProtection = PersonaBaseColdProtection_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaBaseHeatProtection");
    var PersonaBaseHeatProtection_val = __o["val"];
    $Const.PersonaBaseHeatProtection = PersonaBaseHeatProtection_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaTemperatureToDamage");
    var PersonaTemperatureToDamage_val = __o["val"];
    $Const.PersonaTemperatureToDamage = PersonaTemperatureToDamage_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaUnderwaterDamage");
    var PersonaUnderwaterDamage_val = __o["val"];
    $Const.PersonaUnderwaterDamage = PersonaUnderwaterDamage_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaUnderwaterDamageCooldown");
    var PersonaUnderwaterDamageCooldown_val = __o["val"];
    $Const.PersonaUnderwaterDamageCooldown = PersonaUnderwaterDamageCooldown_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaFreezeCamDistance");
    var PersonaFreezeCamDistance_val = __o["val"];
    $Const.PersonaFreezeCamDistance = PersonaFreezeCamDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaFPS_PitchOffset");
    var PersonaFPS_PitchOffset_val = __o["val"];
    $Const.PersonaFPS_PitchOffset = PersonaFPS_PitchOffset_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaFPS_BobHorizontalAmount");
    var PersonaFPS_BobHorizontalAmount_val = __o["val"];
    $Const.PersonaFPS_BobHorizontalAmount = PersonaFPS_BobHorizontalAmount_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaFPS_BobVerticalAmount");
    var PersonaFPS_BobVerticalAmount_val = __o["val"];
    $Const.PersonaFPS_BobVerticalAmount = PersonaFPS_BobVerticalAmount_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaFPS_BobRollAmount");
    var PersonaFPS_BobRollAmount_val = __o["val"];
    $Const.PersonaFPS_BobRollAmount = PersonaFPS_BobRollAmount_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaFPS_BobFrequency");
    var PersonaFPS_BobFrequency_val = __o["val"];
    $Const.PersonaFPS_BobFrequency = PersonaFPS_BobFrequency_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaFPS_BobLag");
    var PersonaFPS_BobLag_val = __o["val"];
    $Const.PersonaFPS_BobLag = PersonaFPS_BobLag_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaFPS_BobFactorInBuilding");
    var PersonaFPS_BobFactorInBuilding_val = __o["val"];
    $Const.PersonaFPS_BobFactorInBuilding = PersonaFPS_BobFactorInBuilding_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaResourceCollectTime");
    var PersonaResourceCollectTime_val = __o["val"];
    $Const.PersonaResourceCollectTime = PersonaResourceCollectTime_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaResourceUnrootTime");
    var PersonaResourceUnrootTime_val = __o["val"];
    $Const.PersonaResourceUnrootTime = PersonaResourceUnrootTime_val["float"];
    // get@532
    __o = $Data.constant.byId.get("Roaming_MeleeMinDist");
    var Roaming_MeleeMinDist_val = __o["val"];
    $Const.Roaming_MeleeMinDist = Roaming_MeleeMinDist_val["float"];
    // get@532
    __o = $Data.constant.byId.get("Roaming_AggroMinDist");
    var Roaming_AggroMinDist_val = __o["val"];
    $Const.Roaming_AggroMinDist = Roaming_AggroMinDist_val["float"];
    // get@532
    __o = $Data.constant.byId.get("Roaming_RepelRange");
    var Roaming_RepelRange_val = __o["val"];
    $Const.Roaming_RepelRange = Roaming_RepelRange_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaBusBaseCost");
    var PersonaBusBaseCost_val = __o["val"];
    $Const.PersonaBusBaseCost = PersonaBusBaseCost_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaBusPerDistanceCost");
    var PersonaBusPerDistanceCost_val = __o["val"];
    $Const.PersonaBusPerDistanceCost = PersonaBusPerDistanceCost_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaBusPerJumpCost");
    var PersonaBusPerJumpCost_val = __o["val"];
    $Const.PersonaBusPerJumpCost = PersonaBusPerJumpCost_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaBusInventoryCost");
    var PersonaBusInventoryCost_val = __o["val"];
    $Const.PersonaBusInventoryCost = PersonaBusInventoryCost_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaBusInventoryFranchise");
    var PersonaBusInventoryFranchise_val = __o["val"];
    $Const.PersonaBusInventoryFranchise = PersonaBusInventoryFranchise_val["float"];
    // get@532
    __o = $Data.constant.byId.get("LandingZCalculationStepSize");
    var LandingZCalculationStepSize_val = __o["val"];
    $Const.LandingZCalculationStepSize = LandingZCalculationStepSize_val["float"];
    // get@532
    __o = $Data.constant.byId.get("LandingZAreaRatioThreshold");
    var LandingZAreaRatioThreshold_val = __o["val"];
    $Const.LandingZAreaRatioThreshold = LandingZAreaRatioThreshold_val["float"];
    // get@532
    __o = $Data.constant.byId.get("LandingPointsRemovePercent");
    var LandingPointsRemovePercent_val = __o["val"];
    $Const.LandingPointsRemovePercent = LandingPointsRemovePercent_val["float"];
    // get@532
    __o = $Data.constant.byId.get("LandingPointsStepSizeX");
    var LandingPointsStepSizeX_val = __o["val"];
    $Const.LandingPointsStepSizeX = LandingPointsStepSizeX_val["float"];
    // get@532
    __o = $Data.constant.byId.get("LandingPointsStepSizeY");
    var LandingPointsStepSizeY_val = __o["val"];
    $Const.LandingPointsStepSizeY = LandingPointsStepSizeY_val["float"];
    // get@532
    __o = $Data.constant.byId.get("LandingGroundDistanceCheck");
    var LandingGroundDistanceCheck_val = __o["val"];
    $Const.LandingGroundDistanceCheck = LandingGroundDistanceCheck_val["float"];
    // get@532
    __o = $Data.constant.byId.get("LandingGroundDistanceCheckDiscard");
    var LandingGroundDistanceCheckDiscard_val = __o["val"];
    $Const.LandingGroundDistanceCheckDiscard = LandingGroundDistanceCheckDiscard_val["float"];
    // get@532
    __o = $Data.constant.byId.get("LandingGroundVariationThreshold");
    var LandingGroundVariationThreshold_val = __o["val"];
    $Const.LandingGroundVariationThreshold = LandingGroundVariationThreshold_val["float"];
    // get@532
    __o = $Data.constant.byId.get("LandingPitchThreshold");
    var LandingPitchThreshold_val = __o["val"];
    $Const.LandingPitchThreshold = LandingPitchThreshold_val["float"];
    // get@532
    __o = $Data.constant.byId.get("LandingPersonaGroundDistanceCheck");
    var LandingPersonaGroundDistanceCheck_val = __o["val"];
    $Const.LandingPersonaGroundDistanceCheck = LandingPersonaGroundDistanceCheck_val["float"];
    // get@532
    __o = $Data.constant.byId.get("Landing_LevitateFrequency");
    var Landing_LevitateFrequency_val = __o["val"];
    $Const.Landing_LevitateFrequency = Landing_LevitateFrequency_val["float"];
    // get@532
    __o = $Data.constant.byId.get("Landing_LevitateAxisAmplitude");
    var Landing_LevitateAxisAmplitude_val = __o["val"];
    // alloc_array@333
    // <none>@334
    // alloc@626
    while (Landing_LevitateAxisAmplitude_val["floats"].get_length() > 0) {
      // get_length@552
      var l = Landing_LevitateAxisAmplitude_val["floats"].array(0);
      0++;
      // push@559
    }
    $Const.Landing_LevitateAxisAmplitude = alloc(<none>(alloc_array([missing expr], 0)), true);
    // get@532
    __o = $Data.constant.byId.get("TakeOffAboveDistance");
    var TakeOffAboveDistance_val = __o["val"];
    $Const.TakeOffAboveDistance = TakeOffAboveDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("TakeOffPower");
    var TakeOffPower_val = __o["val"];
    $Const.TakeOffPower = TakeOffPower_val["float"];
    // get@532
    __o = $Data.constant.byId.get("TakeOffPowerPad");
    var TakeOffPowerPad_val = __o["val"];
    $Const.TakeOffPowerPad = TakeOffPowerPad_val["float"];
    // get@532
    __o = $Data.constant.byId.get("TakeOffDelay");
    var TakeOffDelay_val = __o["val"];
    $Const.TakeOffDelay = TakeOffDelay_val["float"];
    // get@532
    __o = $Data.constant.byId.get("TakeOffDuration");
    var TakeOffDuration_val = __o["val"];
    $Const.TakeOffDuration = TakeOffDuration_val["float"];
    // get@532
    __o = $Data.constant.byId.get("HeatToTemperatureRatio");
    var HeatToTemperatureRatio_val = __o["val"];
    $Const.HeatToTemperatureRatio = HeatToTemperatureRatio_val["float"];
    // get@532
    __o = $Data.constant.byId.get("NaturalHeatPlanetAdjustScale");
    var NaturalHeatPlanetAdjustScale_val = __o["val"];
    $Const.NaturalHeatPlanetAdjustScale = NaturalHeatPlanetAdjustScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("NaturalHeatSpaceAdjustScale");
    var NaturalHeatSpaceAdjustScale_val = __o["val"];
    $Const.NaturalHeatSpaceAdjustScale = NaturalHeatSpaceAdjustScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ByproductHeatProdColdPlanetScale");
    var ByproductHeatProdColdPlanetScale_val = __o["val"];
    $Const.ByproductHeatProdColdPlanetScale = ByproductHeatProdColdPlanetScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ByproductHeatDiffHotPlanetScale");
    var ByproductHeatDiffHotPlanetScale_val = __o["val"];
    $Const.ByproductHeatDiffHotPlanetScale = ByproductHeatDiffHotPlanetScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PlanetExternalTemperatureThreshold");
    var PlanetExternalTemperatureThreshold_val = __o["val"];
    $Const.PlanetExternalTemperatureThreshold = PlanetExternalTemperatureThreshold_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PlanetExternalTemperatureAltitudeOffset");
    var PlanetExternalTemperatureAltitudeOffset_val = __o["val"];
    $Const.PlanetExternalTemperatureAltitudeOffset = PlanetExternalTemperatureAltitudeOffset_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PlanetExternalTemperatureDarknessPower");
    var PlanetExternalTemperatureDarknessPower_val = __o["val"];
    $Const.PlanetExternalTemperatureDarknessPower = PlanetExternalTemperatureDarknessPower_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PlanetExternalTemperatureDarknessOffset");
    var PlanetExternalTemperatureDarknessOffset_val = __o["val"];
    $Const.PlanetExternalTemperatureDarknessOffset = PlanetExternalTemperatureDarknessOffset_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PlanetExternalTemperatureDarknessLight");
    var PlanetExternalTemperatureDarknessLight_val = __o["val"];
    $Const.PlanetExternalTemperatureDarknessLight = PlanetExternalTemperatureDarknessLight_val["range"];
    // get@532
    __o = $Data.constant.byId.get("SystemHotTemperature");
    var SystemHotTemperature_val = __o["val"];
    $Const.SystemHotTemperature = SystemHotTemperature_val["range"];
    // get@532
    __o = $Data.constant.byId.get("StarHeatMinDistance");
    var StarHeatMinDistance_val = __o["val"];
    $Const.StarHeatMinDistance = StarHeatMinDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("StarHeatMaxDistance");
    var StarHeatMaxDistance_val = __o["val"];
    $Const.StarHeatMaxDistance = StarHeatMaxDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("StarTemperature");
    var StarTemperature_val = __o["val"];
    $Const.StarTemperature = StarTemperature_val["float"];
    // get@532
    __o = $Data.constant.byId.get("DeathByStarDistance");
    var DeathByStarDistance_val = __o["val"];
    $Const.DeathByStarDistance = DeathByStarDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("VisibleTempAtTrueTemp0");
    var VisibleTempAtTrueTemp0_val = __o["val"];
    $Const.VisibleTempAtTrueTemp0 = VisibleTempAtTrueTemp0_val["float"];
    // get@532
    __o = $Data.constant.byId.get("VisibleTempAtTrueTempNeg100");
    var VisibleTempAtTrueTempNeg100_val = __o["val"];
    $Const.VisibleTempAtTrueTempNeg100 = VisibleTempAtTrueTempNeg100_val["float"];
    // get@532
    __o = $Data.constant.byId.get("VisibleTempAtTrueTempPos100");
    var VisibleTempAtTrueTempPos100_val = __o["val"];
    $Const.VisibleTempAtTrueTempPos100 = VisibleTempAtTrueTempPos100_val["float"];
    // get@532
    __o = $Data.constant.byId.get("VisibleTempSlopeAt0");
    var VisibleTempSlopeAt0_val = __o["val"];
    $Const.VisibleTempSlopeAt0 = VisibleTempSlopeAt0_val["float"];
    // get@532
    __o = $Data.constant.byId.get("OverheatTemperature");
    var OverheatTemperature_val = __o["val"];
    $Const.OverheatTemperature = OverheatTemperature_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CriticalHeatTemperature");
    var CriticalHeatTemperature_val = __o["val"];
    $Const.CriticalHeatTemperature = CriticalHeatTemperature_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ColdTemperature");
    var ColdTemperature_val = __o["val"];
    $Const.ColdTemperature = ColdTemperature_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FreezeTemperature");
    var FreezeTemperature_val = __o["val"];
    $Const.FreezeTemperature = FreezeTemperature_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CriticalColdTemperature");
    var CriticalColdTemperature_val = __o["val"];
    $Const.CriticalColdTemperature = CriticalColdTemperature_val["float"];
    // get@532
    __o = $Data.constant.byId.get("OverheatSkillAccidentalityScale");
    var OverheatSkillAccidentalityScale_val = __o["val"];
    $Const.OverheatSkillAccidentalityScale = OverheatSkillAccidentalityScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("OverheatSkillAccidentalityHullDamageMin");
    var OverheatSkillAccidentalityHullDamageMin_val = __o["val"];
    $Const.OverheatSkillAccidentalityHullDamageMin = OverheatSkillAccidentalityHullDamageMin_val["float"];
    // get@532
    __o = $Data.constant.byId.get("OverheatSkillAccidentalityHullDamageMax");
    var OverheatSkillAccidentalityHullDamageMax_val = __o["val"];
    $Const.OverheatSkillAccidentalityHullDamageMax = OverheatSkillAccidentalityHullDamageMax_val["float"];
    // get@532
    __o = $Data.constant.byId.get("OverheatCooldown");
    var OverheatCooldown_val = __o["val"];
    $Const.OverheatCooldown = OverheatCooldown_val["float"];
    // get@532
    __o = $Data.constant.byId.get("HullHeatDamageScale");
    var HullHeatDamageScale_val = __o["val"];
    $Const.HullHeatDamageScale = HullHeatDamageScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("HullHeatDamagePower");
    var HullHeatDamagePower_val = __o["val"];
    $Const.HullHeatDamagePower = HullHeatDamagePower_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ToolColdFactorScale");
    var ToolColdFactorScale_val = __o["val"];
    $Const.ToolColdFactorScale = ToolColdFactorScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("HeatFxTrigger");
    var HeatFxTrigger_val = __o["val"];
    $Const.HeatFxTrigger = HeatFxTrigger_val["float"];
    // get@532
    __o = $Data.constant.byId.get("HeatFxMultiplier");
    var HeatFxMultiplier_val = __o["val"];
    $Const.HeatFxMultiplier = HeatFxMultiplier_val["float"];
    // get@532
    __o = $Data.constant.byId.get("HeatFxMax");
    var HeatFxMax_val = __o["val"];
    $Const.HeatFxMax = HeatFxMax_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FrostFxTrigger");
    var FrostFxTrigger_val = __o["val"];
    $Const.FrostFxTrigger = FrostFxTrigger_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FrostFxMultiplier");
    var FrostFxMultiplier_val = __o["val"];
    $Const.FrostFxMultiplier = FrostFxMultiplier_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FrostFxMax");
    var FrostFxMax_val = __o["val"];
    $Const.FrostFxMax = FrostFxMax_val["float"];
    // get@532
    __o = $Data.constant.byId.get("OverheatProgressWidgetVisible");
    var OverheatProgressWidgetVisible_val = __o["val"];
    $Const.OverheatProgressWidgetVisible = OverheatProgressWidgetVisible_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FreezeProgressWidgetVisible");
    var FreezeProgressWidgetVisible_val = __o["val"];
    $Const.FreezeProgressWidgetVisible = FreezeProgressWidgetVisible_val["float"];
    // get@532
    __o = $Data.constant.byId.get("BaseOverpressure");
    var BaseOverpressure_val = __o["val"];
    $Const.BaseOverpressure = BaseOverpressure_val["float"];
    // get@532
    __o = $Data.constant.byId.get("MetersPerPressureUnderwater");
    var MetersPerPressureUnderwater_val = __o["val"];
    $Const.MetersPerPressureUnderwater = MetersPerPressureUnderwater_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PressureCrushingPerSecond");
    var PressureCrushingPerSecond_val = __o["val"];
    $Const.PressureCrushingPerSecond = PressureCrushingPerSecond_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PressureRestorationSpeed");
    var PressureRestorationSpeed_val = __o["val"];
    $Const.PressureRestorationSpeed = PressureRestorationSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PressureRestorationPower");
    var PressureRestorationPower_val = __o["val"];
    $Const.PressureRestorationPower = PressureRestorationPower_val["float"];
    // get@532
    __o = $Data.constant.byId.get("AverageTimeBetweenPressureHit");
    var AverageTimeBetweenPressureHit_val = __o["val"];
    $Const.AverageTimeBetweenPressureHit = AverageTimeBetweenPressureHit_val["float"];
    // get@532
    __o = $Data.constant.byId.get("MinTimeBetweenPressureHit");
    var MinTimeBetweenPressureHit_val = __o["val"];
    $Const.MinTimeBetweenPressureHit = MinTimeBetweenPressureHit_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CrushingPerPressureHit");
    var CrushingPerPressureHit_val = __o["val"];
    $Const.CrushingPerPressureHit = CrushingPerPressureHit_val["float"];
    // get@532
    __o = $Data.constant.byId.get("DamagePerPressureHit");
    var DamagePerPressureHit_val = __o["val"];
    $Const.DamagePerPressureHit = DamagePerPressureHit_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PressureShipResistance");
    var PressureShipResistance_val = __o["val"];
    $Const.PressureShipResistance = PressureShipResistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ResourceRadarAltitudeFar");
    var ResourceRadarAltitudeFar_val = __o["val"];
    $Const.ResourceRadarAltitudeFar = ResourceRadarAltitudeFar_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ResourceRadarAltitudeFarFadeDistance");
    var ResourceRadarAltitudeFarFadeDistance_val = __o["val"];
    $Const.ResourceRadarAltitudeFarFadeDistance = ResourceRadarAltitudeFarFadeDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ResourceRadarProximityDistance");
    var ResourceRadarProximityDistance_val = __o["val"];
    $Const.ResourceRadarProximityDistance = ResourceRadarProximityDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ResourceRadarDiscoveryDistance");
    var ResourceRadarDiscoveryDistance_val = __o["val"];
    $Const.ResourceRadarDiscoveryDistance = ResourceRadarDiscoveryDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ResourceRadarMaxScale");
    var ResourceRadarMaxScale_val = __o["val"];
    $Const.ResourceRadarMaxScale = ResourceRadarMaxScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ResourceRadarMinScale");
    var ResourceRadarMinScale_val = __o["val"];
    $Const.ResourceRadarMinScale = ResourceRadarMinScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ResourceRadarFar");
    var ResourceRadarFar_val = __o["val"];
    $Const.ResourceRadarFar = ResourceRadarFar_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ResourceRadarGaugeFadeInSpeed");
    var ResourceRadarGaugeFadeInSpeed_val = __o["val"];
    $Const.ResourceRadarGaugeFadeInSpeed = ResourceRadarGaugeFadeInSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ResourceRadarIconFadeInSpeed");
    var ResourceRadarIconFadeInSpeed_val = __o["val"];
    $Const.ResourceRadarIconFadeInSpeed = ResourceRadarIconFadeInSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ResourceRadarIconFadeOutSpeed");
    var ResourceRadarIconFadeOutSpeed_val = __o["val"];
    $Const.ResourceRadarIconFadeOutSpeed = ResourceRadarIconFadeOutSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ResourceRadarMaskingFadeSpeed");
    var ResourceRadarMaskingFadeSpeed_val = __o["val"];
    $Const.ResourceRadarMaskingFadeSpeed = ResourceRadarMaskingFadeSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ResourceRadarIconActivationDelay");
    var ResourceRadarIconActivationDelay_val = __o["val"];
    $Const.ResourceRadarIconActivationDelay = ResourceRadarIconActivationDelay_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ResourceRadarIconStickSpeed");
    var ResourceRadarIconStickSpeed_val = __o["val"];
    $Const.ResourceRadarIconStickSpeed = ResourceRadarIconStickSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ResourceRadarFxDuration");
    var ResourceRadarFxDuration_val = __o["val"];
    $Const.ResourceRadarFxDuration = ResourceRadarFxDuration_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ResourceRadarFxFadeDuration");
    var ResourceRadarFxFadeDuration_val = __o["val"];
    $Const.ResourceRadarFxFadeDuration = ResourceRadarFxFadeDuration_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ResourceRadarSplitThreshold");
    var ResourceRadarSplitThreshold_val = __o["val"];
    $Const.ResourceRadarSplitThreshold = ResourceRadarSplitThreshold_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ResourceRadarMergeThreshold");
    var ResourceRadarMergeThreshold_val = __o["val"];
    $Const.ResourceRadarMergeThreshold = ResourceRadarMergeThreshold_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ResourceRadarImportantRandomPos");
    var ResourceRadarImportantRandomPos_val = __o["val"];
    $Const.ResourceRadarImportantRandomPos = ResourceRadarImportantRandomPos_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ResourceRadarImportantDistFactor");
    var ResourceRadarImportantDistFactor_val = __o["val"];
    $Const.ResourceRadarImportantDistFactor = ResourceRadarImportantDistFactor_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ResourceRadarDepositRangeBonus");
    var ResourceRadarDepositRangeBonus_val = __o["val"];
    $Const.ResourceRadarDepositRangeBonus = ResourceRadarDepositRangeBonus_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipRadarDetectDistance");
    var ShipRadarDetectDistance_val = __o["val"];
    $Const.ShipRadarDetectDistance = ShipRadarDetectDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipAutoDetectDistance");
    var ShipAutoDetectDistance_val = __o["val"];
    $Const.ShipAutoDetectDistance = ShipAutoDetectDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("RadarRotSpeed");
    var RadarRotSpeed_val = __o["val"];
    $Const.RadarRotSpeed = RadarRotSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("RadarRotCurve");
    var RadarRotCurve_val = __o["val"];
    $Const.RadarRotCurve = RadarRotCurve_val["curve"];
    // get@532
    __o = $Data.constant.byId.get("RadarRotFxSpeed");
    var RadarRotFxSpeed_val = __o["val"];
    $Const.RadarRotFxSpeed = RadarRotFxSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("NearbyRadarLookFrontDistance");
    var NearbyRadarLookFrontDistance_val = __o["val"];
    $Const.NearbyRadarLookFrontDistance = NearbyRadarLookFrontDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("NearbyRadarFrequency");
    var NearbyRadarFrequency_val = __o["val"];
    $Const.NearbyRadarFrequency = NearbyRadarFrequency_val["float"];
    // get@532
    __o = $Data.constant.byId.get("NearbyRadarAmplitude");
    var NearbyRadarAmplitude_val = __o["val"];
    $Const.NearbyRadarAmplitude = NearbyRadarAmplitude_val["float"];
    // get@532
    __o = $Data.constant.byId.get("NearbyRadarTimeOffset");
    var NearbyRadarTimeOffset_val = __o["val"];
    $Const.NearbyRadarTimeOffset = NearbyRadarTimeOffset_val["float"];
    // get@532
    __o = $Data.constant.byId.get("RadarWreckFinderDistanceFactor");
    var RadarWreckFinderDistanceFactor_val = __o["val"];
    $Const.RadarWreckFinderDistanceFactor = RadarWreckFinderDistanceFactor_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ResourceRadarBlipAngle");
    var ResourceRadarBlipAngle_val = __o["val"];
    $Const.ResourceRadarBlipAngle = ResourceRadarBlipAngle_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ResourceRadarBlipFadeInSpeed");
    var ResourceRadarBlipFadeInSpeed_val = __o["val"];
    $Const.ResourceRadarBlipFadeInSpeed = ResourceRadarBlipFadeInSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ResourceRadarBlipDuration");
    var ResourceRadarBlipDuration_val = __o["val"];
    $Const.ResourceRadarBlipDuration = ResourceRadarBlipDuration_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ResourceRadarBlipFadeOutSpeed");
    var ResourceRadarBlipFadeOutSpeed_val = __o["val"];
    $Const.ResourceRadarBlipFadeOutSpeed = ResourceRadarBlipFadeOutSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("DismantleDuration");
    var DismantleDuration_val = __o["val"];
    $Const.DismantleDuration = DismantleDuration_val["float"];
    // get@532
    __o = $Data.constant.byId.get("DiscoveryHudDuration");
    var DiscoveryHudDuration_val = __o["val"];
    $Const.DiscoveryHudDuration = DiscoveryHudDuration_val["float"];
    // get@532
    __o = $Data.constant.byId.get("RespawnPopupDelay");
    var RespawnPopupDelay_val = __o["val"];
    $Const.RespawnPopupDelay = RespawnPopupDelay_val["float"];
    // get@532
    __o = $Data.constant.byId.get("DiscoveryRange");
    var DiscoveryRange_val = __o["val"];
    $Const.DiscoveryRange = DiscoveryRange_val["float"];
    // get@532
    __o = $Data.constant.byId.get("StationDistance");
    var StationDistance_val = __o["val"];
    $Const.StationDistance = StationDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("StationDistanceLightVisibility");
    var StationDistanceLightVisibility_val = __o["val"];
    $Const.StationDistanceLightVisibility = StationDistanceLightVisibility_val["float"];
    // get@532
    __o = $Data.constant.byId.get("DistanceImpostor");
    var DistanceImpostor_val = __o["val"];
    $Const.DistanceImpostor = DistanceImpostor_val["float"];
    // get@532
    __o = $Data.constant.byId.get("DisplayResHudShipRangeScale");
    var DisplayResHudShipRangeScale_val = __o["val"];
    $Const.DisplayResHudShipRangeScale = DisplayResHudShipRangeScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipGatherDistance");
    var ShipGatherDistance_val = __o["val"];
    $Const.ShipGatherDistance = ShipGatherDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ResourceInteractiveRadiusCoef");
    var ResourceInteractiveRadiusCoef_val = __o["val"];
    $Const.ResourceInteractiveRadiusCoef = ResourceInteractiveRadiusCoef_val["float"];
    // get@532
    __o = $Data.constant.byId.get("MinResourceInteractiveRadius");
    var MinResourceInteractiveRadius_val = __o["val"];
    $Const.MinResourceInteractiveRadius = MinResourceInteractiveRadius_val["float"];
    // get@532
    __o = $Data.constant.byId.get("MiningBaseTime");
    var MiningBaseTime_val = __o["val"];
    $Const.MiningBaseTime = MiningBaseTime_val["float"];
    // get@532
    __o = $Data.constant.byId.get("DepositMiningBaseTime");
    var DepositMiningBaseTime_val = __o["val"];
    $Const.DepositMiningBaseTime = DepositMiningBaseTime_val["float"];
    // get@532
    __o = $Data.constant.byId.get("OfflineProduceSpeed");
    var OfflineProduceSpeed_val = __o["val"];
    $Const.OfflineProduceSpeed = OfflineProduceSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ToolSlowdownLowTier");
    var ToolSlowdownLowTier_val = __o["val"];
    $Const.ToolSlowdownLowTier = ToolSlowdownLowTier_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ToolSpeedupHighTier");
    var ToolSpeedupHighTier_val = __o["val"];
    $Const.ToolSpeedupHighTier = ToolSpeedupHighTier_val["float"];
    // get@532
    __o = $Data.constant.byId.get("MultiLaserPowerScale");
    var MultiLaserPowerScale_val = __o["val"];
    $Const.MultiLaserPowerScale = MultiLaserPowerScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("MiningIdleTimeout");
    var MiningIdleTimeout_val = __o["val"];
    $Const.MiningIdleTimeout = MiningIdleTimeout_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ResourceLocateTimeout");
    var ResourceLocateTimeout_val = __o["val"];
    $Const.ResourceLocateTimeout = ResourceLocateTimeout_val["float"];
    // get@532
    __o = $Data.constant.byId.get("OreMiningAspirationTime");
    var OreMiningAspirationTime_val = __o["val"];
    $Const.OreMiningAspirationTime = OreMiningAspirationTime_val["float"];
    // get@532
    __o = $Data.constant.byId.get("OreMiningProgressUpdateBeam");
    var OreMiningProgressUpdateBeam_val = __o["val"];
    $Const.OreMiningProgressUpdateBeam = OreMiningProgressUpdateBeam_val["float"];
    // get@532
    __o = $Data.constant.byId.get("OreMiningBeamMoveAdjust");
    var OreMiningBeamMoveAdjust_val = __o["val"];
    $Const.OreMiningBeamMoveAdjust = OreMiningBeamMoveAdjust_val["float"];
    // get@532
    __o = $Data.constant.byId.get("MiningShakeMaxTime");
    var MiningShakeMaxTime_val = __o["val"];
    $Const.MiningShakeMaxTime = MiningShakeMaxTime_val["float"];
    // get@532
    __o = $Data.constant.byId.get("MiningShakeStartAmplitude");
    var MiningShakeStartAmplitude_val = __o["val"];
    $Const.MiningShakeStartAmplitude = MiningShakeStartAmplitude_val["float"];
    // get@532
    __o = $Data.constant.byId.get("TargetInputFacingDeactivationThreshold");
    var TargetInputFacingDeactivationThreshold_val = __o["val"];
    $Const.TargetInputFacingDeactivationThreshold = TargetInputFacingDeactivationThreshold_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ResourceRegenTime");
    var ResourceRegenTime_val = __o["val"];
    $Const.ResourceRegenTime = ResourceRegenTime_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ResourceAntiStarvationMinRatio");
    var ResourceAntiStarvationMinRatio_val = __o["val"];
    $Const.ResourceAntiStarvationMinRatio = ResourceAntiStarvationMinRatio_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PlanetWaterPumpingRatio");
    var PlanetWaterPumpingRatio_val = __o["val"];
    $Const.PlanetWaterPumpingRatio = PlanetWaterPumpingRatio_val["float"];
    // get@532
    __o = $Data.constant.byId.get("MiningDefaultPower");
    var MiningDefaultPower_val = __o["val"];
    $Const.MiningDefaultPower = MiningDefaultPower_val["float"];
    // get@532
    __o = $Data.constant.byId.get("TurretRotationSpeed");
    var TurretRotationSpeed_val = __o["val"];
    $Const.TurretRotationSpeed = TurretRotationSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("TurretFireDelay");
    var TurretFireDelay_val = __o["val"];
    $Const.TurretFireDelay = TurretFireDelay_val["float"];
    // get@532
    __o = $Data.constant.byId.get("MissileMinDistance");
    var MissileMinDistance_val = __o["val"];
    $Const.MissileMinDistance = MissileMinDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FTLAnimMinTravelDelay");
    var FTLAnimMinTravelDelay_val = __o["val"];
    $Const.FTLAnimMinTravelDelay = FTLAnimMinTravelDelay_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FTLShieldStartTime");
    var FTLShieldStartTime_val = __o["val"];
    $Const.FTLShieldStartTime = FTLShieldStartTime_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FTLJumpPlanetProximity");
    var FTLJumpPlanetProximity_val = __o["val"];
    $Const.FTLJumpPlanetProximity = FTLJumpPlanetProximity_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FTLJumpMinPlanetAngle");
    var FTLJumpMinPlanetAngle_val = __o["val"];
    $Const.FTLJumpMinPlanetAngle = FTLJumpMinPlanetAngle_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FTLJumpMaxPlanetAngle");
    var FTLJumpMaxPlanetAngle_val = __o["val"];
    $Const.FTLJumpMaxPlanetAngle = FTLJumpMaxPlanetAngle_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FTOilStaticCost");
    var FTOilStaticCost_val = __o["val"];
    $Const.FTOilStaticCost = FTOilStaticCost_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FTOilCostPerNP");
    var FTOilCostPerNP_val = __o["val"];
    $Const.FTOilCostPerNP = FTOilCostPerNP_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FTOilWeightCostPower");
    var FTOilWeightCostPower_val = __o["val"];
    $Const.FTOilWeightCostPower = FTOilWeightCostPower_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FTOilCostUndiscovered");
    var FTOilCostUndiscovered_val = __o["val"];
    $Const.FTOilCostUndiscovered = FTOilCostUndiscovered_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FTLMinDamageRatio");
    var FTLMinDamageRatio_val = __o["val"];
    $Const.FTLMinDamageRatio = FTLMinDamageRatio_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FTLMaxDamageRatio");
    var FTLMaxDamageRatio_val = __o["val"];
    $Const.FTLMaxDamageRatio = FTLMaxDamageRatio_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FTLMinCritDamageRatio");
    var FTLMinCritDamageRatio_val = __o["val"];
    $Const.FTLMinCritDamageRatio = FTLMinCritDamageRatio_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FTLMaxCritDamageRatio");
    var FTLMaxCritDamageRatio_val = __o["val"];
    $Const.FTLMaxCritDamageRatio = FTLMaxCritDamageRatio_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FTLMaxUsefulOverflowRatio");
    var FTLMaxUsefulOverflowRatio_val = __o["val"];
    $Const.FTLMaxUsefulOverflowRatio = FTLMaxUsefulOverflowRatio_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FTLMaxCritProba");
    var FTLMaxCritProba_val = __o["val"];
    $Const.FTLMaxCritProba = FTLMaxCritProba_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FTLDamageFactor");
    var FTLDamageFactor_val = __o["val"];
    $Const.FTLDamageFactor = FTLDamageFactor_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FTLMaxCritDamageRatioAnomaly");
    var FTLMaxCritDamageRatioAnomaly_val = __o["val"];
    $Const.FTLMaxCritDamageRatioAnomaly = FTLMaxCritDamageRatioAnomaly_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FTLMaxUsefulOverflowRatioAnomaly");
    var FTLMaxUsefulOverflowRatioAnomaly_val = __o["val"];
    $Const.FTLMaxUsefulOverflowRatioAnomaly = FTLMaxUsefulOverflowRatioAnomaly_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FTLOilUsageOffsetAnomaly");
    var FTLOilUsageOffsetAnomaly_val = __o["val"];
    $Const.FTLOilUsageOffsetAnomaly = FTLOilUsageOffsetAnomaly_val["float"];
    // get@532
    __o = $Data.constant.byId.get("TowingBaseCost");
    var TowingBaseCost_val = __o["val"];
    $Const.TowingBaseCost = TowingBaseCost_val["float"];
    // get@532
    __o = $Data.constant.byId.get("TowingPerDistanceCost");
    var TowingPerDistanceCost_val = __o["val"];
    $Const.TowingPerDistanceCost = TowingPerDistanceCost_val["float"];
    // get@532
    __o = $Data.constant.byId.get("TowingPerJumpCost");
    var TowingPerJumpCost_val = __o["val"];
    $Const.TowingPerJumpCost = TowingPerJumpCost_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CombatDeathSequenceTime");
    var CombatDeathSequenceTime_val = __o["val"];
    $Const.CombatDeathSequenceTime = CombatDeathSequenceTime_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CombatMaxEngageDist");
    var CombatMaxEngageDist_val = __o["val"];
    $Const.CombatMaxEngageDist = CombatMaxEngageDist_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CombatEvasionDistance");
    var CombatEvasionDistance_val = __o["val"];
    $Const.CombatEvasionDistance = CombatEvasionDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GroupHudSplitDistance");
    var GroupHudSplitDistance_val = __o["val"];
    $Const.GroupHudSplitDistance = GroupHudSplitDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CombatMaxRange");
    var CombatMaxRange_val = __o["val"];
    $Const.CombatMaxRange = CombatMaxRange_val["float"];
    // get@532
    __o = $Data.constant.byId.get("Combat_EquilibriumSpeed_Ratio");
    var Combat_EquilibriumSpeed_Ratio_val = __o["val"];
    $Const.Combat_EquilibriumSpeed_Ratio = Combat_EquilibriumSpeed_Ratio_val["float"];
    // get@532
    __o = $Data.constant.byId.get("Combat_AttractSpeedWeight");
    var Combat_AttractSpeedWeight_val = __o["val"];
    $Const.Combat_AttractSpeedWeight = Combat_AttractSpeedWeight_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CombatManeuveringBaseValue");
    var CombatManeuveringBaseValue_val = __o["val"];
    $Const.CombatManeuveringBaseValue = CombatManeuveringBaseValue_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CombatManeuveringExponent");
    var CombatManeuveringExponent_val = __o["val"];
    $Const.CombatManeuveringExponent = CombatManeuveringExponent_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GainAccuracyFromTagShortRange");
    var GainAccuracyFromTagShortRange_val = __o["val"];
    $Const.GainAccuracyFromTagShortRange = GainAccuracyFromTagShortRange_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GainAccuracyFromShortRangeBack");
    var GainAccuracyFromShortRangeBack_val = __o["val"];
    $Const.GainAccuracyFromShortRangeBack = GainAccuracyFromShortRangeBack_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GainAgilityFromSpeed");
    var GainAgilityFromSpeed_val = __o["val"];
    $Const.GainAgilityFromSpeed = GainAgilityFromSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("LoseAgilityFromWeight");
    var LoseAgilityFromWeight_val = __o["val"];
    $Const.LoseAgilityFromWeight = LoseAgilityFromWeight_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GainAgilityFromSlippery");
    var GainAgilityFromSlippery_val = __o["val"];
    $Const.GainAgilityFromSlippery = GainAgilityFromSlippery_val["float"];
    // get@532
    __o = $Data.constant.byId.get("MaxWeightPercentIgnoredForAgility");
    var MaxWeightPercentIgnoredForAgility_val = __o["val"];
    $Const.MaxWeightPercentIgnoredForAgility = MaxWeightPercentIgnoredForAgility_val["float"];
    // get@532
    __o = $Data.constant.byId.get("HitChanceExpScale");
    var HitChanceExpScale_val = __o["val"];
    $Const.HitChanceExpScale = HitChanceExpScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("BaseCriticalProba");
    var BaseCriticalProba_val = __o["val"];
    $Const.BaseCriticalProba = BaseCriticalProba_val["float"];
    // get@532
    __o = $Data.constant.byId.get("BaseMissProba");
    var BaseMissProba_val = __o["val"];
    $Const.BaseMissProba = BaseMissProba_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CriticalHitDamageMultiplier");
    var CriticalHitDamageMultiplier_val = __o["val"];
    $Const.CriticalHitDamageMultiplier = CriticalHitDamageMultiplier_val["float"];
    // get@532
    __o = $Data.constant.byId.get("SustainPhase_BaseMinDuration");
    var SustainPhase_BaseMinDuration_val = __o["val"];
    $Const.SustainPhase_BaseMinDuration = SustainPhase_BaseMinDuration_val["float"];
    // get@532
    __o = $Data.constant.byId.get("SustainPhase_BaseMaxDuration");
    var SustainPhase_BaseMaxDuration_val = __o["val"];
    $Const.SustainPhase_BaseMaxDuration = SustainPhase_BaseMaxDuration_val["float"];
    // get@532
    __o = $Data.constant.byId.get("TransitionPhase_BaseMinDuration");
    var TransitionPhase_BaseMinDuration_val = __o["val"];
    $Const.TransitionPhase_BaseMinDuration = TransitionPhase_BaseMinDuration_val["float"];
    // get@532
    __o = $Data.constant.byId.get("TransitionPhase_BaseMaxDuration");
    var TransitionPhase_BaseMaxDuration_val = __o["val"];
    $Const.TransitionPhase_BaseMaxDuration = TransitionPhase_BaseMaxDuration_val["float"];
    // get@532
    __o = $Data.constant.byId.get("TransitionPhase_RandCoeffMax");
    var TransitionPhase_RandCoeffMax_val = __o["val"];
    $Const.TransitionPhase_RandCoeffMax = TransitionPhase_RandCoeffMax_val["float"];
    // get@532
    __o = $Data.constant.byId.get("TransitionPhase_BonusForBestScore");
    var TransitionPhase_BonusForBestScore_val = __o["val"];
    $Const.TransitionPhase_BonusForBestScore = TransitionPhase_BonusForBestScore_val["float"];
    // get@532
    __o = $Data.constant.byId.get("TransitionPhase_LowScoreCutoff");
    var TransitionPhase_LowScoreCutoff_val = __o["val"];
    $Const.TransitionPhase_LowScoreCutoff = TransitionPhase_LowScoreCutoff_val["float"];
    // get@532
    __o = $Data.constant.byId.get("TransitionPhase_DisplayRemainingTime");
    var TransitionPhase_DisplayRemainingTime_val = __o["val"];
    $Const.TransitionPhase_DisplayRemainingTime = TransitionPhase_DisplayRemainingTime_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PositioningDistance_ShortRange_Min_Scale");
    var PositioningDistance_ShortRange_Min_Scale_val = __o["val"];
    $Const.PositioningDistance_ShortRange_Min_Scale = PositioningDistance_ShortRange_Min_Scale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PositioningDistance_ShortRange_Min_Margin");
    var PositioningDistance_ShortRange_Min_Margin_val = __o["val"];
    $Const.PositioningDistance_ShortRange_Min_Margin = PositioningDistance_ShortRange_Min_Margin_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PositioningDistance_ShortRange_Max_Scale");
    var PositioningDistance_ShortRange_Max_Scale_val = __o["val"];
    $Const.PositioningDistance_ShortRange_Max_Scale = PositioningDistance_ShortRange_Max_Scale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PositioningDistance_ShortRange_Max_Margin");
    var PositioningDistance_ShortRange_Max_Margin_val = __o["val"];
    $Const.PositioningDistance_ShortRange_Max_Margin = PositioningDistance_ShortRange_Max_Margin_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PositioningDistance_LongRange_Min_Scale");
    var PositioningDistance_LongRange_Min_Scale_val = __o["val"];
    $Const.PositioningDistance_LongRange_Min_Scale = PositioningDistance_LongRange_Min_Scale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PositioningDistance_LongRange_Min_Margin");
    var PositioningDistance_LongRange_Min_Margin_val = __o["val"];
    $Const.PositioningDistance_LongRange_Min_Margin = PositioningDistance_LongRange_Min_Margin_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PositioningDistance_LongRange_Max_Scale");
    var PositioningDistance_LongRange_Max_Scale_val = __o["val"];
    $Const.PositioningDistance_LongRange_Max_Scale = PositioningDistance_LongRange_Max_Scale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PositioningDistance_LongRange_Max_Margin");
    var PositioningDistance_LongRange_Max_Margin_val = __o["val"];
    $Const.PositioningDistance_LongRange_Max_Margin = PositioningDistance_LongRange_Max_Margin_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PositioningDistance_Approaching_Min_Scale");
    var PositioningDistance_Approaching_Min_Scale_val = __o["val"];
    $Const.PositioningDistance_Approaching_Min_Scale = PositioningDistance_Approaching_Min_Scale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PositioningDistance_Approaching_Min_Margin");
    var PositioningDistance_Approaching_Min_Margin_val = __o["val"];
    $Const.PositioningDistance_Approaching_Min_Margin = PositioningDistance_Approaching_Min_Margin_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PositioningDistance_Approaching_Max_Scale");
    var PositioningDistance_Approaching_Max_Scale_val = __o["val"];
    $Const.PositioningDistance_Approaching_Max_Scale = PositioningDistance_Approaching_Max_Scale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PositioningDistance_Approaching_Max_Margin");
    var PositioningDistance_Approaching_Max_Margin_val = __o["val"];
    $Const.PositioningDistance_Approaching_Max_Margin = PositioningDistance_Approaching_Max_Margin_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PositioningProgressSustain_SlopeAtZero");
    var PositioningProgressSustain_SlopeAtZero_val = __o["val"];
    $Const.PositioningProgressSustain_SlopeAtZero = PositioningProgressSustain_SlopeAtZero_val["float"];
    // get@532
    __o = $Data.constant.byId.get("LightEnableDarkThreshold");
    var LightEnableDarkThreshold_val = __o["val"];
    $Const.LightEnableDarkThreshold = LightEnableDarkThreshold_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShadowFactorMax");
    var ShadowFactorMax_val = __o["val"];
    $Const.ShadowFactorMax = ShadowFactorMax_val["float"];
    // get@532
    __o = $Data.constant.byId.get("LightToggleSpeed");
    var LightToggleSpeed_val = __o["val"];
    $Const.LightToggleSpeed = LightToggleSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("LightMaxPower");
    var LightMaxPower_val = __o["val"];
    $Const.LightMaxPower = LightMaxPower_val["float"];
    // get@532
    __o = $Data.constant.byId.get("NoLightProductionAlertThreshold");
    var NoLightProductionAlertThreshold_val = __o["val"];
    $Const.NoLightProductionAlertThreshold = NoLightProductionAlertThreshold_val["float"];
    // get@532
    __o = $Data.constant.byId.get("LightInfoFormula_LightDotFactor");
    var LightInfoFormula_LightDotFactor_val = __o["val"];
    $Const.LightInfoFormula_LightDotFactor = LightInfoFormula_LightDotFactor_val["float"];
    // get@532
    __o = $Data.constant.byId.get("LightInfoFormula_HeightLightFactor");
    var LightInfoFormula_HeightLightFactor_val = __o["val"];
    $Const.LightInfoFormula_HeightLightFactor = LightInfoFormula_HeightLightFactor_val["float"];
    // get@532
    __o = $Data.constant.byId.get("SystemDisplayDistance");
    var SystemDisplayDistance_val = __o["val"];
    $Const.SystemDisplayDistance = SystemDisplayDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("SystemReducedScaleDistance");
    var SystemReducedScaleDistance_val = __o["val"];
    $Const.SystemReducedScaleDistance = SystemReducedScaleDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("SystemFarReducedScaleDistance");
    var SystemFarReducedScaleDistance_val = __o["val"];
    $Const.SystemFarReducedScaleDistance = SystemFarReducedScaleDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("SystemMaxDepthScaleBias");
    var SystemMaxDepthScaleBias_val = __o["val"];
    $Const.SystemMaxDepthScaleBias = SystemMaxDepthScaleBias_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PlanetPropsMaskRadius");
    var PlanetPropsMaskRadius_val = __o["val"];
    $Const.PlanetPropsMaskRadius = PlanetPropsMaskRadius_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PlanetPropsUnloadDistance");
    var PlanetPropsUnloadDistance_val = __o["val"];
    $Const.PlanetPropsUnloadDistance = PlanetPropsUnloadDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("OuterSpaceTemperatureGradientDistance");
    var OuterSpaceTemperatureGradientDistance_val = __o["val"];
    $Const.OuterSpaceTemperatureGradientDistance = OuterSpaceTemperatureGradientDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("OuterSpaceTemperature");
    var OuterSpaceTemperature_val = __o["val"];
    $Const.OuterSpaceTemperature = OuterSpaceTemperature_val["float"];
    // get@532
    __o = $Data.constant.byId.get("OuterSpaceStarDistance");
    var OuterSpaceStarDistance_val = __o["val"];
    $Const.OuterSpaceStarDistance = OuterSpaceStarDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("OuterSpacePlanetDistance");
    var OuterSpacePlanetDistance_val = __o["val"];
    $Const.OuterSpacePlanetDistance = OuterSpacePlanetDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("OuterSpaceIntercomWarningDistance");
    var OuterSpaceIntercomWarningDistance_val = __o["val"];
    $Const.OuterSpaceIntercomWarningDistance = OuterSpaceIntercomWarningDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("OuterSpaceTurnBackDistance");
    var OuterSpaceTurnBackDistance_val = __o["val"];
    $Const.OuterSpaceTurnBackDistance = OuterSpaceTurnBackDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("OuterSpaceTurnBackDuration");
    var OuterSpaceTurnBackDuration_val = __o["val"];
    $Const.OuterSpaceTurnBackDuration = OuterSpaceTurnBackDuration_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ModelPreviewRotationSpeed");
    var ModelPreviewRotationSpeed_val = __o["val"];
    $Const.ModelPreviewRotationSpeed = ModelPreviewRotationSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ModelPreviewMinHeight");
    var ModelPreviewMinHeight_val = __o["val"];
    $Const.ModelPreviewMinHeight = ModelPreviewMinHeight_val["float"];
    // get@532
    __o = $Data.constant.byId.get("WarningDefaultDuration");
    var WarningDefaultDuration_val = __o["val"];
    $Const.WarningDefaultDuration = WarningDefaultDuration_val["float"];
    // get@532
    __o = $Data.constant.byId.get("BatteryGaugeColorRefreshSampleRate");
    var BatteryGaugeColorRefreshSampleRate_val = __o["val"];
    $Const.BatteryGaugeColorRefreshSampleRate = BatteryGaugeColorRefreshSampleRate_val["float"];
    // get@532
    __o = $Data.constant.byId.get("BatteryGaugeColorRefreshSampleCount");
    var BatteryGaugeColorRefreshSampleCount_val = __o["val"];
    $Const.BatteryGaugeColorRefreshSampleCount = BatteryGaugeColorRefreshSampleCount_val["float"];
    // get@532
    __o = $Data.constant.byId.get("BatteryGaugeColorRefreshAmount");
    var BatteryGaugeColorRefreshAmount_val = __o["val"];
    $Const.BatteryGaugeColorRefreshAmount = BatteryGaugeColorRefreshAmount_val["float"];
    // get@532
    __o = $Data.constant.byId.get("BatteryGaugeColorMaxChange");
    var BatteryGaugeColorMaxChange_val = __o["val"];
    $Const.BatteryGaugeColorMaxChange = BatteryGaugeColorMaxChange_val["float"];
    // get@532
    __o = $Data.constant.byId.get("DialogSpeed");
    var DialogSpeed_val = __o["val"];
    $Const.DialogSpeed = DialogSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("DialogSkipSpeed");
    var DialogSkipSpeed_val = __o["val"];
    $Const.DialogSkipSpeed = DialogSkipSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("DialogPauseTime");
    var DialogPauseTime_val = __o["val"];
    $Const.DialogPauseTime = DialogPauseTime_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PinnedDeltaTimeDelay");
    var PinnedDeltaTimeDelay_val = __o["val"];
    $Const.PinnedDeltaTimeDelay = PinnedDeltaTimeDelay_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PinnedDeltaTimeDelayCredits");
    var PinnedDeltaTimeDelayCredits_val = __o["val"];
    $Const.PinnedDeltaTimeDelayCredits = PinnedDeltaTimeDelayCredits_val["float"];
    // get@532
    __o = $Data.constant.byId.get("DistantHudHorizonLowAngle");
    var DistantHudHorizonLowAngle_val = __o["val"];
    $Const.DistantHudHorizonLowAngle = DistantHudHorizonLowAngle_val["float"];
    // get@532
    __o = $Data.constant.byId.get("DistantHudHorizonHighAngle");
    var DistantHudHorizonHighAngle_val = __o["val"];
    $Const.DistantHudHorizonHighAngle = DistantHudHorizonHighAngle_val["float"];
    // get@532
    __o = $Data.constant.byId.get("SceneViewerDragRotationSpeed");
    var SceneViewerDragRotationSpeed_val = __o["val"];
    $Const.SceneViewerDragRotationSpeed = SceneViewerDragRotationSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ItemViewerMaxLength");
    var ItemViewerMaxLength_val = __o["val"];
    $Const.ItemViewerMaxLength = ItemViewerMaxLength_val["float"];
    // get@532
    __o = $Data.constant.byId.get("NumberPushTimeDelay");
    var NumberPushTimeDelay_val = __o["val"];
    $Const.NumberPushTimeDelay = NumberPushTimeDelay_val["float"];
    // get@532
    __o = $Data.constant.byId.get("NumberPushTimeRepeat");
    var NumberPushTimeRepeat_val = __o["val"];
    $Const.NumberPushTimeRepeat = NumberPushTimeRepeat_val["float"];
    // get@532
    __o = $Data.constant.byId.get("NameLength");
    var NameLength_val = __o["val"];
    $Const.NameLength = NameLength_val["range"];
    // get@532
    __o = $Data.constant.byId.get("CorpoNameLength");
    var CorpoNameLength_val = __o["val"];
    $Const.CorpoNameLength = CorpoNameLength_val["range"];
    // get@532
    __o = $Data.constant.byId.get("PriorityHairs");
    var PriorityHairs_val = __o["val"];
    // alloc_array@333
    // <none>@334
    // alloc@626
    while (PriorityHairs_val["list"].get_length() > 0) {
      // get_length@552
      l = PriorityHairs_val["list"].array(0);
      0++;
      // push@559
    }
    $Const.PriorityHairs = alloc(<none>(alloc_array([missing expr], 0)), true);
    // get@532
    __o = $Data.constant.byId.get("ChatHudMessageDuration");
    var ChatHudMessageDuration_val = __o["val"];
    $Const.ChatHudMessageDuration = ChatHudMessageDuration_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ChatHudMaxMessages");
    var ChatHudMaxMessages_val = __o["val"];
    $Const.ChatHudMaxMessages = ChatHudMaxMessages_val["int"];
    // get@532
    __o = $Data.constant.byId.get("ChatMaxProximityMessages");
    var ChatMaxProximityMessages_val = __o["val"];
    $Const.ChatMaxProximityMessages = ChatMaxProximityMessages_val["int"];
    // get@532
    __o = $Data.constant.byId.get("ChatMaxCorpoMessages");
    var ChatMaxCorpoMessages_val = __o["val"];
    $Const.ChatMaxCorpoMessages = ChatMaxCorpoMessages_val["int"];
    // get@532
    __o = $Data.constant.byId.get("ChatProximityPersonaDistance");
    var ChatProximityPersonaDistance_val = __o["val"];
    $Const.ChatProximityPersonaDistance = ChatProximityPersonaDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ChatProximityShipDistance");
    var ChatProximityShipDistance_val = __o["val"];
    $Const.ChatProximityShipDistance = ChatProximityShipDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ChatMaxCharacters");
    var ChatMaxCharacters_val = __o["val"];
    $Const.ChatMaxCharacters = ChatMaxCharacters_val["int"];
    // get@532
    __o = $Data.constant.byId.get("ChatCorpoMaxCharacters");
    var ChatCorpoMaxCharacters_val = __o["val"];
    $Const.ChatCorpoMaxCharacters = ChatCorpoMaxCharacters_val["int"];
    // get@532
    __o = $Data.constant.byId.get("ItemGenYaw");
    var ItemGenYaw_val = __o["val"];
    $Const.ItemGenYaw = ItemGenYaw_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ItemGenPitch");
    var ItemGenPitch_val = __o["val"];
    $Const.ItemGenPitch = ItemGenPitch_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyCameraSmooth");
    var GalaxyCameraSmooth_val = __o["val"];
    $Const.GalaxyCameraSmooth = GalaxyCameraSmooth_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyTransitionTime");
    var GalaxyTransitionTime_val = __o["val"];
    $Const.GalaxyTransitionTime = GalaxyTransitionTime_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyMouseWheelSpeedFactor");
    var GalaxyMouseWheelSpeedFactor_val = __o["val"];
    $Const.GalaxyMouseWheelSpeedFactor = GalaxyMouseWheelSpeedFactor_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyCameraDefaultDistance");
    var GalaxyCameraDefaultDistance_val = __o["val"];
    $Const.GalaxyCameraDefaultDistance = GalaxyCameraDefaultDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyCameraDragSpeed");
    var GalaxyCameraDragSpeed_val = __o["val"];
    $Const.GalaxyCameraDragSpeed = GalaxyCameraDragSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyCameraMoveSpeed");
    var GalaxyCameraMoveSpeed_val = __o["val"];
    $Const.GalaxyCameraMoveSpeed = GalaxyCameraMoveSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyCameraMarginBounds");
    var GalaxyCameraMarginBounds_val = __o["val"];
    $Const.GalaxyCameraMarginBounds = GalaxyCameraMarginBounds_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyConstantScreenSizeFactor");
    var GalaxyConstantScreenSizeFactor_val = __o["val"];
    $Const.GalaxyConstantScreenSizeFactor = GalaxyConstantScreenSizeFactor_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyGlobalScale");
    var GalaxyGlobalScale_val = __o["val"];
    $Const.GalaxyGlobalScale = GalaxyGlobalScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyStarFarMaxScale");
    var GalaxyStarFarMaxScale_val = __o["val"];
    $Const.GalaxyStarFarMaxScale = GalaxyStarFarMaxScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyStarFarMinScale");
    var GalaxyStarFarMinScale_val = __o["val"];
    $Const.GalaxyStarFarMinScale = GalaxyStarFarMinScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyStarFarMaxScaleZoom");
    var GalaxyStarFarMaxScaleZoom_val = __o["val"];
    $Const.GalaxyStarFarMaxScaleZoom = GalaxyStarFarMaxScaleZoom_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyStarFarMinScaleZoom");
    var GalaxyStarFarMinScaleZoom_val = __o["val"];
    $Const.GalaxyStarFarMinScaleZoom = GalaxyStarFarMinScaleZoom_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyCameraMarginZoomMin");
    var GalaxyCameraMarginZoomMin_val = __o["val"];
    $Const.GalaxyCameraMarginZoomMin = GalaxyCameraMarginZoomMin_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyCameraZoomMax");
    var GalaxyCameraZoomMax_val = __o["val"];
    $Const.GalaxyCameraZoomMax = GalaxyCameraZoomMax_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyCameraFovMin");
    var GalaxyCameraFovMin_val = __o["val"];
    $Const.GalaxyCameraFovMin = GalaxyCameraFovMin_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyCameraFovMax");
    var GalaxyCameraFovMax_val = __o["val"];
    $Const.GalaxyCameraFovMax = GalaxyCameraFovMax_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxySectorEllipseWidth");
    var GalaxySectorEllipseWidth_val = __o["val"];
    $Const.GalaxySectorEllipseWidth = GalaxySectorEllipseWidth_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxySectorEllipseHeight");
    var GalaxySectorEllipseHeight_val = __o["val"];
    $Const.GalaxySectorEllipseHeight = GalaxySectorEllipseHeight_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxySectorDistanceFadeBorder");
    var GalaxySectorDistanceFadeBorder_val = __o["val"];
    $Const.GalaxySectorDistanceFadeBorder = GalaxySectorDistanceFadeBorder_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyCameraZoomMinSystems");
    var GalaxyCameraZoomMinSystems_val = __o["val"];
    $Const.GalaxyCameraZoomMinSystems = GalaxyCameraZoomMinSystems_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyCameraZoomMaxSystems");
    var GalaxyCameraZoomMaxSystems_val = __o["val"];
    $Const.GalaxyCameraZoomMaxSystems = GalaxyCameraZoomMaxSystems_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyCameraZoomMaxSystemsName");
    var GalaxyCameraZoomMaxSystemsName_val = __o["val"];
    $Const.GalaxyCameraZoomMaxSystemsName = GalaxyCameraZoomMaxSystemsName_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyCameraZoomMaxSectorName");
    var GalaxyCameraZoomMaxSectorName_val = __o["val"];
    $Const.GalaxyCameraZoomMaxSectorName = GalaxyCameraZoomMaxSectorName_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyCameraZoomMaxSegments");
    var GalaxyCameraZoomMaxSegments_val = __o["val"];
    $Const.GalaxyCameraZoomMaxSegments = GalaxyCameraZoomMaxSegments_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyUnknownSegDarken");
    var GalaxyUnknownSegDarken_val = __o["val"];
    $Const.GalaxyUnknownSegDarken = GalaxyUnknownSegDarken_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyUnknownSegSize");
    var GalaxyUnknownSegSize_val = __o["val"];
    $Const.GalaxyUnknownSegSize = GalaxyUnknownSegSize_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyPathFadeMinDist");
    var GalaxyPathFadeMinDist_val = __o["val"];
    $Const.GalaxyPathFadeMinDist = GalaxyPathFadeMinDist_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyPathFadeMaxDist");
    var GalaxyPathFadeMaxDist_val = __o["val"];
    $Const.GalaxyPathFadeMaxDist = GalaxyPathFadeMaxDist_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyPathFadeBlendRange");
    var GalaxyPathFadeBlendRange_val = __o["val"];
    $Const.GalaxyPathFadeBlendRange = GalaxyPathFadeBlendRange_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyPathDotLength");
    var GalaxyPathDotLength_val = __o["val"];
    $Const.GalaxyPathDotLength = GalaxyPathDotLength_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyCameraZoomMinMaxRatio");
    var GalaxyCameraZoomMinMaxRatio_val = __o["val"];
    $Const.GalaxyCameraZoomMinMaxRatio = GalaxyCameraZoomMinMaxRatio_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyCameraZoomMinLimit");
    var GalaxyCameraZoomMinLimit_val = __o["val"];
    $Const.GalaxyCameraZoomMinLimit = GalaxyCameraZoomMinLimit_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyStarLinkInteractScale");
    var GalaxyStarLinkInteractScale_val = __o["val"];
    $Const.GalaxyStarLinkInteractScale = GalaxyStarLinkInteractScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxySectorColors");
    var GalaxySectorColors_val = __o["val"];
    // alloc_array@333
    // <none>@334
    // alloc@626
    while (GalaxySectorColors_val["colors"].get_length() > 0) {
      // get_length@552
      l = GalaxySectorColors_val["colors"].array(0);
      0++;
      // push@559
    }
    $Const.GalaxySectorColors = alloc(<none>(alloc_array([missing expr], 0)), true);
    // get@532
    __o = $Data.constant.byId.get("GalaxySegmentPathColor");
    var GalaxySegmentPathColor_val = __o["val"];
    $Const.GalaxySegmentPathColor = GalaxySegmentPathColor_val["color"];
    // get@532
    __o = $Data.constant.byId.get("GalaxySegmentColor");
    var GalaxySegmentColor_val = __o["val"];
    $Const.GalaxySegmentColor = GalaxySegmentColor_val["color"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyParallaxSpeed");
    var GalaxyParallaxSpeed_val = __o["val"];
    $Const.GalaxyParallaxSpeed = GalaxyParallaxSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyParallaxZoomScale_Galaxy");
    var GalaxyParallaxZoomScale_Galaxy_val = __o["val"];
    $Const.GalaxyParallaxZoomScale_Galaxy = GalaxyParallaxZoomScale_Galaxy_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyParallaxZoomScale_System");
    var GalaxyParallaxZoomScale_System_val = __o["val"];
    $Const.GalaxyParallaxZoomScale_System = GalaxyParallaxZoomScale_System_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyParallaxZoomScale_Planet");
    var GalaxyParallaxZoomScale_Planet_val = __o["val"];
    $Const.GalaxyParallaxZoomScale_Planet = GalaxyParallaxZoomScale_Planet_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyParallaxStarsBloomMin");
    var GalaxyParallaxStarsBloomMin_val = __o["val"];
    $Const.GalaxyParallaxStarsBloomMin = GalaxyParallaxStarsBloomMin_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyParallaxStarsBloomMax");
    var GalaxyParallaxStarsBloomMax_val = __o["val"];
    $Const.GalaxyParallaxStarsBloomMax = GalaxyParallaxStarsBloomMax_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyParallaxSystemBloom");
    var GalaxyParallaxSystemBloom_val = __o["val"];
    $Const.GalaxyParallaxSystemBloom = GalaxyParallaxSystemBloom_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyMap_StationHoverScale");
    var GalaxyMap_StationHoverScale_val = __o["val"];
    $Const.GalaxyMap_StationHoverScale = GalaxyMap_StationHoverScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyMap_PlanetHoverScale");
    var GalaxyMap_PlanetHoverScale_val = __o["val"];
    $Const.GalaxyMap_PlanetHoverScale = GalaxyMap_PlanetHoverScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyMap_AsteroidHoverScale");
    var GalaxyMap_AsteroidHoverScale_val = __o["val"];
    $Const.GalaxyMap_AsteroidHoverScale = GalaxyMap_AsteroidHoverScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyMap_StarHoverScale");
    var GalaxyMap_StarHoverScale_val = __o["val"];
    $Const.GalaxyMap_StarHoverScale = GalaxyMap_StarHoverScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyMap_StarHoverMinSize");
    var GalaxyMap_StarHoverMinSize_val = __o["val"];
    $Const.GalaxyMap_StarHoverMinSize = GalaxyMap_StarHoverMinSize_val["int"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyMap_StarHoverMaxSize");
    var GalaxyMap_StarHoverMaxSize_val = __o["val"];
    $Const.GalaxyMap_StarHoverMaxSize = GalaxyMap_StarHoverMaxSize_val["int"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyMap_BodyHudHeightFactor");
    var GalaxyMap_BodyHudHeightFactor_val = __o["val"];
    $Const.GalaxyMap_BodyHudHeightFactor = GalaxyMap_BodyHudHeightFactor_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyMap_BodyHudMinHeight");
    var GalaxyMap_BodyHudMinHeight_val = __o["val"];
    $Const.GalaxyMap_BodyHudMinHeight = GalaxyMap_BodyHudMinHeight_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyMap_BodyHudMaxHeight");
    var GalaxyMap_BodyHudMaxHeight_val = __o["val"];
    $Const.GalaxyMap_BodyHudMaxHeight = GalaxyMap_BodyHudMaxHeight_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyMap_Backgrounds");
    var GalaxyMap_Backgrounds_val = __o["val"];
    // alloc_array@333
    // <none>@334
    // alloc@626
    while (GalaxyMap_Backgrounds_val["files"].get_length() > 0) {
      // get_length@552
      l = GalaxyMap_Backgrounds_val["files"].array(0);
      0++;
      // push@559
    }
    $Const.GalaxyMap_Backgrounds = alloc(<none>(alloc_array([missing expr], 0)), true);
    // get@532
    __o = $Data.constant.byId.get("GalaxySystemScale");
    var GalaxySystemScale_val = __o["val"];
    $Const.GalaxySystemScale = GalaxySystemScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyStarScale");
    var GalaxyStarScale_val = __o["val"];
    $Const.GalaxyStarScale = GalaxyStarScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyPlanetScale");
    var GalaxyPlanetScale_val = __o["val"];
    $Const.GalaxyPlanetScale = GalaxyPlanetScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyAsteroidScale");
    var GalaxyAsteroidScale_val = __o["val"];
    $Const.GalaxyAsteroidScale = GalaxyAsteroidScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("SolarSystemScaleDistanceToStar");
    var SolarSystemScaleDistanceToStar_val = __o["val"];
    $Const.SolarSystemScaleDistanceToStar = SolarSystemScaleDistanceToStar_val["float"];
    // get@532
    __o = $Data.constant.byId.get("SolarSystemCameraZoomMax");
    var SolarSystemCameraZoomMax_val = __o["val"];
    $Const.SolarSystemCameraZoomMax = SolarSystemCameraZoomMax_val["float"];
    // get@532
    __o = $Data.constant.byId.get("SolarSystemCameraFovMin");
    var SolarSystemCameraFovMin_val = __o["val"];
    $Const.SolarSystemCameraFovMin = SolarSystemCameraFovMin_val["float"];
    // get@532
    __o = $Data.constant.byId.get("SolarSystemCameraFovMax");
    var SolarSystemCameraFovMax_val = __o["val"];
    $Const.SolarSystemCameraFovMax = SolarSystemCameraFovMax_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyCameraAngle");
    var GalaxyCameraAngle_val = __o["val"];
    $Const.GalaxyCameraAngle = GalaxyCameraAngle_val["float"];
    // get@532
    __o = $Data.constant.byId.get("Station_TextColor");
    var Station_TextColor_val = __o["val"];
    $Const.Station_TextColor = Station_TextColor_val["color"];
    // get@532
    __o = $Data.constant.byId.get("BeaconWheelRadius");
    var BeaconWheelRadius_val = __o["val"];
    $Const.BeaconWheelRadius = BeaconWheelRadius_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GalaxyCameraZoomFactor");
    var GalaxyCameraZoomFactor_val = __o["val"];
    $Const.GalaxyCameraZoomFactor = GalaxyCameraZoomFactor_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PlanetDefaultFaceFactor");
    var PlanetDefaultFaceFactor_val = __o["val"];
    $Const.PlanetDefaultFaceFactor = PlanetDefaultFaceFactor_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PlanetOceanThreshold");
    var PlanetOceanThreshold_val = __o["val"];
    $Const.PlanetOceanThreshold = PlanetOceanThreshold_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PlanetMaxVerticalTilt");
    var PlanetMaxVerticalTilt_val = __o["val"];
    $Const.PlanetMaxVerticalTilt = PlanetMaxVerticalTilt_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PlanetRotationFriction");
    var PlanetRotationFriction_val = __o["val"];
    $Const.PlanetRotationFriction = PlanetRotationFriction_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PlanetSpringForce");
    var PlanetSpringForce_val = __o["val"];
    $Const.PlanetSpringForce = PlanetSpringForce_val["float"];
    // get@532
    __o = $Data.constant.byId.get("Planet_ExplorationPoints_Explored");
    var Planet_ExplorationPoints_Explored_val = __o["val"];
    $Const.Planet_ExplorationPoints_Explored = Planet_ExplorationPoints_Explored_val["int"];
    // get@532
    __o = $Data.constant.byId.get("Asteroid_ExplorationPoints_Explored");
    var Asteroid_ExplorationPoints_Explored_val = __o["val"];
    $Const.Asteroid_ExplorationPoints_Explored = Asteroid_ExplorationPoints_Explored_val["int"];
    // get@532
    __o = $Data.constant.byId.get("Planet_ExplorationPoints_Resource");
    var Planet_ExplorationPoints_Resource_val = __o["val"];
    $Const.Planet_ExplorationPoints_Resource = Planet_ExplorationPoints_Resource_val["int"];
    // get@532
    __o = $Data.constant.byId.get("SystemMinCount");
    var SystemMinCount_val = __o["val"];
    $Const.SystemMinCount = SystemMinCount_val["int"];
    // get@532
    __o = $Data.constant.byId.get("SystemMaxCount");
    var SystemMaxCount_val = __o["val"];
    $Const.SystemMaxCount = SystemMaxCount_val["int"];
    // get@532
    __o = $Data.constant.byId.get("SystemMinDist");
    var SystemMinDist_val = __o["val"];
    $Const.SystemMinDist = SystemMinDist_val["float"];
    // get@532
    __o = $Data.constant.byId.get("SystemsDistanceScale");
    var SystemsDistanceScale_val = __o["val"];
    $Const.SystemsDistanceScale = SystemsDistanceScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("SystemsMaxZ");
    var SystemsMaxZ_val = __o["val"];
    $Const.SystemsMaxZ = SystemsMaxZ_val["float"];
    // get@532
    __o = $Data.constant.byId.get("StarMinSize");
    var StarMinSize_val = __o["val"];
    $Const.StarMinSize = StarMinSize_val["float"];
    // get@532
    __o = $Data.constant.byId.get("StarMaxSize");
    var StarMaxSize_val = __o["val"];
    $Const.StarMaxSize = StarMaxSize_val["float"];
    // get@532
    __o = $Data.constant.byId.get("SystemSpreadRadiusBegin");
    var SystemSpreadRadiusBegin_val = __o["val"];
    $Const.SystemSpreadRadiusBegin = SystemSpreadRadiusBegin_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GraphML_Scale");
    var GraphML_Scale_val = __o["val"];
    $Const.GraphML_Scale = GraphML_Scale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("SystemAngle");
    var SystemAngle_val = __o["val"];
    $Const.SystemAngle = SystemAngle_val["float"];
    // get@532
    __o = $Data.constant.byId.get("SystemAngleIncr");
    var SystemAngleIncr_val = __o["val"];
    $Const.SystemAngleIncr = SystemAngleIncr_val["float"];
    // get@532
    __o = $Data.constant.byId.get("SystemMinPlanets");
    var SystemMinPlanets_val = __o["val"];
    $Const.SystemMinPlanets = SystemMinPlanets_val["float"];
    // get@532
    __o = $Data.constant.byId.get("SystemMaxPlanets");
    var SystemMaxPlanets_val = __o["val"];
    $Const.SystemMaxPlanets = SystemMaxPlanets_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PlanetMinSunDistance");
    var PlanetMinSunDistance_val = __o["val"];
    $Const.PlanetMinSunDistance = PlanetMinSunDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PlanetMaxSunDistance");
    var PlanetMaxSunDistance_val = __o["val"];
    $Const.PlanetMaxSunDistance = PlanetMaxSunDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PlanetZSpacingCoef");
    var PlanetZSpacingCoef_val = __o["val"];
    $Const.PlanetZSpacingCoef = PlanetZSpacingCoef_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PlanetMinSpacing");
    var PlanetMinSpacing_val = __o["val"];
    $Const.PlanetMinSpacing = PlanetMinSpacing_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PlanetMinSpacing2D");
    var PlanetMinSpacing2D_val = __o["val"];
    $Const.PlanetMinSpacing2D = PlanetMinSpacing2D_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PlanetMaxSpacing");
    var PlanetMaxSpacing_val = __o["val"];
    $Const.PlanetMaxSpacing = PlanetMaxSpacing_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PlanetMinSpacingIncrease");
    var PlanetMinSpacingIncrease_val = __o["val"];
    $Const.PlanetMinSpacingIncrease = PlanetMinSpacingIncrease_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PlanetZRange");
    var PlanetZRange_val = __o["val"];
    $Const.PlanetZRange = PlanetZRange_val["float"];
    // get@532
    __o = $Data.constant.byId.get("StarZOffset");
    var StarZOffset_val = __o["val"];
    $Const.StarZOffset = StarZOffset_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PlanetResGenWreckProba");
    var PlanetResGenWreckProba_val = __o["val"];
    $Const.PlanetResGenWreckProba = PlanetResGenWreckProba_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PlanetResGenWreckCyclePeriodDays");
    var PlanetResGenWreckCyclePeriodDays_val = __o["val"];
    $Const.PlanetResGenWreckCyclePeriodDays = PlanetResGenWreckCyclePeriodDays_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PlanetResGenWreckCycleRemovalFactor");
    var PlanetResGenWreckCycleRemovalFactor_val = __o["val"];
    $Const.PlanetResGenWreckCycleRemovalFactor = PlanetResGenWreckCycleRemovalFactor_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PlanetResGenWreckMinTimeToRemoveDays");
    var PlanetResGenWreckMinTimeToRemoveDays_val = __o["val"];
    $Const.PlanetResGenWreckMinTimeToRemoveDays = PlanetResGenWreckMinTimeToRemoveDays_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PlanetResGenMaxInitialWrecks");
    var PlanetResGenMaxInitialWrecks_val = __o["val"];
    $Const.PlanetResGenMaxInitialWrecks = PlanetResGenMaxInitialWrecks_val["int"];
    // get@532
    __o = $Data.constant.byId.get("MaxWreckPerPlanet");
    var MaxWreckPerPlanet_val = __o["val"];
    $Const.MaxWreckPerPlanet = MaxWreckPerPlanet_val["int"];
    // get@532
    __o = $Data.constant.byId.get("PlanetResGenExplorationProba");
    var PlanetResGenExplorationProba_val = __o["val"];
    $Const.PlanetResGenExplorationProba = PlanetResGenExplorationProba_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PlanetResourcesLines");
    var PlanetResourcesLines_val = __o["val"];
    $Const.PlanetResourcesLines = PlanetResourcesLines_val["int"];
    // get@532
    __o = $Data.constant.byId.get("PlanetMinResources");
    var PlanetMinResources_val = __o["val"];
    $Const.PlanetMinResources = PlanetMinResources_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PlanetMaxResources");
    var PlanetMaxResources_val = __o["val"];
    $Const.PlanetMaxResources = PlanetMaxResources_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PlanetMinPOI");
    var PlanetMinPOI_val = __o["val"];
    $Const.PlanetMinPOI = PlanetMinPOI_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PlanetMaxPOI");
    var PlanetMaxPOI_val = __o["val"];
    $Const.PlanetMaxPOI = PlanetMaxPOI_val["float"];
    // get@532
    __o = $Data.constant.byId.get("POIMinResources");
    var POIMinResources_val = __o["val"];
    $Const.POIMinResources = POIMinResources_val["float"];
    // get@532
    __o = $Data.constant.byId.get("POIMaxResources");
    var POIMaxResources_val = __o["val"];
    $Const.POIMaxResources = POIMaxResources_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PlanetMaxDistinctResources");
    var PlanetMaxDistinctResources_val = __o["val"];
    $Const.PlanetMaxDistinctResources = PlanetMaxDistinctResources_val["float"];
    // get@532
    __o = $Data.constant.byId.get("POIMaxDistinctResources");
    var POIMaxDistinctResources_val = __o["val"];
    $Const.POIMaxDistinctResources = POIMaxDistinctResources_val["float"];
    // get@532
    __o = $Data.constant.byId.get("AsteroidField_ResourcesLines");
    var AsteroidField_ResourcesLines_val = __o["val"];
    $Const.AsteroidField_ResourcesLines = AsteroidField_ResourcesLines_val["int"];
    // get@532
    __o = $Data.constant.byId.get("AsteroidField_MinResources");
    var AsteroidField_MinResources_val = __o["val"];
    $Const.AsteroidField_MinResources = AsteroidField_MinResources_val["float"];
    // get@532
    __o = $Data.constant.byId.get("AsteroidField_MaxResources");
    var AsteroidField_MaxResources_val = __o["val"];
    $Const.AsteroidField_MaxResources = AsteroidField_MaxResources_val["float"];
    // get@532
    __o = $Data.constant.byId.get("AsteroidField_Scale");
    var AsteroidField_Scale_val = __o["val"];
    $Const.AsteroidField_Scale = AsteroidField_Scale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("System_AsteroidField_GenProba");
    var System_AsteroidField_GenProba_val = __o["val"];
    $Const.System_AsteroidField_GenProba = System_AsteroidField_GenProba_val["float"];
    // get@532
    __o = $Data.constant.byId.get("System_AsteroidField_Max");
    var System_AsteroidField_Max_val = __o["val"];
    $Const.System_AsteroidField_Max = System_AsteroidField_Max_val["int"];
    // get@532
    __o = $Data.constant.byId.get("StarDisplayScale");
    var StarDisplayScale_val = __o["val"];
    $Const.StarDisplayScale = StarDisplayScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("OrbitDistance");
    var OrbitDistance_val = __o["val"];
    $Const.OrbitDistance = OrbitDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("OrbitWidth");
    var OrbitWidth_val = __o["val"];
    $Const.OrbitWidth = OrbitWidth_val["float"];
    // get@532
    __o = $Data.constant.byId.get("SystemColliderScreenHeightAmount");
    var SystemColliderScreenHeightAmount_val = __o["val"];
    $Const.SystemColliderScreenHeightAmount = SystemColliderScreenHeightAmount_val["float"];
    // get@532
    __o = $Data.constant.byId.get("StationColliderSize");
    var StationColliderSize_val = __o["val"];
    $Const.StationColliderSize = StationColliderSize_val["float"];
    // get@532
    __o = $Data.constant.byId.get("EmptySystemEntryDist");
    var EmptySystemEntryDist_val = __o["val"];
    $Const.EmptySystemEntryDist = EmptySystemEntryDist_val["float"];
    // get@532
    __o = $Data.constant.byId.get("InWorldDistance");
    var InWorldDistance_val = __o["val"];
    $Const.InWorldDistance = InWorldDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("SyncWorldCheckDistance");
    var SyncWorldCheckDistance_val = __o["val"];
    $Const.SyncWorldCheckDistance = SyncWorldCheckDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("StartMoney");
    var StartMoney_val = __o["val"];
    $Const.StartMoney = StartMoney_val["float"];
    // get@532
    __o = $Data.constant.byId.get("StartDebt");
    var StartDebt_val = __o["val"];
    $Const.StartDebt = StartDebt_val["int"];
    // get@532
    __o = $Data.constant.byId.get("SoldValueDailyRegen");
    var SoldValueDailyRegen_val = __o["val"];
    $Const.SoldValueDailyRegen = SoldValueDailyRegen_val["int"];
    // get@532
    __o = $Data.constant.byId.get("SoldValueMaxCap");
    var SoldValueMaxCap_val = __o["val"];
    $Const.SoldValueMaxCap = SoldValueMaxCap_val["int"];
    // get@532
    __o = $Data.constant.byId.get("CraftPriceFactor");
    var CraftPriceFactor_val = __o["val"];
    $Const.CraftPriceFactor = CraftPriceFactor_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FTLRefillPrice");
    var FTLRefillPrice_val = __o["val"];
    $Const.FTLRefillPrice = FTLRefillPrice_val["float"];
    // get@532
    __o = $Data.constant.byId.get("StructureRepairPrice");
    var StructureRepairPrice_val = __o["val"];
    $Const.StructureRepairPrice = StructureRepairPrice_val["float"];
    // get@532
    __o = $Data.constant.byId.get("LocatePriceNewResource");
    var LocatePriceNewResource_val = __o["val"];
    $Const.LocatePriceNewResource = LocatePriceNewResource_val["float"];
    // get@532
    __o = $Data.constant.byId.get("LocatePriceNewDeposit");
    var LocatePriceNewDeposit_val = __o["val"];
    $Const.LocatePriceNewDeposit = LocatePriceNewDeposit_val["float"];
    // get@532
    __o = $Data.constant.byId.get("LocatePriceKnownItem");
    var LocatePriceKnownItem_val = __o["val"];
    $Const.LocatePriceKnownItem = LocatePriceKnownItem_val["float"];
    // get@532
    __o = $Data.constant.byId.get("LocatePriceKnownResource");
    var LocatePriceKnownResource_val = __o["val"];
    $Const.LocatePriceKnownResource = LocatePriceKnownResource_val["float"];
    // get@532
    __o = $Data.constant.byId.get("LocatePriceKnownDeposit");
    var LocatePriceKnownDeposit_val = __o["val"];
    $Const.LocatePriceKnownDeposit = LocatePriceKnownDeposit_val["float"];
    // get@532
    __o = $Data.constant.byId.get("LocateAbandonedBasePrice");
    var LocateAbandonedBasePrice_val = __o["val"];
    $Const.LocateAbandonedBasePrice = LocateAbandonedBasePrice_val["float"];
    // get@532
    __o = $Data.constant.byId.get("LocateInstanceBasePrice");
    var LocateInstanceBasePrice_val = __o["val"];
    $Const.LocateInstanceBasePrice = LocateInstanceBasePrice_val["float"];
    // get@532
    __o = $Data.constant.byId.get("LocateInstanceIncrementUse");
    var LocateInstanceIncrementUse_val = __o["val"];
    $Const.LocateInstanceIncrementUse = LocateInstanceIncrementUse_val["float"];
    // get@532
    __o = $Data.constant.byId.get("LocateInstanceIncrementPow");
    var LocateInstanceIncrementPow_val = __o["val"];
    $Const.LocateInstanceIncrementPow = LocateInstanceIncrementPow_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CorpoCreateCost");
    var CorpoCreateCost_val = __o["val"];
    $Const.CorpoCreateCost = CorpoCreateCost_val["int"];
    // get@532
    __o = $Data.constant.byId.get("CorpoRenameCost");
    var CorpoRenameCost_val = __o["val"];
    $Const.CorpoRenameCost = CorpoRenameCost_val["int"];
    // get@532
    __o = $Data.constant.byId.get("CorpoStorageCost");
    var CorpoStorageCost_val = __o["val"];
    // alloc_array@333
    // <none>@334
    // alloc@626
    while (CorpoStorageCost_val["floats"].get_length() > 0) {
      // get_length@552
      l = CorpoStorageCost_val["floats"].array(0);
      0++;
      // push@559
    }
    $Const.CorpoStorageCost = alloc(<none>(alloc_array([missing expr], 0)), true);
    // get@532
    __o = $Data.constant.byId.get("CorpoStorageCapacity");
    var CorpoStorageCapacity_val = __o["val"];
    // alloc_array@333
    // <none>@334
    // alloc@626
    while (CorpoStorageCapacity_val["floats"].get_length() > 0) {
      // get_length@552
      l = CorpoStorageCapacity_val["floats"].array(0);
      0++;
      // push@559
    }
    $Const.CorpoStorageCapacity = alloc(<none>(alloc_array([missing expr], 0)), true);
    // get@532
    __o = $Data.constant.byId.get("CorpoInviteTimeoutHours");
    var CorpoInviteTimeoutHours_val = __o["val"];
    $Const.CorpoInviteTimeoutHours = CorpoInviteTimeoutHours_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CorpoPermitRefundFactor");
    var CorpoPermitRefundFactor_val = __o["val"];
    $Const.CorpoPermitRefundFactor = CorpoPermitRefundFactor_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CorpoPermitUpkeepFactor");
    var CorpoPermitUpkeepFactor_val = __o["val"];
    $Const.CorpoPermitUpkeepFactor = CorpoPermitUpkeepFactor_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CorpoPermitUpkeepPlayerScalePow");
    var CorpoPermitUpkeepPlayerScalePow_val = __o["val"];
    $Const.CorpoPermitUpkeepPlayerScalePow = CorpoPermitUpkeepPlayerScalePow_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CorpoPermitUpkeepPlayerOffset");
    var CorpoPermitUpkeepPlayerOffset_val = __o["val"];
    $Const.CorpoPermitUpkeepPlayerOffset = CorpoPermitUpkeepPlayerOffset_val["float"];
    // get@532
    __o = $Data.constant.byId.get("MaxCorpoUpkeepDaysNeg");
    var MaxCorpoUpkeepDaysNeg_val = __o["val"];
    $Const.MaxCorpoUpkeepDaysNeg = MaxCorpoUpkeepDaysNeg_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CorpoLicenseToReputConvert");
    var CorpoLicenseToReputConvert_val = __o["val"];
    $Const.CorpoLicenseToReputConvert = CorpoLicenseToReputConvert_val["int"];
    // get@532
    __o = $Data.constant.byId.get("AttachedPatchPriceModifier");
    var AttachedPatchPriceModifier_val = __o["val"];
    $Const.AttachedPatchPriceModifier = AttachedPatchPriceModifier_val["float"];
    // get@532
    __o = $Data.constant.byId.get("RecyclingPatchProba");
    var RecyclingPatchProba_val = __o["val"];
    $Const.RecyclingPatchProba = RecyclingPatchProba_val["float"];
    // get@532
    __o = $Data.constant.byId.get("RecyclingPriceFactor");
    var RecyclingPriceFactor_val = __o["val"];
    $Const.RecyclingPriceFactor = RecyclingPriceFactor_val["float"];
    // get@532
    __o = $Data.constant.byId.get("MarketMinPriceFactor");
    var MarketMinPriceFactor_val = __o["val"];
    $Const.MarketMinPriceFactor = MarketMinPriceFactor_val["float"];
    // get@532
    __o = $Data.constant.byId.get("MarketBuyTaxPercent");
    var MarketBuyTaxPercent_val = __o["val"];
    $Const.MarketBuyTaxPercent = MarketBuyTaxPercent_val["float"];
    // get@532
    __o = $Data.constant.byId.get("MarketSellTaxFixed");
    var MarketSellTaxFixed_val = __o["val"];
    $Const.MarketSellTaxFixed = MarketSellTaxFixed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("MarketSellTaxVariable");
    var MarketSellTaxVariable_val = __o["val"];
    $Const.MarketSellTaxVariable = MarketSellTaxVariable_val["float"];
    // get@532
    __o = $Data.constant.byId.get("MarketSellTaxPower");
    var MarketSellTaxPower_val = __o["val"];
    $Const.MarketSellTaxPower = MarketSellTaxPower_val["float"];
    // get@532
    __o = $Data.constant.byId.get("MarkerOrderTimeoutDays");
    var MarkerOrderTimeoutDays_val = __o["val"];
    $Const.MarkerOrderTimeoutDays = MarkerOrderTimeoutDays_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FTOilPerBottle");
    var FTOilPerBottle_val = __o["val"];
    $Const.FTOilPerBottle = FTOilPerBottle_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ContractsDrawnPerLevel");
    var ContractsDrawnPerLevel_val = __o["val"];
    $Const.ContractsDrawnPerLevel = ContractsDrawnPerLevel_val["int"];
    // get@532
    __o = $Data.constant.byId.get("ContractLevelBaseXP");
    var ContractLevelBaseXP_val = __o["val"];
    $Const.ContractLevelBaseXP = ContractLevelBaseXP_val["int"];
    // get@532
    __o = $Data.constant.byId.get("ContractXPPerLevel");
    var ContractXPPerLevel_val = __o["val"];
    $Const.ContractXPPerLevel = ContractXPPerLevel_val["int"];
    // get@532
    __o = $Data.constant.byId.get("ContractXPPer1000G");
    var ContractXPPer1000G_val = __o["val"];
    $Const.ContractXPPer1000G = ContractXPPer1000G_val["int"];
    // get@532
    __o = $Data.constant.byId.get("ContratXPDiminish");
    var ContratXPDiminish_val = __o["val"];
    $Const.ContratXPDiminish = ContratXPDiminish_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ContratXPBonus");
    var ContratXPBonus_val = __o["val"];
    $Const.ContratXPBonus = ContratXPBonus_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ContractXPCompetitiveFactor");
    var ContractXPCompetitiveFactor_val = __o["val"];
    $Const.ContractXPCompetitiveFactor = ContractXPCompetitiveFactor_val["float"];
    // get@532
    __o = $Data.constant.byId.get("MaxNXTStock");
    var MaxNXTStock_val = __o["val"];
    $Const.MaxNXTStock = MaxNXTStock_val["int"];
    // get@532
    __o = $Data.constant.byId.get("NXTGainLevelBase");
    var NXTGainLevelBase_val = __o["val"];
    $Const.NXTGainLevelBase = NXTGainLevelBase_val["int"];
    // get@532
    __o = $Data.constant.byId.get("NXTGainLevelIncrease");
    var NXTGainLevelIncrease_val = __o["val"];
    $Const.NXTGainLevelIncrease = NXTGainLevelIncrease_val["int"];
    // get@532
    __o = $Data.constant.byId.get("RankingMinReput");
    var RankingMinReput_val = __o["val"];
    $Const.RankingMinReput = RankingMinReput_val["int"];
    // get@532
    __o = $Data.constant.byId.get("RankingResultPerPage");
    var RankingResultPerPage_val = __o["val"];
    $Const.RankingResultPerPage = RankingResultPerPage_val["int"];
    // get@532
    __o = $Data.constant.byId.get("DockingShipBaseZ");
    var DockingShipBaseZ_val = __o["val"];
    $Const.DockingShipBaseZ = DockingShipBaseZ_val["float"];
    // get@532
    __o = $Data.constant.byId.get("DockingParkingSpeed");
    var DockingParkingSpeed_val = __o["val"];
    $Const.DockingParkingSpeed = DockingParkingSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("DockingApproachSpeed");
    var DockingApproachSpeed_val = __o["val"];
    $Const.DockingApproachSpeed = DockingApproachSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("DockingSlowdownSpeed");
    var DockingSlowdownSpeed_val = __o["val"];
    $Const.DockingSlowdownSpeed = DockingSlowdownSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("DockingCorridorSpeed");
    var DockingCorridorSpeed_val = __o["val"];
    $Const.DockingCorridorSpeed = DockingCorridorSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("DockingFinalDistance");
    var DockingFinalDistance_val = __o["val"];
    $Const.DockingFinalDistance = DockingFinalDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("DockingSlowdownDistance");
    var DockingSlowdownDistance_val = __o["val"];
    $Const.DockingSlowdownDistance = DockingSlowdownDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("DockingPadApproachSpeed");
    var DockingPadApproachSpeed_val = __o["val"];
    $Const.DockingPadApproachSpeed = DockingPadApproachSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("DockingPadDownSpeed");
    var DockingPadDownSpeed_val = __o["val"];
    $Const.DockingPadDownSpeed = DockingPadDownSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("DockingPadZPathAnchor");
    var DockingPadZPathAnchor_val = __o["val"];
    $Const.DockingPadZPathAnchor = DockingPadZPathAnchor_val["float"];
    // get@532
    __o = $Data.constant.byId.get("UndockBackwardDistance");
    var UndockBackwardDistance_val = __o["val"];
    $Const.UndockBackwardDistance = UndockBackwardDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("UndockBackwardSpeed");
    var UndockBackwardSpeed_val = __o["val"];
    $Const.UndockBackwardSpeed = UndockBackwardSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("UndockRotateDistance");
    var UndockRotateDistance_val = __o["val"];
    $Const.UndockRotateDistance = UndockRotateDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("UndockRotateSpeed");
    var UndockRotateSpeed_val = __o["val"];
    $Const.UndockRotateSpeed = UndockRotateSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("UndockFullSpeed");
    var UndockFullSpeed_val = __o["val"];
    $Const.UndockFullSpeed = UndockFullSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ElevatorMaxSpeed");
    var ElevatorMaxSpeed_val = __o["val"];
    $Const.ElevatorMaxSpeed = ElevatorMaxSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ElevatorAccelerate");
    var ElevatorAccelerate_val = __o["val"];
    $Const.ElevatorAccelerate = ElevatorAccelerate_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ElevatorDeceleratePower");
    var ElevatorDeceleratePower_val = __o["val"];
    $Const.ElevatorDeceleratePower = ElevatorDeceleratePower_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ElevatorDuration");
    var ElevatorDuration_val = __o["val"];
    $Const.ElevatorDuration = ElevatorDuration_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ElevatorDoorSpeed");
    var ElevatorDoorSpeed_val = __o["val"];
    $Const.ElevatorDoorSpeed = ElevatorDoorSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PlanetPseudoGravity");
    var PlanetPseudoGravity_val = __o["val"];
    $Const.PlanetPseudoGravity = PlanetPseudoGravity_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PlanetLowGravityAmount");
    var PlanetLowGravityAmount_val = __o["val"];
    $Const.PlanetLowGravityAmount = PlanetLowGravityAmount_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PlanetJetpackPower");
    var PlanetJetpackPower_val = __o["val"];
    $Const.PlanetJetpackPower = PlanetJetpackPower_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PlanetJumpPower");
    var PlanetJumpPower_val = __o["val"];
    $Const.PlanetJumpPower = PlanetJumpPower_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FallingTerminalSpeed");
    var FallingTerminalSpeed_val = __o["val"];
    $Const.FallingTerminalSpeed = FallingTerminalSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CameraRotationTurn");
    var CameraRotationTurn_val = __o["val"];
    $Const.CameraRotationTurn = CameraRotationTurn_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CameraRotationTilt");
    var CameraRotationTilt_val = __o["val"];
    $Const.CameraRotationTilt = CameraRotationTilt_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CameraRotationLag");
    var CameraRotationLag_val = __o["val"];
    $Const.CameraRotationLag = CameraRotationLag_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CameraRotationMaxTilt");
    var CameraRotationMaxTilt_val = __o["val"];
    $Const.CameraRotationMaxTilt = CameraRotationMaxTilt_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CameraConstrainedTurn");
    var CameraConstrainedTurn_val = __o["val"];
    $Const.CameraConstrainedTurn = CameraConstrainedTurn_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CameraConstrainedTilt");
    var CameraConstrainedTilt_val = __o["val"];
    $Const.CameraConstrainedTilt = CameraConstrainedTilt_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CameraRotationMaxTiltOrbit");
    var CameraRotationMaxTiltOrbit_val = __o["val"];
    $Const.CameraRotationMaxTiltOrbit = CameraRotationMaxTiltOrbit_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CameraRotationMinTilt");
    var CameraRotationMinTilt_val = __o["val"];
    $Const.CameraRotationMinTilt = CameraRotationMinTilt_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CameraAdjustDirectionLag");
    var CameraAdjustDirectionLag_val = __o["val"];
    $Const.CameraAdjustDirectionLag = CameraAdjustDirectionLag_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CameraRecalForwardSpeed");
    var CameraRecalForwardSpeed_val = __o["val"];
    $Const.CameraRecalForwardSpeed = CameraRecalForwardSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CameraTargetRecalMove");
    var CameraTargetRecalMove_val = __o["val"];
    $Const.CameraTargetRecalMove = CameraTargetRecalMove_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CameraZoomFactor");
    var CameraZoomFactor_val = __o["val"];
    $Const.CameraZoomFactor = CameraZoomFactor_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CameraZoomMin");
    var CameraZoomMin_val = __o["val"];
    $Const.CameraZoomMin = CameraZoomMin_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CameraDefaultZoom");
    var CameraDefaultZoom_val = __o["val"];
    $Const.CameraDefaultZoom = CameraDefaultZoom_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CameraZoomMax");
    var CameraZoomMax_val = __o["val"];
    $Const.CameraZoomMax = CameraZoomMax_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CameraZoomLag");
    var CameraZoomLag_val = __o["val"];
    $Const.CameraZoomLag = CameraZoomLag_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CameraBoostLag");
    var CameraBoostLag_val = __o["val"];
    $Const.CameraBoostLag = CameraBoostLag_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CameraFov");
    var CameraFov_val = __o["val"];
    $Const.CameraFov = CameraFov_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CameraFovAdjustZoom");
    var CameraFovAdjustZoom_val = __o["val"];
    $Const.CameraFovAdjustZoom = CameraFovAdjustZoom_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CameraFovAdjustBoost");
    var CameraFovAdjustBoost_val = __o["val"];
    $Const.CameraFovAdjustBoost = CameraFovAdjustBoost_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CameraNear");
    var CameraNear_val = __o["val"];
    $Const.CameraNear = CameraNear_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CameraFar");
    var CameraFar_val = __o["val"];
    $Const.CameraFar = CameraFar_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CockpitCameraNear");
    var CockpitCameraNear_val = __o["val"];
    $Const.CockpitCameraNear = CockpitCameraNear_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CockpitCameraRotationLag");
    var CockpitCameraRotationLag_val = __o["val"];
    $Const.CockpitCameraRotationLag = CockpitCameraRotationLag_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CockpitCameraMaxTurn");
    var CockpitCameraMaxTurn_val = __o["val"];
    $Const.CockpitCameraMaxTurn = CockpitCameraMaxTurn_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CockpitCameraTilt");
    var CockpitCameraTilt_val = __o["val"];
    $Const.CockpitCameraTilt = CockpitCameraTilt_val["range"];
    // get@532
    __o = $Data.constant.byId.get("CockpitCameraDragReleaseLag");
    var CockpitCameraDragReleaseLag_val = __o["val"];
    $Const.CockpitCameraDragReleaseLag = CockpitCameraDragReleaseLag_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CockpitCameraTransitionDuration");
    var CockpitCameraTransitionDuration_val = __o["val"];
    $Const.CockpitCameraTransitionDuration = CockpitCameraTransitionDuration_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CockpitViewToggleThreshold");
    var CockpitViewToggleThreshold_val = __o["val"];
    $Const.CockpitViewToggleThreshold = CockpitViewToggleThreshold_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CameraFrontAngleScale");
    var CameraFrontAngleScale_val = __o["val"];
    $Const.CameraFrontAngleScale = CameraFrontAngleScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CameraBackAngleScale");
    var CameraBackAngleScale_val = __o["val"];
    $Const.CameraBackAngleScale = CameraBackAngleScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CameraFlyOffsetZ");
    var CameraFlyOffsetZ_val = __o["val"];
    $Const.CameraFlyOffsetZ = CameraFlyOffsetZ_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CameraOrbitRotationY");
    var CameraOrbitRotationY_val = __o["val"];
    $Const.CameraOrbitRotationY = CameraOrbitRotationY_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CameraOrbitTransitionDuration");
    var CameraOrbitTransitionDuration_val = __o["val"];
    $Const.CameraOrbitTransitionDuration = CameraOrbitTransitionDuration_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CameraOrbitZoomTransitionSpeed");
    var CameraOrbitZoomTransitionSpeed_val = __o["val"];
    $Const.CameraOrbitZoomTransitionSpeed = CameraOrbitZoomTransitionSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CameraOrbitZoomMin");
    var CameraOrbitZoomMin_val = __o["val"];
    $Const.CameraOrbitZoomMin = CameraOrbitZoomMin_val["float"];
    // get@532
    __o = $Data.constant.byId.get("DeathCamRotationSpeed");
    var DeathCamRotationSpeed_val = __o["val"];
    $Const.DeathCamRotationSpeed = DeathCamRotationSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CameraElasticity");
    var CameraElasticity_val = __o["val"];
    $Const.CameraElasticity = CameraElasticity_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CameraMaxBackwardElasticityOffset");
    var CameraMaxBackwardElasticityOffset_val = __o["val"];
    $Const.CameraMaxBackwardElasticityOffset = CameraMaxBackwardElasticityOffset_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CameraTiltOffsetSpeed");
    var CameraTiltOffsetSpeed_val = __o["val"];
    $Const.CameraTiltOffsetSpeed = CameraTiltOffsetSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CameraTiltOffsetX");
    var CameraTiltOffsetX_val = __o["val"];
    $Const.CameraTiltOffsetX = CameraTiltOffsetX_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CameraTiltOffsetY");
    var CameraTiltOffsetY_val = __o["val"];
    $Const.CameraTiltOffsetY = CameraTiltOffsetY_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FixedCameraTransitionLag");
    var FixedCameraTransitionLag_val = __o["val"];
    $Const.FixedCameraTransitionLag = FixedCameraTransitionLag_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FixedCameraTransitionLag_Death");
    var FixedCameraTransitionLag_Death_val = __o["val"];
    $Const.FixedCameraTransitionLag_Death = FixedCameraTransitionLag_Death_val["float"];
    // get@532
    __o = $Data.constant.byId.get("MaxHorizonStickiness");
    var MaxHorizonStickiness_val = __o["val"];
    $Const.MaxHorizonStickiness = MaxHorizonStickiness_val["float"];
    // get@532
    __o = $Data.constant.byId.get("MaxPitchForHorizonStickiness");
    var MaxPitchForHorizonStickiness_val = __o["val"];
    $Const.MaxPitchForHorizonStickiness = MaxPitchForHorizonStickiness_val["float"];
    // get@532
    __o = $Data.constant.byId.get("MinPitchForHorizonStickiness");
    var MinPitchForHorizonStickiness_val = __o["val"];
    $Const.MinPitchForHorizonStickiness = MinPitchForHorizonStickiness_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaRunSpeed");
    var PersonaRunSpeed_val = __o["val"];
    $Const.PersonaRunSpeed = PersonaRunSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaWalkSpeed");
    var PersonaWalkSpeed_val = __o["val"];
    $Const.PersonaWalkSpeed = PersonaWalkSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaCrouchSpeed");
    var PersonaCrouchSpeed_val = __o["val"];
    $Const.PersonaCrouchSpeed = PersonaCrouchSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaWalkAnimSpeed");
    var PersonaWalkAnimSpeed_val = __o["val"];
    $Const.PersonaWalkAnimSpeed = PersonaWalkAnimSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaRunAnimSpeed");
    var PersonaRunAnimSpeed_val = __o["val"];
    $Const.PersonaRunAnimSpeed = PersonaRunAnimSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaMoveSpeedAdjust");
    var PersonaMoveSpeedAdjust_val = __o["val"];
    $Const.PersonaMoveSpeedAdjust = PersonaMoveSpeedAdjust_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaStopSpeedAdjust");
    var PersonaStopSpeedAdjust_val = __o["val"];
    $Const.PersonaStopSpeedAdjust = PersonaStopSpeedAdjust_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaFallSpeedAdjust");
    var PersonaFallSpeedAdjust_val = __o["val"];
    $Const.PersonaFallSpeedAdjust = PersonaFallSpeedAdjust_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaRotationSpeed");
    var PersonaRotationSpeed_val = __o["val"];
    $Const.PersonaRotationSpeed = PersonaRotationSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaRotationZSpeed");
    var PersonaRotationZSpeed_val = __o["val"];
    $Const.PersonaRotationZSpeed = PersonaRotationZSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaZoomSpeed");
    var PersonaZoomSpeed_val = __o["val"];
    $Const.PersonaZoomSpeed = PersonaZoomSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaTransitionZoomSpeed");
    var PersonaTransitionZoomSpeed_val = __o["val"];
    $Const.PersonaTransitionZoomSpeed = PersonaTransitionZoomSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaTransitionZoomTarget");
    var PersonaTransitionZoomTarget_val = __o["val"];
    $Const.PersonaTransitionZoomTarget = PersonaTransitionZoomTarget_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonadDeadTransitionZoomTarget");
    var PersonadDeadTransitionZoomTarget_val = __o["val"];
    $Const.PersonadDeadTransitionZoomTarget = PersonadDeadTransitionZoomTarget_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaRotationZMin");
    var PersonaRotationZMin_val = __o["val"];
    $Const.PersonaRotationZMin = PersonaRotationZMin_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaRotationZMax");
    var PersonaRotationZMax_val = __o["val"];
    $Const.PersonaRotationZMax = PersonaRotationZMax_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaRotationZLag");
    var PersonaRotationZLag_val = __o["val"];
    $Const.PersonaRotationZLag = PersonaRotationZLag_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaCrouchCamAdjust");
    var PersonaCrouchCamAdjust_val = __o["val"];
    $Const.PersonaCrouchCamAdjust = PersonaCrouchCamAdjust_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaCrouchAttemptCamMagnitude");
    var PersonaCrouchAttemptCamMagnitude_val = __o["val"];
    $Const.PersonaCrouchAttemptCamMagnitude = PersonaCrouchAttemptCamMagnitude_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaInteractDistance");
    var PersonaInteractDistance_val = __o["val"];
    $Const.PersonaInteractDistance = PersonaInteractDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("InteractPhysicsRayHitDistanceMargin");
    var InteractPhysicsRayHitDistanceMargin_val = __o["val"];
    $Const.InteractPhysicsRayHitDistanceMargin = InteractPhysicsRayHitDistanceMargin_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaNpcTalkDistance");
    var PersonaNpcTalkDistance_val = __o["val"];
    $Const.PersonaNpcTalkDistance = PersonaNpcTalkDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaConnectorPlacementStartDistance");
    var PersonaConnectorPlacementStartDistance_val = __o["val"];
    $Const.PersonaConnectorPlacementStartDistance = PersonaConnectorPlacementStartDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaShipBoardDistance");
    var PersonaShipBoardDistance_val = __o["val"];
    $Const.PersonaShipBoardDistance = PersonaShipBoardDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaShipBoardDistancePlanet");
    var PersonaShipBoardDistancePlanet_val = __o["val"];
    $Const.PersonaShipBoardDistancePlanet = PersonaShipBoardDistancePlanet_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaResourceCollectDistance");
    var PersonaResourceCollectDistance_val = __o["val"];
    $Const.PersonaResourceCollectDistance = PersonaResourceCollectDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaBaseBuildingInteractDistance");
    var PersonaBaseBuildingInteractDistance_val = __o["val"];
    $Const.PersonaBaseBuildingInteractDistance = PersonaBaseBuildingInteractDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaMaxStepHeight");
    var PersonaMaxStepHeight_val = __o["val"];
    $Const.PersonaMaxStepHeight = PersonaMaxStepHeight_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaMaxFallHeight");
    var PersonaMaxFallHeight_val = __o["val"];
    $Const.PersonaMaxFallHeight = PersonaMaxFallHeight_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaSlopeThreshold");
    var PersonaSlopeThreshold_val = __o["val"];
    $Const.PersonaSlopeThreshold = PersonaSlopeThreshold_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaStairsThreshold");
    var PersonaStairsThreshold_val = __o["val"];
    $Const.PersonaStairsThreshold = PersonaStairsThreshold_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaFallingThreshold");
    var PersonaFallingThreshold_val = __o["val"];
    $Const.PersonaFallingThreshold = PersonaFallingThreshold_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaFallingFromJumpThreshold");
    var PersonaFallingFromJumpThreshold_val = __o["val"];
    $Const.PersonaFallingFromJumpThreshold = PersonaFallingFromJumpThreshold_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaCollisionMinimumDepth");
    var PersonaCollisionMinimumDepth_val = __o["val"];
    $Const.PersonaCollisionMinimumDepth = PersonaCollisionMinimumDepth_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaCollisionMaxSteps");
    var PersonaCollisionMaxSteps_val = __o["val"];
    $Const.PersonaCollisionMaxSteps = PersonaCollisionMaxSteps_val["int"];
    // get@532
    __o = $Data.constant.byId.get("PersonaSkillDefaultInteractDistance");
    var PersonaSkillDefaultInteractDistance_val = __o["val"];
    $Const.PersonaSkillDefaultInteractDistance = PersonaSkillDefaultInteractDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaSkillDismantleInteractDistance");
    var PersonaSkillDismantleInteractDistance_val = __o["val"];
    $Const.PersonaSkillDismantleInteractDistance = PersonaSkillDismantleInteractDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaSkillDroneRouteSetupInteractDistance");
    var PersonaSkillDroneRouteSetupInteractDistance_val = __o["val"];
    $Const.PersonaSkillDroneRouteSetupInteractDistance = PersonaSkillDroneRouteSetupInteractDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("LadderClimbSpeed");
    var LadderClimbSpeed_val = __o["val"];
    $Const.LadderClimbSpeed = LadderClimbSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("LadderJumpPower");
    var LadderJumpPower_val = __o["val"];
    $Const.LadderJumpPower = LadderJumpPower_val["float"];
    // get@532
    __o = $Data.constant.byId.get("LadderUpDownMarginAngle");
    var LadderUpDownMarginAngle_val = __o["val"];
    $Const.LadderUpDownMarginAngle = LadderUpDownMarginAngle_val["float"];
    // get@532
    __o = $Data.constant.byId.get("LadderCenterAlignSpeed");
    var LadderCenterAlignSpeed_val = __o["val"];
    $Const.LadderCenterAlignSpeed = LadderCenterAlignSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("LadderYawAlignSpeed");
    var LadderYawAlignSpeed_val = __o["val"];
    $Const.LadderYawAlignSpeed = LadderYawAlignSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("LadderMaxYaw");
    var LadderMaxYaw_val = __o["val"];
    $Const.LadderMaxYaw = LadderMaxYaw_val["float"];
    // get@532
    __o = $Data.constant.byId.get("LadderMaxPitch");
    var LadderMaxPitch_val = __o["val"];
    $Const.LadderMaxPitch = LadderMaxPitch_val["float"];
    // get@532
    __o = $Data.constant.byId.get("LadderEntryMinAngle");
    var LadderEntryMinAngle_val = __o["val"];
    $Const.LadderEntryMinAngle = LadderEntryMinAngle_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaLadderClimbAnimSpeed");
    var PersonaLadderClimbAnimSpeed_val = __o["val"];
    $Const.PersonaLadderClimbAnimSpeed = PersonaLadderClimbAnimSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaCrouchAttemptTime");
    var PersonaCrouchAttemptTime_val = __o["val"];
    $Const.PersonaCrouchAttemptTime = PersonaCrouchAttemptTime_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaLocomotionWalkingThreshold");
    var PersonaLocomotionWalkingThreshold_val = __o["val"];
    $Const.PersonaLocomotionWalkingThreshold = PersonaLocomotionWalkingThreshold_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PersonaLocomotionMoveSpeedCutoff");
    var PersonaLocomotionMoveSpeedCutoff_val = __o["val"];
    $Const.PersonaLocomotionMoveSpeedCutoff = PersonaLocomotionMoveSpeedCutoff_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipControlTargetDeadZone");
    var ShipControlTargetDeadZone_val = __o["val"];
    $Const.ShipControlTargetDeadZone = ShipControlTargetDeadZone_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipControlTargetSnapZone");
    var ShipControlTargetSnapZone_val = __o["val"];
    $Const.ShipControlTargetSnapZone = ShipControlTargetSnapZone_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipControlTargetSnapAmount");
    var ShipControlTargetSnapAmount_val = __o["val"];
    $Const.ShipControlTargetSnapAmount = ShipControlTargetSnapAmount_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipControlTargetHudMaxDist");
    var ShipControlTargetHudMaxDist_val = __o["val"];
    $Const.ShipControlTargetHudMaxDist = ShipControlTargetHudMaxDist_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipControlTargetHudLag");
    var ShipControlTargetHudLag_val = __o["val"];
    $Const.ShipControlTargetHudLag = ShipControlTargetHudLag_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipControlTargetHudDrag");
    var ShipControlTargetHudDrag_val = __o["val"];
    $Const.ShipControlTargetHudDrag = ShipControlTargetHudDrag_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipControlTargetRecalDrag");
    var ShipControlTargetRecalDrag_val = __o["val"];
    $Const.ShipControlTargetRecalDrag = ShipControlTargetRecalDrag_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipControlTargetHudSpeed");
    var ShipControlTargetHudSpeed_val = __o["val"];
    $Const.ShipControlTargetHudSpeed = ShipControlTargetHudSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipControlTargetPointFadeSpeed");
    var ShipControlTargetPointFadeSpeed_val = __o["val"];
    $Const.ShipControlTargetPointFadeSpeed = ShipControlTargetPointFadeSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipControlMovementCap");
    var ShipControlMovementCap_val = __o["val"];
    $Const.ShipControlMovementCap = ShipControlMovementCap_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipControlTiltAmountX");
    var ShipControlTiltAmountX_val = __o["val"];
    $Const.ShipControlTiltAmountX = ShipControlTiltAmountX_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipControlTiltAmountY");
    var ShipControlTiltAmountY_val = __o["val"];
    $Const.ShipControlTiltAmountY = ShipControlTiltAmountY_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipControlTiltDelay");
    var ShipControlTiltDelay_val = __o["val"];
    $Const.ShipControlTiltDelay = ShipControlTiltDelay_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CockpitControlTiltAmountX");
    var CockpitControlTiltAmountX_val = __o["val"];
    $Const.CockpitControlTiltAmountX = CockpitControlTiltAmountX_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CockpitControlTiltAmountY");
    var CockpitControlTiltAmountY_val = __o["val"];
    $Const.CockpitControlTiltAmountY = CockpitControlTiltAmountY_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipSpaceDustSpeedFadeInStart");
    var ShipSpaceDustSpeedFadeInStart_val = __o["val"];
    $Const.ShipSpaceDustSpeedFadeInStart = ShipSpaceDustSpeedFadeInStart_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipSpaceDustSpeedFadeInEnd");
    var ShipSpaceDustSpeedFadeInEnd_val = __o["val"];
    $Const.ShipSpaceDustSpeedFadeInEnd = ShipSpaceDustSpeedFadeInEnd_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipSpaceDustSpeedRatio");
    var ShipSpaceDustSpeedRatio_val = __o["val"];
    $Const.ShipSpaceDustSpeedRatio = ShipSpaceDustSpeedRatio_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipSpaceDustSpawnDistRatio");
    var ShipSpaceDustSpawnDistRatio_val = __o["val"];
    $Const.ShipSpaceDustSpawnDistRatio = ShipSpaceDustSpawnDistRatio_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipSpaceDustEmitRate");
    var ShipSpaceDustEmitRate_val = __o["val"];
    $Const.ShipSpaceDustEmitRate = ShipSpaceDustEmitRate_val["curve"];
    // get@532
    __o = $Data.constant.byId.get("ShipEngineStartThreshold");
    var ShipEngineStartThreshold_val = __o["val"];
    $Const.ShipEngineStartThreshold = ShipEngineStartThreshold_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipMaxThrust");
    var ShipMaxThrust_val = __o["val"];
    $Const.ShipMaxThrust = ShipMaxThrust_val["range"];
    // get@532
    __o = $Data.constant.byId.get("ShipAddMaxThrustAmount");
    var ShipAddMaxThrustAmount_val = __o["val"];
    $Const.ShipAddMaxThrustAmount = ShipAddMaxThrustAmount_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipAutoBoostDelay");
    var ShipAutoBoostDelay_val = __o["val"];
    $Const.ShipAutoBoostDelay = ShipAutoBoostDelay_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipAutoMineDelay");
    var ShipAutoMineDelay_val = __o["val"];
    $Const.ShipAutoMineDelay = ShipAutoMineDelay_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipOrientTurn");
    var ShipOrientTurn_val = __o["val"];
    $Const.ShipOrientTurn = ShipOrientTurn_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipOrientTilt");
    var ShipOrientTilt_val = __o["val"];
    $Const.ShipOrientTilt = ShipOrientTilt_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipOrientUpForceSpace");
    var ShipOrientUpForceSpace_val = __o["val"];
    $Const.ShipOrientUpForceSpace = ShipOrientUpForceSpace_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipFollowPathMaxRollInDegrees");
    var ShipFollowPathMaxRollInDegrees_val = __o["val"];
    $Const.ShipFollowPathMaxRollInDegrees = ShipFollowPathMaxRollInDegrees_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipFollowPathMaxPitchInDegrees");
    var ShipFollowPathMaxPitchInDegrees_val = __o["val"];
    $Const.ShipFollowPathMaxPitchInDegrees = ShipFollowPathMaxPitchInDegrees_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipOrientUpForceOrbit");
    var ShipOrientUpForceOrbit_val = __o["val"];
    $Const.ShipOrientUpForceOrbit = ShipOrientUpForceOrbit_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipOrientUpSpeed");
    var ShipOrientUpSpeed_val = __o["val"];
    $Const.ShipOrientUpSpeed = ShipOrientUpSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipOrientUpControlThreshold");
    var ShipOrientUpControlThreshold_val = __o["val"];
    $Const.ShipOrientUpControlThreshold = ShipOrientUpControlThreshold_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipOrientSlowDownLimit");
    var ShipOrientSlowDownLimit_val = __o["val"];
    $Const.ShipOrientSlowDownLimit = ShipOrientSlowDownLimit_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipOrientPitchControlAngle");
    var ShipOrientPitchControlAngle_val = __o["val"];
    $Const.ShipOrientPitchControlAngle = ShipOrientPitchControlAngle_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipOrientPitchControlSpeed");
    var ShipOrientPitchControlSpeed_val = __o["val"];
    $Const.ShipOrientPitchControlSpeed = ShipOrientPitchControlSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipDeadZoneStabilizationSpeed");
    var ShipDeadZoneStabilizationSpeed_val = __o["val"];
    $Const.ShipDeadZoneStabilizationSpeed = ShipDeadZoneStabilizationSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipNegativePitchYawControl");
    var ShipNegativePitchYawControl_val = __o["val"];
    $Const.ShipNegativePitchYawControl = ShipNegativePitchYawControl_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipManeuvrabilityScale");
    var ShipManeuvrabilityScale_val = __o["val"];
    $Const.ShipManeuvrabilityScale = ShipManeuvrabilityScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipManeuvrabilityWeightPower");
    var ShipManeuvrabilityWeightPower_val = __o["val"];
    $Const.ShipManeuvrabilityWeightPower = ShipManeuvrabilityWeightPower_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipAutoAlignHorizonThreshold");
    var ShipAutoAlignHorizonThreshold_val = __o["val"];
    $Const.ShipAutoAlignHorizonThreshold = ShipAutoAlignHorizonThreshold_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStartSpeed");
    var ShipStartSpeed_val = __o["val"];
    $Const.ShipStartSpeed = ShipStartSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStopSpeed");
    var ShipStopSpeed_val = __o["val"];
    $Const.ShipStopSpeed = ShipStopSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipAcceleration");
    var ShipAcceleration_val = __o["val"];
    $Const.ShipAcceleration = ShipAcceleration_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipBoostAcceleration");
    var ShipBoostAcceleration_val = __o["val"];
    $Const.ShipBoostAcceleration = ShipBoostAcceleration_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipAccelCurve");
    var ShipAccelCurve_val = __o["val"];
    $Const.ShipAccelCurve = ShipAccelCurve_val["curve"];
    // get@532
    __o = $Data.constant.byId.get("ShipDecelCurve");
    var ShipDecelCurve_val = __o["val"];
    $Const.ShipDecelCurve = ShipDecelCurve_val["curve"];
    // get@532
    __o = $Data.constant.byId.get("ShipDeceleration");
    var ShipDeceleration_val = __o["val"];
    $Const.ShipDeceleration = ShipDeceleration_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipBraking");
    var ShipBraking_val = __o["val"];
    $Const.ShipBraking = ShipBraking_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipBoostGaugeAdjust");
    var ShipBoostGaugeAdjust_val = __o["val"];
    $Const.ShipBoostGaugeAdjust = ShipBoostGaugeAdjust_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipMaxThrustControlLag");
    var ShipMaxThrustControlLag_val = __o["val"];
    $Const.ShipMaxThrustControlLag = ShipMaxThrustControlLag_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipMaxThrustOverweight");
    var ShipMaxThrustOverweight_val = __o["val"];
    $Const.ShipMaxThrustOverweight = ShipMaxThrustOverweight_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipMaxThrustLowPower");
    var ShipMaxThrustLowPower_val = __o["val"];
    $Const.ShipMaxThrustLowPower = ShipMaxThrustLowPower_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipProgressiveSpeedCoeff");
    var ShipProgressiveSpeedCoeff_val = __o["val"];
    $Const.ShipProgressiveSpeedCoeff = ShipProgressiveSpeedCoeff_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipThrustCurve");
    var ShipThrustCurve_val = __o["val"];
    $Const.ShipThrustCurve = ShipThrustCurve_val["curve"];
    // get@532
    __o = $Data.constant.byId.get("ShipThrusterEmissive");
    var ShipThrusterEmissive_val = __o["val"];
    $Const.ShipThrusterEmissive = ShipThrusterEmissive_val["curve"];
    // get@532
    __o = $Data.constant.byId.get("ShipBoostUpCurve");
    var ShipBoostUpCurve_val = __o["val"];
    $Const.ShipBoostUpCurve = ShipBoostUpCurve_val["curve"];
    // get@532
    __o = $Data.constant.byId.get("ShipBoostDownPower");
    var ShipBoostDownPower_val = __o["val"];
    $Const.ShipBoostDownPower = ShipBoostDownPower_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipPlanetMassRay");
    var ShipPlanetMassRay_val = __o["val"];
    $Const.ShipPlanetMassRay = ShipPlanetMassRay_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStationMassInnerRay");
    var ShipStationMassInnerRay_val = __o["val"];
    $Const.ShipStationMassInnerRay = ShipStationMassInnerRay_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStationMassRay");
    var ShipStationMassRay_val = __o["val"];
    $Const.ShipStationMassRay = ShipStationMassRay_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStationSpeedLimit");
    var ShipStationSpeedLimit_val = __o["val"];
    $Const.ShipStationSpeedLimit = ShipStationSpeedLimit_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipBuildingMassInnerRay");
    var ShipBuildingMassInnerRay_val = __o["val"];
    $Const.ShipBuildingMassInnerRay = ShipBuildingMassInnerRay_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipBuildingMassRay");
    var ShipBuildingMassRay_val = __o["val"];
    $Const.ShipBuildingMassRay = ShipBuildingMassRay_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipBuildingSpeedLimit");
    var ShipBuildingSpeedLimit_val = __o["val"];
    $Const.ShipBuildingSpeedLimit = ShipBuildingSpeedLimit_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStrafeXSpeed");
    var ShipStrafeXSpeed_val = __o["val"];
    $Const.ShipStrafeXSpeed = ShipStrafeXSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStrafeZSpeed");
    var ShipStrafeZSpeed_val = __o["val"];
    $Const.ShipStrafeZSpeed = ShipStrafeZSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStrafeSpaceYaw");
    var ShipStrafeSpaceYaw_val = __o["val"];
    $Const.ShipStrafeSpaceYaw = ShipStrafeSpaceYaw_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStrafeSpaceSpeedMult");
    var ShipStrafeSpaceSpeedMult_val = __o["val"];
    $Const.ShipStrafeSpaceSpeedMult = ShipStrafeSpaceSpeedMult_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStrafeXLiquidSpeed");
    var ShipStrafeXLiquidSpeed_val = __o["val"];
    $Const.ShipStrafeXLiquidSpeed = ShipStrafeXLiquidSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStrafeZLiquidSpeed");
    var ShipStrafeZLiquidSpeed_val = __o["val"];
    $Const.ShipStrafeZLiquidSpeed = ShipStrafeZLiquidSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStrafeAccelX");
    var ShipStrafeAccelX_val = __o["val"];
    $Const.ShipStrafeAccelX = ShipStrafeAccelX_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStrafeAccelY");
    var ShipStrafeAccelY_val = __o["val"];
    $Const.ShipStrafeAccelY = ShipStrafeAccelY_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStrafeAccelZ");
    var ShipStrafeAccelZ_val = __o["val"];
    $Const.ShipStrafeAccelZ = ShipStrafeAccelZ_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStrafeLandingAccelZ");
    var ShipStrafeLandingAccelZ_val = __o["val"];
    $Const.ShipStrafeLandingAccelZ = ShipStrafeLandingAccelZ_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStrafeToTiltScale");
    var ShipStrafeToTiltScale_val = __o["val"];
    $Const.ShipStrafeToTiltScale = ShipStrafeToTiltScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStrafeUpAlignSpeed");
    var ShipStrafeUpAlignSpeed_val = __o["val"];
    $Const.ShipStrafeUpAlignSpeed = ShipStrafeUpAlignSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStrafeUpAlignCloseGroundSpeed");
    var ShipStrafeUpAlignCloseGroundSpeed_val = __o["val"];
    $Const.ShipStrafeUpAlignCloseGroundSpeed = ShipStrafeUpAlignCloseGroundSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStrafeUpAlignGroundDistance");
    var ShipStrafeUpAlignGroundDistance_val = __o["val"];
    $Const.ShipStrafeUpAlignGroundDistance = ShipStrafeUpAlignGroundDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStrafeUpAlignMinGroundDistance");
    var ShipStrafeUpAlignMinGroundDistance_val = __o["val"];
    $Const.ShipStrafeUpAlignMinGroundDistance = ShipStrafeUpAlignMinGroundDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStrafeTargetControlGroundDistance");
    var ShipStrafeTargetControlGroundDistance_val = __o["val"];
    $Const.ShipStrafeTargetControlGroundDistance = ShipStrafeTargetControlGroundDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStrafeMinTargetControl");
    var ShipStrafeMinTargetControl_val = __o["val"];
    $Const.ShipStrafeMinTargetControl = ShipStrafeMinTargetControl_val["float"];
    // get@532
    __o = $Data.constant.byId.get("StrafeBrakingStartingGroundDistance");
    var StrafeBrakingStartingGroundDistance_val = __o["val"];
    $Const.StrafeBrakingStartingGroundDistance = StrafeBrakingStartingGroundDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("StrafeBrakingGroundDistancePow");
    var StrafeBrakingGroundDistancePow_val = __o["val"];
    $Const.StrafeBrakingGroundDistancePow = StrafeBrakingGroundDistancePow_val["float"];
    // get@532
    __o = $Data.constant.byId.get("StrafeBrakingGroundDistancePowTakeoff");
    var StrafeBrakingGroundDistancePowTakeoff_val = __o["val"];
    $Const.StrafeBrakingGroundDistancePowTakeoff = StrafeBrakingGroundDistancePowTakeoff_val["float"];
    // get@532
    __o = $Data.constant.byId.get("StrafeMinBraking");
    var StrafeMinBraking_val = __o["val"];
    $Const.StrafeMinBraking = StrafeMinBraking_val["float"];
    // get@532
    __o = $Data.constant.byId.get("GroundDamages");
    var GroundDamages_val = __o["val"];
    $Const.GroundDamages = GroundDamages_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipCollisionThreshold");
    var ShipCollisionThreshold_val = __o["val"];
    $Const.ShipCollisionThreshold = ShipCollisionThreshold_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipBouncePowerThreshold");
    var ShipBouncePowerThreshold_val = __o["val"];
    $Const.ShipBouncePowerThreshold = ShipBouncePowerThreshold_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipBounceThrustRatio");
    var ShipBounceThrustRatio_val = __o["val"];
    $Const.ShipBounceThrustRatio = ShipBounceThrustRatio_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipCollisionForceDuration");
    var ShipCollisionForceDuration_val = __o["val"];
    $Const.ShipCollisionForceDuration = ShipCollisionForceDuration_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipCollisionAccelerationScale");
    var ShipCollisionAccelerationScale_val = __o["val"];
    $Const.ShipCollisionAccelerationScale = ShipCollisionAccelerationScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipCollisionRecoveryTime");
    var ShipCollisionRecoveryTime_val = __o["val"];
    $Const.ShipCollisionRecoveryTime = ShipCollisionRecoveryTime_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipBounceMinVAngle");
    var ShipBounceMinVAngle_val = __o["val"];
    $Const.ShipBounceMinVAngle = ShipBounceMinVAngle_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipBounceMinHAngle");
    var ShipBounceMinHAngle_val = __o["val"];
    $Const.ShipBounceMinHAngle = ShipBounceMinHAngle_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipBounceMaxHAngle");
    var ShipBounceMaxHAngle_val = __o["val"];
    $Const.ShipBounceMaxHAngle = ShipBounceMaxHAngle_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipLock_Orient_CloseRangeScale");
    var ShipLock_Orient_CloseRangeScale_val = __o["val"];
    $Const.ShipLock_Orient_CloseRangeScale = ShipLock_Orient_CloseRangeScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipLock_Orient_MediumRangeScale");
    var ShipLock_Orient_MediumRangeScale_val = __o["val"];
    $Const.ShipLock_Orient_MediumRangeScale = ShipLock_Orient_MediumRangeScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipLock_Range_SpeedScale");
    var ShipLock_Range_SpeedScale_val = __o["val"];
    $Const.ShipLock_Range_SpeedScale = ShipLock_Range_SpeedScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipLock_EngagedReposition_SpeedScale");
    var ShipLock_EngagedReposition_SpeedScale_val = __o["val"];
    $Const.ShipLock_EngagedReposition_SpeedScale = ShipLock_EngagedReposition_SpeedScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipLock_AvoidRange");
    var ShipLock_AvoidRange_val = __o["val"];
    $Const.ShipLock_AvoidRange = ShipLock_AvoidRange_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipLock_AvoidScale");
    var ShipLock_AvoidScale_val = __o["val"];
    $Const.ShipLock_AvoidScale = ShipLock_AvoidScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipLock_SteeringSmooth_Scale");
    var ShipLock_SteeringSmooth_Scale_val = __o["val"];
    $Const.ShipLock_SteeringSmooth_Scale = ShipLock_SteeringSmooth_Scale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipLock_SteeringSmooth_Exponent");
    var ShipLock_SteeringSmooth_Exponent_val = __o["val"];
    $Const.ShipLock_SteeringSmooth_Exponent = ShipLock_SteeringSmooth_Exponent_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipLock_lockImpulse_SpeedScale");
    var ShipLock_lockImpulse_SpeedScale_val = __o["val"];
    $Const.ShipLock_lockImpulse_SpeedScale = ShipLock_lockImpulse_SpeedScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipLock_lockImpulse_DecreasePower");
    var ShipLock_lockImpulse_DecreasePower_val = __o["val"];
    $Const.ShipLock_lockImpulse_DecreasePower = ShipLock_lockImpulse_DecreasePower_val["float"];
    // get@532
    __o = $Data.constant.byId.get("NpcDialogCameraOffsetX");
    var NpcDialogCameraOffsetX_val = __o["val"];
    $Const.NpcDialogCameraOffsetX = NpcDialogCameraOffsetX_val["float"];
    // get@532
    __o = $Data.constant.byId.get("NpcDialogCameraOffsetY");
    var NpcDialogCameraOffsetY_val = __o["val"];
    $Const.NpcDialogCameraOffsetY = NpcDialogCameraOffsetY_val["float"];
    // get@532
    __o = $Data.constant.byId.get("NpcDialogCameraOffsetZ");
    var NpcDialogCameraOffsetZ_val = __o["val"];
    $Const.NpcDialogCameraOffsetZ = NpcDialogCameraOffsetZ_val["float"];
    // get@532
    __o = $Data.constant.byId.get("NpcDialogCameraRoll");
    var NpcDialogCameraRoll_val = __o["val"];
    $Const.NpcDialogCameraRoll = NpcDialogCameraRoll_val["float"];
    // get@532
    __o = $Data.constant.byId.get("NpcDialogCameraPitch");
    var NpcDialogCameraPitch_val = __o["val"];
    $Const.NpcDialogCameraPitch = NpcDialogCameraPitch_val["float"];
    // get@532
    __o = $Data.constant.byId.get("NpcDialogCameraYaw");
    var NpcDialogCameraYaw_val = __o["val"];
    $Const.NpcDialogCameraYaw = NpcDialogCameraYaw_val["float"];
    // get@532
    __o = $Data.constant.byId.get("NpcDialogCameraFov");
    var NpcDialogCameraFov_val = __o["val"];
    $Const.NpcDialogCameraFov = NpcDialogCameraFov_val["float"];
    // get@532
    __o = $Data.constant.byId.get("NpcDialogCameraNear");
    var NpcDialogCameraNear_val = __o["val"];
    $Const.NpcDialogCameraNear = NpcDialogCameraNear_val["float"];
    // get@532
    __o = $Data.constant.byId.get("NpcDialogCameraFar");
    var NpcDialogCameraFar_val = __o["val"];
    $Const.NpcDialogCameraFar = NpcDialogCameraFar_val["float"];
    // get@532
    __o = $Data.constant.byId.get("NpcDialogTurnSpeed");
    var NpcDialogTurnSpeed_val = __o["val"];
    $Const.NpcDialogTurnSpeed = NpcDialogTurnSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("NPCDialogTurnMaxAngle");
    var NPCDialogTurnMaxAngle_val = __o["val"];
    $Const.NPCDialogTurnMaxAngle = NPCDialogTurnMaxAngle_val["float"];
    // get@532
    __o = $Data.constant.byId.get("NPCDialogTurnMinAngle");
    var NPCDialogTurnMinAngle_val = __o["val"];
    $Const.NPCDialogTurnMinAngle = NPCDialogTurnMinAngle_val["float"];
    // get@532
    __o = $Data.constant.byId.get("LipSyncThreshold");
    var LipSyncThreshold_val = __o["val"];
    $Const.LipSyncThreshold = LipSyncThreshold_val["float"];
    // get@532
    __o = $Data.constant.byId.get("LookAt_HeadWeight");
    var LookAt_HeadWeight_val = __o["val"];
    $Const.LookAt_HeadWeight = LookAt_HeadWeight_val["float"];
    // get@532
    __o = $Data.constant.byId.get("LookAt_NeckWeight");
    var LookAt_NeckWeight_val = __o["val"];
    $Const.LookAt_NeckWeight = LookAt_NeckWeight_val["float"];
    // get@532
    __o = $Data.constant.byId.get("LookAt_MaxHorizontalAngle");
    var LookAt_MaxHorizontalAngle_val = __o["val"];
    $Const.LookAt_MaxHorizontalAngle = LookAt_MaxHorizontalAngle_val["float"];
    // get@532
    __o = $Data.constant.byId.get("LookAt_MaxVerticalAngle");
    var LookAt_MaxVerticalAngle_val = __o["val"];
    $Const.LookAt_MaxVerticalAngle = LookAt_MaxVerticalAngle_val["float"];
    // get@532
    __o = $Data.constant.byId.get("LookAt_HorizontalSmooth");
    var LookAt_HorizontalSmooth_val = __o["val"];
    $Const.LookAt_HorizontalSmooth = LookAt_HorizontalSmooth_val["float"];
    // get@532
    __o = $Data.constant.byId.get("LookAt_VerticalSmooth");
    var LookAt_VerticalSmooth_val = __o["val"];
    $Const.LookAt_VerticalSmooth = LookAt_VerticalSmooth_val["float"];
    // get@532
    __o = $Data.constant.byId.get("LookAt_DelayBeforeReset");
    var LookAt_DelayBeforeReset_val = __o["val"];
    $Const.LookAt_DelayBeforeReset = LookAt_DelayBeforeReset_val["float"];
    // get@532
    __o = $Data.constant.byId.get("LookAt_ResetFactor");
    var LookAt_ResetFactor_val = __o["val"];
    $Const.LookAt_ResetFactor = LookAt_ResetFactor_val["float"];
    // get@532
    __o = $Data.constant.byId.get("POIRefSize");
    var POIRefSize_val = __o["val"];
    $Const.POIRefSize = POIRefSize_val["float"];
    // get@532
    __o = $Data.constant.byId.get("POIDarkSidePercent");
    var POIDarkSidePercent_val = __o["val"];
    $Const.POIDarkSidePercent = POIDarkSidePercent_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PlanetReferenceSize");
    var PlanetReferenceSize_val = __o["val"];
    $Const.PlanetReferenceSize = PlanetReferenceSize_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PlanetSizeGalaxyMapVariation");
    var PlanetSizeGalaxyMapVariation_val = __o["val"];
    $Const.PlanetSizeGalaxyMapVariation = PlanetSizeGalaxyMapVariation_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PlanetLowGravityScale");
    var PlanetLowGravityScale_val = __o["val"];
    $Const.PlanetLowGravityScale = PlanetLowGravityScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PlanetGlobalResourceDensityAmount");
    var PlanetGlobalResourceDensityAmount_val = __o["val"];
    $Const.PlanetGlobalResourceDensityAmount = PlanetGlobalResourceDensityAmount_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PlanetDensityPOIScale");
    var PlanetDensityPOIScale_val = __o["val"];
    $Const.PlanetDensityPOIScale = PlanetDensityPOIScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ResGenSlotSize");
    var ResGenSlotSize_val = __o["val"];
    $Const.ResGenSlotSize = ResGenSlotSize_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ResGenSlopeAmount");
    var ResGenSlopeAmount_val = __o["val"];
    $Const.ResGenSlopeAmount = ResGenSlopeAmount_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FlatTerrainResGenSlopeAmount");
    var FlatTerrainResGenSlopeAmount_val = __o["val"];
    $Const.FlatTerrainResGenSlopeAmount = FlatTerrainResGenSlopeAmount_val["float"];
    // get@532
    __o = $Data.constant.byId.get("InstanceLookAroundSize");
    var InstanceLookAroundSize_val = __o["val"];
    $Const.InstanceLookAroundSize = InstanceLookAroundSize_val["float"];
    // get@532
    __o = $Data.constant.byId.get("InstanceFlatRequirements");
    var InstanceFlatRequirements_val = __o["val"];
    $Const.InstanceFlatRequirements = InstanceFlatRequirements_val["float"];
    // get@532
    __o = $Data.constant.byId.get("AsteroidCount");
    var AsteroidCount_val = __o["val"];
    $Const.AsteroidCount = AsteroidCount_val["int"];
    // get@532
    __o = $Data.constant.byId.get("ConnectorMaxRange");
    var ConnectorMaxRange_val = __o["val"];
    $Const.ConnectorMaxRange = ConnectorMaxRange_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ConnectorInteractiveOffsetFromPoint");
    var ConnectorInteractiveOffsetFromPoint_val = __o["val"];
    $Const.ConnectorInteractiveOffsetFromPoint = ConnectorInteractiveOffsetFromPoint_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ConnectorInteractiveLength");
    var ConnectorInteractiveLength_val = __o["val"];
    $Const.ConnectorInteractiveLength = ConnectorInteractiveLength_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ConnectorInteractiveRadius");
    var ConnectorInteractiveRadius_val = __o["val"];
    $Const.ConnectorInteractiveRadius = ConnectorInteractiveRadius_val["float"];
    // get@532
    __o = $Data.constant.byId.get("BuildingPlacementCellsize");
    var BuildingPlacementCellsize_val = __o["val"];
    $Const.BuildingPlacementCellsize = BuildingPlacementCellsize_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ExtractorDeploymentSnappingRadius");
    var ExtractorDeploymentSnappingRadius_val = __o["val"];
    $Const.ExtractorDeploymentSnappingRadius = ExtractorDeploymentSnappingRadius_val["float"];
    // get@532
    __o = $Data.constant.byId.get("DeployBuildingRotateSpeed");
    var DeployBuildingRotateSpeed_val = __o["val"];
    $Const.DeployBuildingRotateSpeed = DeployBuildingRotateSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CapsuleLifeTime");
    var CapsuleLifeTime_val = __o["val"];
    $Const.CapsuleLifeTime = CapsuleLifeTime_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CapsuleOtherPlayersDistance");
    var CapsuleOtherPlayersDistance_val = __o["val"];
    $Const.CapsuleOtherPlayersDistance = CapsuleOtherPlayersDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ControlBaseOtherPlayersDistance");
    var ControlBaseOtherPlayersDistance_val = __o["val"];
    $Const.ControlBaseOtherPlayersDistance = ControlBaseOtherPlayersDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ControlBaseHudMinDistance");
    var ControlBaseHudMinDistance_val = __o["val"];
    $Const.ControlBaseHudMinDistance = ControlBaseHudMinDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("AbandonedBaseRadarDistance");
    var AbandonedBaseRadarDistance_val = __o["val"];
    $Const.AbandonedBaseRadarDistance = AbandonedBaseRadarDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PathwayPointInteractDistanceInSpace");
    var PathwayPointInteractDistanceInSpace_val = __o["val"];
    $Const.PathwayPointInteractDistanceInSpace = PathwayPointInteractDistanceInSpace_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PathwayPointInteractDistanceInOrbit");
    var PathwayPointInteractDistanceInOrbit_val = __o["val"];
    $Const.PathwayPointInteractDistanceInOrbit = PathwayPointInteractDistanceInOrbit_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PathwayDeployDistance");
    var PathwayDeployDistance_val = __o["val"];
    $Const.PathwayDeployDistance = PathwayDeployDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CapsuleDropOffsetDistance");
    var CapsuleDropOffsetDistance_val = __o["val"];
    $Const.CapsuleDropOffsetDistance = CapsuleDropOffsetDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ConnectedBuildingHUDDistance");
    var ConnectedBuildingHUDDistance_val = __o["val"];
    $Const.ConnectedBuildingHUDDistance = ConnectedBuildingHUDDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CapsuleDropOffsetServerDistance");
    var CapsuleDropOffsetServerDistance_val = __o["val"];
    $Const.CapsuleDropOffsetServerDistance = CapsuleDropOffsetServerDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CapsuleReuseRadius");
    var CapsuleReuseRadius_val = __o["val"];
    $Const.CapsuleReuseRadius = CapsuleReuseRadius_val["float"];
    // get@532
    __o = $Data.constant.byId.get("BuildingConstructionOffset");
    var BuildingConstructionOffset_val = __o["val"];
    $Const.BuildingConstructionOffset = BuildingConstructionOffset_val["float"];
    // get@532
    __o = $Data.constant.byId.get("BuildingMinSpaceBetween");
    var BuildingMinSpaceBetween_val = __o["val"];
    $Const.BuildingMinSpaceBetween = BuildingMinSpaceBetween_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FoundationWidth");
    var FoundationWidth_val = __o["val"];
    $Const.FoundationWidth = FoundationWidth_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FoundationHeightSnap");
    var FoundationHeightSnap_val = __o["val"];
    $Const.FoundationHeightSnap = FoundationHeightSnap_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FoundationMargin");
    var FoundationMargin_val = __o["val"];
    $Const.FoundationMargin = FoundationMargin_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FoundationDefaultHeightRatio");
    var FoundationDefaultHeightRatio_val = __o["val"];
    $Const.FoundationDefaultHeightRatio = FoundationDefaultHeightRatio_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FoundationFirstBuildingHeightStepBias");
    var FoundationFirstBuildingHeightStepBias_val = __o["val"];
    $Const.FoundationFirstBuildingHeightStepBias = FoundationFirstBuildingHeightStepBias_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FoundationMaxStairSteps");
    var FoundationMaxStairSteps_val = __o["val"];
    $Const.FoundationMaxStairSteps = FoundationMaxStairSteps_val["int"];
    // get@532
    __o = $Data.constant.byId.get("ConstructionDuration");
    var ConstructionDuration_val = __o["val"];
    $Const.ConstructionDuration = ConstructionDuration_val["float"];
    // get@532
    __o = $Data.constant.byId.get("SolarPanelArmMaxSpeed");
    var SolarPanelArmMaxSpeed_val = __o["val"];
    $Const.SolarPanelArmMaxSpeed = SolarPanelArmMaxSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("SolarPanelBaseMaxSpeed");
    var SolarPanelBaseMaxSpeed_val = __o["val"];
    $Const.SolarPanelBaseMaxSpeed = SolarPanelBaseMaxSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("SolarPanelBaseOffset");
    var SolarPanelBaseOffset_val = __o["val"];
    $Const.SolarPanelBaseOffset = SolarPanelBaseOffset_val["float"];
    // get@532
    __o = $Data.constant.byId.get("SolarPanelArmOffset");
    var SolarPanelArmOffset_val = __o["val"];
    $Const.SolarPanelArmOffset = SolarPanelArmOffset_val["float"];
    // get@532
    __o = $Data.constant.byId.get("SolarPanelMinLightDot");
    var SolarPanelMinLightDot_val = __o["val"];
    $Const.SolarPanelMinLightDot = SolarPanelMinLightDot_val["float"];
    // get@532
    __o = $Data.constant.byId.get("SolarPanelDotPower");
    var SolarPanelDotPower_val = __o["val"];
    $Const.SolarPanelDotPower = SolarPanelDotPower_val["float"];
    // get@532
    __o = $Data.constant.byId.get("SolarPanelOptimalLight");
    var SolarPanelOptimalLight_val = __o["val"];
    $Const.SolarPanelOptimalLight = SolarPanelOptimalLight_val["float"];
    // get@532
    __o = $Data.constant.byId.get("SolarPanelOptimalLightPower");
    var SolarPanelOptimalLightPower_val = __o["val"];
    $Const.SolarPanelOptimalLightPower = SolarPanelOptimalLightPower_val["float"];
    // get@532
    __o = $Data.constant.byId.get("SolarPanelRotationSpeedLag");
    var SolarPanelRotationSpeedLag_val = __o["val"];
    $Const.SolarPanelRotationSpeedLag = SolarPanelRotationSpeedLag_val["float"];
    // get@532
    __o = $Data.constant.byId.get("WorkshopAutoCraftDelay");
    var WorkshopAutoCraftDelay_val = __o["val"];
    $Const.WorkshopAutoCraftDelay = WorkshopAutoCraftDelay_val["float"];
    // get@532
    __o = $Data.constant.byId.get("WorkshopEndCraftDuration");
    var WorkshopEndCraftDuration_val = __o["val"];
    $Const.WorkshopEndCraftDuration = WorkshopEndCraftDuration_val["float"];
    // get@532
    __o = $Data.constant.byId.get("WorkshopEndSmeltDuration");
    var WorkshopEndSmeltDuration_val = __o["val"];
    $Const.WorkshopEndSmeltDuration = WorkshopEndSmeltDuration_val["float"];
    // get@532
    __o = $Data.constant.byId.get("WorkshopDelayUI");
    var WorkshopDelayUI_val = __o["val"];
    $Const.WorkshopDelayUI = WorkshopDelayUI_val["float"];
    // get@532
    __o = $Data.constant.byId.get("WorkshopManualCrafterHeadSpeed");
    var WorkshopManualCrafterHeadSpeed_val = __o["val"];
    $Const.WorkshopManualCrafterHeadSpeed = WorkshopManualCrafterHeadSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("TechXPCoefficient");
    var TechXPCoefficient_val = __o["val"];
    $Const.TechXPCoefficient = TechXPCoefficient_val["float"];
    // get@532
    __o = $Data.constant.byId.get("TechXPExponent");
    var TechXPExponent_val = __o["val"];
    $Const.TechXPExponent = TechXPExponent_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FootprintToTechXP");
    var FootprintToTechXP_val = __o["val"];
    $Const.FootprintToTechXP = FootprintToTechXP_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FarmEnergyScale");
    var FarmEnergyScale_val = __o["val"];
    $Const.FarmEnergyScale = FarmEnergyScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FarmLightEnergy");
    var FarmLightEnergy_val = __o["val"];
    $Const.FarmLightEnergy = FarmLightEnergy_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FarmZoneSupplementCount");
    var FarmZoneSupplementCount_val = __o["val"];
    $Const.FarmZoneSupplementCount = FarmZoneSupplementCount_val["int"];
    // get@532
    __o = $Data.constant.byId.get("FarmZoneStorageCapacityPerSupplement");
    var FarmZoneStorageCapacityPerSupplement_val = __o["val"];
    $Const.FarmZoneStorageCapacityPerSupplement = FarmZoneStorageCapacityPerSupplement_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FarmZoneLiquidConsumption");
    var FarmZoneLiquidConsumption_val = __o["val"];
    $Const.FarmZoneLiquidConsumption = FarmZoneLiquidConsumption_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FarmZoneSupplementsConsumption");
    var FarmZoneSupplementsConsumption_val = __o["val"];
    $Const.FarmZoneSupplementsConsumption = FarmZoneSupplementsConsumption_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FarmZoneGrowthUpdateRate");
    var FarmZoneGrowthUpdateRate_val = __o["val"];
    $Const.FarmZoneGrowthUpdateRate = FarmZoneGrowthUpdateRate_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FarmZoneConsumptionUpdateRate");
    var FarmZoneConsumptionUpdateRate_val = __o["val"];
    $Const.FarmZoneConsumptionUpdateRate = FarmZoneConsumptionUpdateRate_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FarmPlantDeathTime");
    var FarmPlantDeathTime_val = __o["val"];
    $Const.FarmPlantDeathTime = FarmPlantDeathTime_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FarmPlantDiscoverEnrichmentTime");
    var FarmPlantDiscoverEnrichmentTime_val = __o["val"];
    $Const.FarmPlantDiscoverEnrichmentTime = FarmPlantDiscoverEnrichmentTime_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FarmPlantInvasiveSpreadEmptyChance");
    var FarmPlantInvasiveSpreadEmptyChance_val = __o["val"];
    $Const.FarmPlantInvasiveSpreadEmptyChance = FarmPlantInvasiveSpreadEmptyChance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FarmPlantInvasiveSpreadOccupiedChance");
    var FarmPlantInvasiveSpreadOccupiedChance_val = __o["val"];
    $Const.FarmPlantInvasiveSpreadOccupiedChance = FarmPlantInvasiveSpreadOccupiedChance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FarmBaseLiquidGradient");
    var FarmBaseLiquidGradient_val = __o["val"];
    $Const.FarmBaseLiquidGradient = FarmBaseLiquidGradient_val["gradient"];
    // get@532
    __o = $Data.constant.byId.get("PowerStateOverloaded");
    var PowerStateOverloaded_val = __o["val"];
    $Const.PowerStateOverloaded = PowerStateOverloaded_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PowerStateCritical");
    var PowerStateCritical_val = __o["val"];
    $Const.PowerStateCritical = PowerStateCritical_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PowerRatioToEfficiencyCurve");
    var PowerRatioToEfficiencyCurve_val = __o["val"];
    $Const.PowerRatioToEfficiencyCurve = PowerRatioToEfficiencyCurve_val["curve"];
    // get@532
    __o = $Data.constant.byId.get("RouteTransfertDuration");
    var RouteTransfertDuration_val = __o["val"];
    $Const.RouteTransfertDuration = RouteTransfertDuration_val["float"];
    // get@532
    __o = $Data.constant.byId.get("DistancePerDrone");
    var DistancePerDrone_val = __o["val"];
    $Const.DistancePerDrone = DistancePerDrone_val["float"];
    // get@532
    __o = $Data.constant.byId.get("DroneCarryItemScale");
    var DroneCarryItemScale_val = __o["val"];
    $Const.DroneCarryItemScale = DroneCarryItemScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("DroneEntryInDistance");
    var DroneEntryInDistance_val = __o["val"];
    $Const.DroneEntryInDistance = DroneEntryInDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("DroneEntryOutDistance");
    var DroneEntryOutDistance_val = __o["val"];
    $Const.DroneEntryOutDistance = DroneEntryOutDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("DroneMinGroundDistance");
    var DroneMinGroundDistance_val = __o["val"];
    $Const.DroneMinGroundDistance = DroneMinGroundDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("DroneMaxGroundDistance");
    var DroneMaxGroundDistance_val = __o["val"];
    $Const.DroneMaxGroundDistance = DroneMaxGroundDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("DroneSpawnDelay");
    var DroneSpawnDelay_val = __o["val"];
    $Const.DroneSpawnDelay = DroneSpawnDelay_val["float"];
    // get@532
    __o = $Data.constant.byId.get("DroneBaseSpeed");
    var DroneBaseSpeed_val = __o["val"];
    $Const.DroneBaseSpeed = DroneBaseSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("DroneSlowSpeed");
    var DroneSlowSpeed_val = __o["val"];
    $Const.DroneSlowSpeed = DroneSlowSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("DroneSpeedAdjust");
    var DroneSpeedAdjust_val = __o["val"];
    $Const.DroneSpeedAdjust = DroneSpeedAdjust_val["float"];
    // get@532
    __o = $Data.constant.byId.get("DroneMaxSteerForce");
    var DroneMaxSteerForce_val = __o["val"];
    $Const.DroneMaxSteerForce = DroneMaxSteerForce_val["float"];
    // get@532
    __o = $Data.constant.byId.get("DroneTargetDistanceSq");
    var DroneTargetDistanceSq_val = __o["val"];
    $Const.DroneTargetDistanceSq = DroneTargetDistanceSq_val["float"];
    // get@532
    __o = $Data.constant.byId.get("DroneTargetWeight");
    var DroneTargetWeight_val = __o["val"];
    $Const.DroneTargetWeight = DroneTargetWeight_val["float"];
    // get@532
    __o = $Data.constant.byId.get("DroneAvoidWeight");
    var DroneAvoidWeight_val = __o["val"];
    $Const.DroneAvoidWeight = DroneAvoidWeight_val["float"];
    // get@532
    __o = $Data.constant.byId.get("DroneCollisionAvoidDistance");
    var DroneCollisionAvoidDistance_val = __o["val"];
    $Const.DroneCollisionAvoidDistance = DroneCollisionAvoidDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("SteeringDirAdjust");
    var SteeringDirAdjust_val = __o["val"];
    $Const.SteeringDirAdjust = SteeringDirAdjust_val["float"];
    // get@532
    __o = $Data.constant.byId.get("SteeringUpAdjust");
    var SteeringUpAdjust_val = __o["val"];
    $Const.SteeringUpAdjust = SteeringUpAdjust_val["float"];
    // get@532
    __o = $Data.constant.byId.get("SteeringTiltAngleControl");
    var SteeringTiltAngleControl_val = __o["val"];
    $Const.SteeringTiltAngleControl = SteeringTiltAngleControl_val["float"];
    // get@532
    __o = $Data.constant.byId.get("SteeringTiltAdjust");
    var SteeringTiltAdjust_val = __o["val"];
    $Const.SteeringTiltAdjust = SteeringTiltAdjust_val["float"];
    // get@532
    __o = $Data.constant.byId.get("EnemyPatrolSpeed");
    var EnemyPatrolSpeed_val = __o["val"];
    $Const.EnemyPatrolSpeed = EnemyPatrolSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("EnemyPatrolRadius");
    var EnemyPatrolRadius_val = __o["val"];
    $Const.EnemyPatrolRadius = EnemyPatrolRadius_val["float"];
    // get@532
    __o = $Data.constant.byId.get("EnemyPatrolLeaderSpeedMimic");
    var EnemyPatrolLeaderSpeedMimic_val = __o["val"];
    $Const.EnemyPatrolLeaderSpeedMimic = EnemyPatrolLeaderSpeedMimic_val["float"];
    // get@532
    __o = $Data.constant.byId.get("EnemyBaseTopSpeed");
    var EnemyBaseTopSpeed_val = __o["val"];
    $Const.EnemyBaseTopSpeed = EnemyBaseTopSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("EnemyBaseOrientSpeed");
    var EnemyBaseOrientSpeed_val = __o["val"];
    $Const.EnemyBaseOrientSpeed = EnemyBaseOrientSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("EnemyAggroRange");
    var EnemyAggroRange_val = __o["val"];
    $Const.EnemyAggroRange = EnemyAggroRange_val["float"];
    // get@532
    __o = $Data.constant.byId.get("EnemyAggroRange_Region");
    var EnemyAggroRange_Region_val = __o["val"];
    $Const.EnemyAggroRange_Region = EnemyAggroRange_Region_val["float"];
    // get@532
    __o = $Data.constant.byId.get("EnemyBaseAttackRange");
    var EnemyBaseAttackRange_val = __o["val"];
    $Const.EnemyBaseAttackRange = EnemyBaseAttackRange_val["float"];
    // get@532
    __o = $Data.constant.byId.get("EnemyTargetOrbitRatio");
    var EnemyTargetOrbitRatio_val = __o["val"];
    $Const.EnemyTargetOrbitRatio = EnemyTargetOrbitRatio_val["float"];
    // get@532
    __o = $Data.constant.byId.get("StarNearFlareDist");
    var StarNearFlareDist_val = __o["val"];
    $Const.StarNearFlareDist = StarNearFlareDist_val["float"];
    // get@532
    __o = $Data.constant.byId.get("StarMidFlareDist");
    var StarMidFlareDist_val = __o["val"];
    $Const.StarMidFlareDist = StarMidFlareDist_val["float"];
    // get@532
    __o = $Data.constant.byId.get("StarNearFlareFadeSpeed");
    var StarNearFlareFadeSpeed_val = __o["val"];
    $Const.StarNearFlareFadeSpeed = StarNearFlareFadeSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("TexturesMipbiasBuildings");
    var TexturesMipbiasBuildings_val = __o["val"];
    $Const.TexturesMipbiasBuildings = TexturesMipbiasBuildings_val["float"];
    // get@532
    __o = $Data.constant.byId.get("TexturesMipbiasEnviro");
    var TexturesMipbiasEnviro_val = __o["val"];
    $Const.TexturesMipbiasEnviro = TexturesMipbiasEnviro_val["float"];
    // get@532
    __o = $Data.constant.byId.get("TexturesMipbiasVehicule");
    var TexturesMipbiasVehicule_val = __o["val"];
    $Const.TexturesMipbiasVehicule = TexturesMipbiasVehicule_val["float"];
    // get@532
    __o = $Data.constant.byId.get("TexturesMipbiasTrimSheets");
    var TexturesMipbiasTrimSheets_val = __o["val"];
    $Const.TexturesMipbiasTrimSheets = TexturesMipbiasTrimSheets_val["float"];
    // get@532
    __o = $Data.constant.byId.get("AtmosphereEntryLow");
    var AtmosphereEntryLow_val = __o["val"];
    $Const.AtmosphereEntryLow = AtmosphereEntryLow_val["float"];
    // get@532
    __o = $Data.constant.byId.get("AtmosphereEntryHigh");
    var AtmosphereEntryHigh_val = __o["val"];
    $Const.AtmosphereEntryHigh = AtmosphereEntryHigh_val["float"];
    // get@532
    __o = $Data.constant.byId.get("AtmosphereExitLow");
    var AtmosphereExitLow_val = __o["val"];
    $Const.AtmosphereExitLow = AtmosphereExitLow_val["float"];
    // get@532
    __o = $Data.constant.byId.get("AtmosphereExitHigh");
    var AtmosphereExitHigh_val = __o["val"];
    $Const.AtmosphereExitHigh = AtmosphereExitHigh_val["float"];
    // get@532
    __o = $Data.constant.byId.get("AtmosphereSmooth");
    var AtmosphereSmooth_val = __o["val"];
    $Const.AtmosphereSmooth = AtmosphereSmooth_val["float"];
    // get@532
    __o = $Data.constant.byId.get("AtmosphereMinAngle");
    var AtmosphereMinAngle_val = __o["val"];
    $Const.AtmosphereMinAngle = AtmosphereMinAngle_val["float"];
    // get@532
    __o = $Data.constant.byId.get("AtmosphereOverSpeedMin");
    var AtmosphereOverSpeedMin_val = __o["val"];
    $Const.AtmosphereOverSpeedMin = AtmosphereOverSpeedMin_val["float"];
    // get@532
    __o = $Data.constant.byId.get("AtmosphereOverSpeedMax");
    var AtmosphereOverSpeedMax_val = __o["val"];
    $Const.AtmosphereOverSpeedMax = AtmosphereOverSpeedMax_val["float"];
    // get@532
    __o = $Data.constant.byId.get("AtmosphereOverSpeedMinAlt");
    var AtmosphereOverSpeedMinAlt_val = __o["val"];
    $Const.AtmosphereOverSpeedMinAlt = AtmosphereOverSpeedMinAlt_val["float"];
    // get@532
    __o = $Data.constant.byId.get("AtmosphereOverSpeedMaxAlt");
    var AtmosphereOverSpeedMaxAlt_val = __o["val"];
    $Const.AtmosphereOverSpeedMaxAlt = AtmosphereOverSpeedMaxAlt_val["float"];
    // get@532
    __o = $Data.constant.byId.get("MinAtmosphereBurnSpeed");
    var MinAtmosphereBurnSpeed_val = __o["val"];
    $Const.MinAtmosphereBurnSpeed = MinAtmosphereBurnSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("AtmosphereHeatAdjust");
    var AtmosphereHeatAdjust_val = __o["val"];
    $Const.AtmosphereHeatAdjust = AtmosphereHeatAdjust_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FxBaseDisplayDist");
    var FxBaseDisplayDist_val = __o["val"];
    $Const.FxBaseDisplayDist = FxBaseDisplayDist_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipMinHeightDustFX");
    var ShipMinHeightDustFX_val = __o["val"];
    $Const.ShipMinHeightDustFX = ShipMinHeightDustFX_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipMaxHeightDustFX");
    var ShipMaxHeightDustFX_val = __o["val"];
    $Const.ShipMaxHeightDustFX = ShipMaxHeightDustFX_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipDustFXGroundOffset");
    var ShipDustFXGroundOffset_val = __o["val"];
    $Const.ShipDustFXGroundOffset = ShipDustFXGroundOffset_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipBoostFxTransitionMultiplier");
    var ShipBoostFxTransitionMultiplier_val = __o["val"];
    $Const.ShipBoostFxTransitionMultiplier = ShipBoostFxTransitionMultiplier_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ResourceMaxScaleDiminution");
    var ResourceMaxScaleDiminution_val = __o["val"];
    $Const.ResourceMaxScaleDiminution = ResourceMaxScaleDiminution_val["float"];
    // get@532
    __o = $Data.constant.byId.get("DecalDepthBias");
    var DecalDepthBias_val = __o["val"];
    $Const.DecalDepthBias = DecalDepthBias_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FarCloudsDepthBias");
    var FarCloudsDepthBias_val = __o["val"];
    $Const.FarCloudsDepthBias = FarCloudsDepthBias_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipFxSize");
    var ShipFxSize_val = __o["val"];
    $Const.ShipFxSize = ShipFxSize_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipShieldMargin");
    var ShipShieldMargin_val = __o["val"];
    $Const.ShipShieldMargin = ShipShieldMargin_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipShieldEllipsoidFactor");
    var ShipShieldEllipsoidFactor_val = __o["val"];
    $Const.ShipShieldEllipsoidFactor = ShipShieldEllipsoidFactor_val["float"];
    // get@532
    __o = $Data.constant.byId.get("BaseWireGravity");
    var BaseWireGravity_val = __o["val"];
    $Const.BaseWireGravity = BaseWireGravity_val["float"];
    // get@532
    __o = $Data.constant.byId.get("BaseWireWind");
    var BaseWireWind_val = __o["val"];
    $Const.BaseWireWind = BaseWireWind_val["float"];
    // get@532
    __o = $Data.constant.byId.get("SMCascadeCount");
    var SMCascadeCount_val = __o["val"];
    // alloc_array@333
    // <none>@334
    // alloc@626
    while (SMCascadeCount_val["ints"].get_length() > 0) {
      // get_length@552
      l = SMCascadeCount_val["ints"].array(0);
      0++;
      // push@559
    }
    $Const.SMCascadeCount = alloc(<none>(alloc_array([missing expr], 0)), true);
    // get@532
    __o = $Data.constant.byId.get("SMFirstCascade");
    var SMFirstCascade_val = __o["val"];
    // alloc_array@333
    // <none>@334
    // alloc@626
    while (SMFirstCascade_val["floats"].get_length() > 0) {
      // get_length@552
      l = SMFirstCascade_val["floats"].array(0);
      0++;
      // push@559
    }
    $Const.SMFirstCascade = alloc(<none>(alloc_array([missing expr], 0)), true);
    // get@532
    __o = $Data.constant.byId.get("SMMaxDist");
    var SMMaxDist_val = __o["val"];
    // alloc_array@333
    // <none>@334
    // alloc@626
    while (SMMaxDist_val["floats"].get_length() > 0) {
      // get_length@552
      l = SMMaxDist_val["floats"].array(0);
      0++;
      // push@559
    }
    $Const.SMMaxDist = alloc(<none>(alloc_array([missing expr], 0)), true);
    // get@532
    __o = $Data.constant.byId.get("PlanetFXTop");
    var PlanetFXTop_val = __o["val"];
    $Const.PlanetFXTop = PlanetFXTop_val["float"];
    // get@532
    __o = $Data.constant.byId.get("PlanetFXBottom");
    var PlanetFXBottom_val = __o["val"];
    $Const.PlanetFXBottom = PlanetFXBottom_val["float"];
    // get@532
    __o = $Data.constant.byId.get("AsteroidFXFar");
    var AsteroidFXFar_val = __o["val"];
    $Const.AsteroidFXFar = AsteroidFXFar_val["float"];
    // get@532
    __o = $Data.constant.byId.get("CameraSpeed");
    var CameraSpeed_val = __o["val"];
    $Const.CameraSpeed = CameraSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("EditorMinZoom");
    var EditorMinZoom_val = __o["val"];
    $Const.EditorMinZoom = EditorMinZoom_val["float"];
    // get@532
    __o = $Data.constant.byId.get("EditorMaxZoom");
    var EditorMaxZoom_val = __o["val"];
    $Const.EditorMaxZoom = EditorMaxZoom_val["int"];
    // get@532
    __o = $Data.constant.byId.get("EditorMaxZoomLimit");
    var EditorMaxZoomLimit_val = __o["val"];
    $Const.EditorMaxZoomLimit = EditorMaxZoomLimit_val["int"];
    // get@532
    __o = $Data.constant.byId.get("ConnectorsDistance");
    var ConnectorsDistance_val = __o["val"];
    $Const.ConnectorsDistance = ConnectorsDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("SnapDistance");
    var SnapDistance_val = __o["val"];
    $Const.SnapDistance = SnapDistance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("OutlineScale");
    var OutlineScale_val = __o["val"];
    $Const.OutlineScale = OutlineScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("EditorSmoothMotionFactor");
    var EditorSmoothMotionFactor_val = __o["val"];
    $Const.EditorSmoothMotionFactor = EditorSmoothMotionFactor_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ScaleLinearMin");
    var ScaleLinearMin_val = __o["val"];
    $Const.ScaleLinearMin = ScaleLinearMin_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ScaleLinearMax");
    var ScaleLinearMax_val = __o["val"];
    $Const.ScaleLinearMax = ScaleLinearMax_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ScaleRatioMax");
    var ScaleRatioMax_val = __o["val"];
    $Const.ScaleRatioMax = ScaleRatioMax_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ScaleThicknessMin");
    var ScaleThicknessMin_val = __o["val"];
    $Const.ScaleThicknessMin = ScaleThicknessMin_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ScaleThicknessMax");
    var ScaleThicknessMax_val = __o["val"];
    $Const.ScaleThicknessMax = ScaleThicknessMax_val["float"];
    // get@532
    __o = $Data.constant.byId.get("OutlinePieceOver");
    var OutlinePieceOver_val = __o["val"];
    $Const.OutlinePieceOver = OutlinePieceOver_val["color"];
    // get@532
    __o = $Data.constant.byId.get("OutlinePieceOver_Invalid");
    var OutlinePieceOver_Invalid_val = __o["val"];
    $Const.OutlinePieceOver_Invalid = OutlinePieceOver_Invalid_val["color"];
    // get@532
    __o = $Data.constant.byId.get("OutlinePieceSelected");
    var OutlinePieceSelected_val = __o["val"];
    $Const.OutlinePieceSelected = OutlinePieceSelected_val["color"];
    // get@532
    __o = $Data.constant.byId.get("OutlinePieceSelected_Invalid");
    var OutlinePieceSelected_Invalid_val = __o["val"];
    $Const.OutlinePieceSelected_Invalid = OutlinePieceSelected_Invalid_val["color"];
    // get@532
    __o = $Data.constant.byId.get("UnlinkedPiece");
    var UnlinkedPiece_val = __o["val"];
    $Const.UnlinkedPiece = UnlinkedPiece_val["color"];
    // get@532
    __o = $Data.constant.byId.get("DragPieceColor");
    var DragPieceColor_val = __o["val"];
    $Const.DragPieceColor = DragPieceColor_val["color"];
    // get@532
    __o = $Data.constant.byId.get("DragPieceCollide");
    var DragPieceCollide_val = __o["val"];
    $Const.DragPieceCollide = DragPieceCollide_val["color"];
    // get@532
    __o = $Data.constant.byId.get("ModuleEquipable");
    var ModuleEquipable_val = __o["val"];
    $Const.ModuleEquipable = ModuleEquipable_val["color"];
    // get@532
    __o = $Data.constant.byId.get("ShipDecalPbrTexture");
    var ShipDecalPbrTexture_val = __o["val"];
    $Const.ShipDecalPbrTexture = ShipDecalPbrTexture_val["file"];
    // get@532
    __o = $Data.constant.byId.get("ShipMaterialsPrefab");
    var ShipMaterialsPrefab_val = __o["val"];
    $Const.ShipMaterialsPrefab = ShipMaterialsPrefab_val["file"];
    // get@532
    __o = $Data.constant.byId.get("StateBuilding_Disconnected");
    var StateBuilding_Disconnected_val = __o["val"];
    $Const.StateBuilding_Disconnected = StateBuilding_Disconnected_val["color"];
    // get@532
    __o = $Data.constant.byId.get("StateBuilding_Idle");
    var StateBuilding_Idle_val = __o["val"];
    $Const.StateBuilding_Idle = StateBuilding_Idle_val["color"];
    // get@532
    __o = $Data.constant.byId.get("StateBuilding_Working");
    var StateBuilding_Working_val = __o["val"];
    $Const.StateBuilding_Working = StateBuilding_Working_val["color"];
    // get@532
    __o = $Data.constant.byId.get("StateBuilding_Warning");
    var StateBuilding_Warning_val = __o["val"];
    $Const.StateBuilding_Warning = StateBuilding_Warning_val["color"];
    // get@532
    __o = $Data.constant.byId.get("ShipStatSysSupportNormalization");
    var ShipStatSysSupportNormalization_val = __o["val"];
    $Const.ShipStatSysSupportNormalization = ShipStatSysSupportNormalization_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStatSysSupportScale");
    var ShipStatSysSupportScale_val = __o["val"];
    $Const.ShipStatSysSupportScale = ShipStatSysSupportScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStatIntegrityFactor");
    var ShipStatIntegrityFactor_val = __o["val"];
    $Const.ShipStatIntegrityFactor = ShipStatIntegrityFactor_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStatMinIntegrity");
    var ShipStatMinIntegrity_val = __o["val"];
    $Const.ShipStatMinIntegrity = ShipStatMinIntegrity_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStatMinHullRequirement");
    var ShipStatMinHullRequirement_val = __o["val"];
    $Const.ShipStatMinHullRequirement = ShipStatMinHullRequirement_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStatMultiThrustScale");
    var ShipStatMultiThrustScale_val = __o["val"];
    $Const.ShipStatMultiThrustScale = ShipStatMultiThrustScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStatMultiBoostThrustScale");
    var ShipStatMultiBoostThrustScale_val = __o["val"];
    $Const.ShipStatMultiBoostThrustScale = ShipStatMultiBoostThrustScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStatHeatInterfaceScale");
    var ShipStatHeatInterfaceScale_val = __o["val"];
    $Const.ShipStatHeatInterfaceScale = ShipStatHeatInterfaceScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStatHeatInterfacePower");
    var ShipStatHeatInterfacePower_val = __o["val"];
    $Const.ShipStatHeatInterfacePower = ShipStatHeatInterfacePower_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipPointsCoeff");
    var ShipPointsCoeff_val = __o["val"];
    $Const.ShipPointsCoeff = ShipPointsCoeff_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipDecoSupportCoeff");
    var ShipDecoSupportCoeff_val = __o["val"];
    $Const.ShipDecoSupportCoeff = ShipDecoSupportCoeff_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipPointsHullCoeff");
    var ShipPointsHullCoeff_val = __o["val"];
    $Const.ShipPointsHullCoeff = ShipPointsHullCoeff_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipPointsSupportCoeff");
    var ShipPointsSupportCoeff_val = __o["val"];
    $Const.ShipPointsSupportCoeff = ShipPointsSupportCoeff_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ItemDurabilityWarningThreshold");
    var ItemDurabilityWarningThreshold_val = __o["val"];
    $Const.ItemDurabilityWarningThreshold = ItemDurabilityWarningThreshold_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ItemDurabilityCriticalThreshold");
    var ItemDurabilityCriticalThreshold_val = __o["val"];
    $Const.ItemDurabilityCriticalThreshold = ItemDurabilityCriticalThreshold_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStatAccelFactorPower");
    var ShipStatAccelFactorPower_val = __o["val"];
    $Const.ShipStatAccelFactorPower = ShipStatAccelFactorPower_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStatAccelFactorMult");
    var ShipStatAccelFactorMult_val = __o["val"];
    $Const.ShipStatAccelFactorMult = ShipStatAccelFactorMult_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStatSpeedFactorScale");
    var ShipStatSpeedFactorScale_val = __o["val"];
    $Const.ShipStatSpeedFactorScale = ShipStatSpeedFactorScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStatBoostSpeedFactorScale");
    var ShipStatBoostSpeedFactorScale_val = __o["val"];
    $Const.ShipStatBoostSpeedFactorScale = ShipStatBoostSpeedFactorScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStatSpeedFactorThrustScale");
    var ShipStatSpeedFactorThrustScale_val = __o["val"];
    $Const.ShipStatSpeedFactorThrustScale = ShipStatSpeedFactorThrustScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStatBoostSpeedFactorThrustScale");
    var ShipStatBoostSpeedFactorThrustScale_val = __o["val"];
    $Const.ShipStatBoostSpeedFactorThrustScale = ShipStatBoostSpeedFactorThrustScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStatSpeedFactorForceScale");
    var ShipStatSpeedFactorForceScale_val = __o["val"];
    $Const.ShipStatSpeedFactorForceScale = ShipStatSpeedFactorForceScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStatDefaultSpaceSpeed");
    var ShipStatDefaultSpaceSpeed_val = __o["val"];
    $Const.ShipStatDefaultSpaceSpeed = ShipStatDefaultSpaceSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStatSpaceSpeedFactor");
    var ShipStatSpaceSpeedFactor_val = __o["val"];
    $Const.ShipStatSpaceSpeedFactor = ShipStatSpaceSpeedFactor_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStatSpaceSpeedPower");
    var ShipStatSpaceSpeedPower_val = __o["val"];
    $Const.ShipStatSpaceSpeedPower = ShipStatSpaceSpeedPower_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStatDefaultSpaceBoostSpeed");
    var ShipStatDefaultSpaceBoostSpeed_val = __o["val"];
    $Const.ShipStatDefaultSpaceBoostSpeed = ShipStatDefaultSpaceBoostSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStatSpaceBoostSpeedPower");
    var ShipStatSpaceBoostSpeedPower_val = __o["val"];
    $Const.ShipStatSpaceBoostSpeedPower = ShipStatSpaceBoostSpeedPower_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStatDefaultOrbitSpeed");
    var ShipStatDefaultOrbitSpeed_val = __o["val"];
    $Const.ShipStatDefaultOrbitSpeed = ShipStatDefaultOrbitSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStatOrbitSpeedFactor");
    var ShipStatOrbitSpeedFactor_val = __o["val"];
    $Const.ShipStatOrbitSpeedFactor = ShipStatOrbitSpeedFactor_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStatOrbitSpeedPower");
    var ShipStatOrbitSpeedPower_val = __o["val"];
    $Const.ShipStatOrbitSpeedPower = ShipStatOrbitSpeedPower_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStatDefaultOrbitBoostSpeed");
    var ShipStatDefaultOrbitBoostSpeed_val = __o["val"];
    $Const.ShipStatDefaultOrbitBoostSpeed = ShipStatDefaultOrbitBoostSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStatOrbitBoostSpeedPower");
    var ShipStatOrbitBoostSpeedPower_val = __o["val"];
    $Const.ShipStatOrbitBoostSpeedPower = ShipStatOrbitBoostSpeedPower_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStatDefaultLiquidSpeed");
    var ShipStatDefaultLiquidSpeed_val = __o["val"];
    $Const.ShipStatDefaultLiquidSpeed = ShipStatDefaultLiquidSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStatLiquidSpeedFactor");
    var ShipStatLiquidSpeedFactor_val = __o["val"];
    $Const.ShipStatLiquidSpeedFactor = ShipStatLiquidSpeedFactor_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStatLiquidSpeedPower");
    var ShipStatLiquidSpeedPower_val = __o["val"];
    $Const.ShipStatLiquidSpeedPower = ShipStatLiquidSpeedPower_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStatDefaultLiquidBoostSpeed");
    var ShipStatDefaultLiquidBoostSpeed_val = __o["val"];
    $Const.ShipStatDefaultLiquidBoostSpeed = ShipStatDefaultLiquidBoostSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStatLiquidBoostSpeedPower");
    var ShipStatLiquidBoostSpeedPower_val = __o["val"];
    $Const.ShipStatLiquidBoostSpeedPower = ShipStatLiquidBoostSpeedPower_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStatDefaultCombatSpeed");
    var ShipStatDefaultCombatSpeed_val = __o["val"];
    $Const.ShipStatDefaultCombatSpeed = ShipStatDefaultCombatSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStatCombatSpeedFactor");
    var ShipStatCombatSpeedFactor_val = __o["val"];
    $Const.ShipStatCombatSpeedFactor = ShipStatCombatSpeedFactor_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStatCombatSpeedPower");
    var ShipStatCombatSpeedPower_val = __o["val"];
    $Const.ShipStatCombatSpeedPower = ShipStatCombatSpeedPower_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStatDefaultCombatBoostSpeed");
    var ShipStatDefaultCombatBoostSpeed_val = __o["val"];
    $Const.ShipStatDefaultCombatBoostSpeed = ShipStatDefaultCombatBoostSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShipStatCombatBoostSpeedPower");
    var ShipStatCombatBoostSpeedPower_val = __o["val"];
    $Const.ShipStatCombatBoostSpeedPower = ShipStatCombatBoostSpeedPower_val["float"];
    // get@532
    __o = $Data.constant.byId.get("DefaultBlendDuration");
    var DefaultBlendDuration_val = __o["val"];
    $Const.DefaultBlendDuration = DefaultBlendDuration_val["float"];
    // get@532
    __o = $Data.constant.byId.get("Jump_BlendDuration");
    var Jump_BlendDuration_val = __o["val"];
    $Const.Jump_BlendDuration = Jump_BlendDuration_val["float"];
    // get@532
    __o = $Data.constant.byId.get("JumpEnd_BlendDuration");
    var JumpEnd_BlendDuration_val = __o["val"];
    $Const.JumpEnd_BlendDuration = JumpEnd_BlendDuration_val["float"];
    // get@532
    __o = $Data.constant.byId.get("Punch_BlendDuration");
    var Punch_BlendDuration_val = __o["val"];
    $Const.Punch_BlendDuration = Punch_BlendDuration_val["float"];
    // get@532
    __o = $Data.constant.byId.get("Locomotion_FromCrouchWalk_BlendDuration");
    var Locomotion_FromCrouchWalk_BlendDuration_val = __o["val"];
    $Const.Locomotion_FromCrouchWalk_BlendDuration = Locomotion_FromCrouchWalk_BlendDuration_val["float"];
    // get@532
    __o = $Data.constant.byId.get("Locomotion_FromJumpEnd_BlendDuration");
    var Locomotion_FromJumpEnd_BlendDuration_val = __o["val"];
    $Const.Locomotion_FromJumpEnd_BlendDuration = Locomotion_FromJumpEnd_BlendDuration_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FallLoop_FromLocomotion_BlendDuration");
    var FallLoop_FromLocomotion_BlendDuration_val = __o["val"];
    $Const.FallLoop_FromLocomotion_BlendDuration = FallLoop_FromLocomotion_BlendDuration_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FallLoop_FromJump_BlendDuration");
    var FallLoop_FromJump_BlendDuration_val = __o["val"];
    $Const.FallLoop_FromJump_BlendDuration = FallLoop_FromJump_BlendDuration_val["float"];
    // get@532
    __o = $Data.constant.byId.get("MaxAudioVolume");
    var MaxAudioVolume_val = __o["val"];
    $Const.MaxAudioVolume = MaxAudioVolume_val["float"];
    // get@532
    __o = $Data.constant.byId.get("AudioCameraDistanceRatio");
    var AudioCameraDistanceRatio_val = __o["val"];
    $Const.AudioCameraDistanceRatio = AudioCameraDistanceRatio_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FmodMaxChannels");
    var FmodMaxChannels_val = __o["val"];
    $Const.FmodMaxChannels = FmodMaxChannels_val["int"];
    // get@532
    __o = $Data.constant.byId.get("MinRoamingCountForDangerMaxMood");
    var MinRoamingCountForDangerMaxMood_val = __o["val"];
    $Const.MinRoamingCountForDangerMaxMood = MinRoamingCountForDangerMaxMood_val["float"];
    // get@532
    __o = $Data.constant.byId.get("FallingSoundParamRatio");
    var FallingSoundParamRatio_val = __o["val"];
    $Const.FallingSoundParamRatio = FallingSoundParamRatio_val["float"];
    // get@532
    __o = $Data.constant.byId.get("MaxDistanceShipSfx");
    var MaxDistanceShipSfx_val = __o["val"];
    $Const.MaxDistanceShipSfx = MaxDistanceShipSfx_val["float"];
    // get@532
    __o = $Data.constant.byId.get("AsteroidDotMinDurationBetweenHits");
    var AsteroidDotMinDurationBetweenHits_val = __o["val"];
    $Const.AsteroidDotMinDurationBetweenHits = AsteroidDotMinDurationBetweenHits_val["float"];
    // get@532
    __o = $Data.constant.byId.get("AsteroidDotAverageTimeBetweenHits");
    var AsteroidDotAverageTimeBetweenHits_val = __o["val"];
    $Const.AsteroidDotAverageTimeBetweenHits = AsteroidDotAverageTimeBetweenHits_val["float"];
    // get@532
    __o = $Data.constant.byId.get("AsteroidHitChance");
    var AsteroidHitChance_val = __o["val"];
    $Const.AsteroidHitChance = AsteroidHitChance_val["float"];
    // get@532
    __o = $Data.constant.byId.get("AsteroidAverageDot");
    var AsteroidAverageDot_val = __o["val"];
    $Const.AsteroidAverageDot = AsteroidAverageDot_val["float"];
    // get@532
    __o = $Data.constant.byId.get("AsteroidDotMaxMultiplicator");
    var AsteroidDotMaxMultiplicator_val = __o["val"];
    $Const.AsteroidDotMaxMultiplicator = AsteroidDotMaxMultiplicator_val["float"];
    // get@532
    __o = $Data.constant.byId.get("SystemDebrisDensity");
    var SystemDebrisDensity_val = __o["val"];
    $Const.SystemDebrisDensity = SystemDebrisDensity_val["float"];
    // get@532
    __o = $Data.constant.byId.get("AsteroidResSizeScale");
    var AsteroidResSizeScale_val = __o["val"];
    $Const.AsteroidResSizeScale = AsteroidResSizeScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("AsteroidResDensityScale");
    var AsteroidResDensityScale_val = __o["val"];
    $Const.AsteroidResDensityScale = AsteroidResDensityScale_val["float"];
    // get@532
    __o = $Data.constant.byId.get("AsteroidHitPrefab");
    var AsteroidHitPrefab_val = __o["val"];
    $Const.AsteroidHitPrefab = AsteroidHitPrefab_val["file"];
    // get@532
    __o = $Data.constant.byId.get("AsteroidFogDisplayDist");
    var AsteroidFogDisplayDist_val = __o["val"];
    $Const.AsteroidFogDisplayDist = AsteroidFogDisplayDist_val["range"];
    // get@532
    __o = $Data.constant.byId.get("Loot_Secondary_Overflow");
    var Loot_Secondary_Overflow_val = __o["val"];
    $Const.Loot_Secondary_Overflow = Loot_Secondary_Overflow_val["float"];
    // get@532
    __o = $Data.constant.byId.get("Loot_Secondary_SmallestStack");
    var Loot_Secondary_SmallestStack_val = __o["val"];
    $Const.Loot_Secondary_SmallestStack = Loot_Secondary_SmallestStack_val["float"];
    // get@532
    __o = $Data.constant.byId.get("Loot_Primary_ItemTypeLevel_ToolModule");
    var Loot_Primary_ItemTypeLevel_ToolModule_val = __o["val"];
    $Const.Loot_Primary_ItemTypeLevel_ToolModule = Loot_Primary_ItemTypeLevel_ToolModule_val["float"];
    // get@532
    __o = $Data.constant.byId.get("Loot_Primary_ItemTypeLevel_Patch");
    var Loot_Primary_ItemTypeLevel_Patch_val = __o["val"];
    $Const.Loot_Primary_ItemTypeLevel_Patch = Loot_Primary_ItemTypeLevel_Patch_val["float"];
    // get@532
    __o = $Data.constant.byId.get("Loot_Primary_ItemTypeLevel_Blueprint");
    var Loot_Primary_ItemTypeLevel_Blueprint_val = __o["val"];
    $Const.Loot_Primary_ItemTypeLevel_Blueprint = Loot_Primary_ItemTypeLevel_Blueprint_val["float"];
    // get@532
    __o = $Data.constant.byId.get("Loot_Primary_ItemTypeLevel_ShipDecorative");
    var Loot_Primary_ItemTypeLevel_ShipDecorative_val = __o["val"];
    $Const.Loot_Primary_ItemTypeLevel_ShipDecorative = Loot_Primary_ItemTypeLevel_ShipDecorative_val["float"];
    // get@532
    __o = $Data.constant.byId.get("Loot_MinDurabilityNorm");
    var Loot_MinDurabilityNorm_val = __o["val"];
    $Const.Loot_MinDurabilityNorm = Loot_MinDurabilityNorm_val["float"];
    // get@532
    __o = $Data.constant.byId.get("Loot_RefPrice");
    var Loot_RefPrice_val = __o["val"];
    $Const.Loot_RefPrice = Loot_RefPrice_val["curve"];
    // get@532
    __o = $Data.constant.byId.get("InterplanetaryLogistics_RouteDuration_C1");
    var InterplanetaryLogistics_RouteDuration_C1_val = __o["val"];
    $Const.InterplanetaryLogistics_RouteDuration_C1 = InterplanetaryLogistics_RouteDuration_C1_val["float"];
    // get@532
    __o = $Data.constant.byId.get("InterplanetaryLogistics_RouteDuration_C2");
    var InterplanetaryLogistics_RouteDuration_C2_val = __o["val"];
    $Const.InterplanetaryLogistics_RouteDuration_C2 = InterplanetaryLogistics_RouteDuration_C2_val["float"];
    // get@532
    __o = $Data.constant.byId.get("InterplanetaryLogistics_RouteDuration_C3");
    var InterplanetaryLogistics_RouteDuration_C3_val = __o["val"];
    $Const.InterplanetaryLogistics_RouteDuration_C3 = InterplanetaryLogistics_RouteDuration_C3_val["float"];
    // get@532
    __o = $Data.constant.byId.get("InterplanetaryLogistics_RouteDuration_Min");
    var InterplanetaryLogistics_RouteDuration_Min_val = __o["val"];
    $Const.InterplanetaryLogistics_RouteDuration_Min = InterplanetaryLogistics_RouteDuration_Min_val["float"];
    // get@532
    __o = $Data.constant.byId.get("ShopTopIllustration");
    var ShopTopIllustration_val = __o["val"];
    $Const.ShopTopIllustration = ShopTopIllustration_val["file"];
    // get@532
    __o = $Data.constant.byId.get("EmoteCameraRadius");
    var EmoteCameraRadius_val = __o["val"];
    $Const.EmoteCameraRadius = EmoteCameraRadius_val["float"];
    // get@532
    __o = $Data.constant.byId.get("EmoteCameraHeight");
    var EmoteCameraHeight_val = __o["val"];
    $Const.EmoteCameraHeight = EmoteCameraHeight_val["float"];
    // get@532
    __o = $Data.constant.byId.get("EmoteCameraTargetHeight");
    var EmoteCameraTargetHeight_val = __o["val"];
    $Const.EmoteCameraTargetHeight = EmoteCameraTargetHeight_val["float"];
    // get@532
    __o = $Data.constant.byId.get("EmoteCameraTransitionSpeed");
    var EmoteCameraTransitionSpeed_val = __o["val"];
    $Const.EmoteCameraTransitionSpeed = EmoteCameraTransitionSpeed_val["float"];
    // get@532
    __o = $Data.constant.byId.get("EmoteStartDelay");
    var EmoteStartDelay_val = __o["val"];
    $Const.EmoteStartDelay = EmoteStartDelay_val["float"];
    // get@532
    __o = $Data.constant.byId.get("EmoteEndDelay");
    var EmoteEndDelay_val = __o["val"];
    $Const.EmoteEndDelay = EmoteEndDelay_val["float"];
  }

  dynamic function fmt(digits: other, displayInt: other, addSign: other, addSeparator: other): <none> {
    digits = if (digits == null) {
      3;
    } else {
      digits;
    };
    displayInt = if (displayInt == null) {
      false;
    } else {
      displayInt;
    };
    addSign = if (addSign == null) {
      false;
    } else {
      addSign;
    };
    addSeparator = if (addSeparator == null) {
      false;
    } else {
      addSeparator;
    };
    var s = if (addSign) {
      "+";
    } else {
      "";
    };
    // roundFloat@513
    v = roundFloat(v, reg11);
    // ftos@618
    // __alloc__@16
    // __add__@21
    var ret = s + __alloc__(ftos(v, digits), digits);
    // math_floor@619
    if (math_floor(v) == v) {
      if (!displayInt) {
        // ftos@618
        // __alloc__@16
        // __add__@21
        // __add__@21
        ret = s + __alloc__(ftos(v, math_floor(v)), math_floor(v)) + ".0";
      }
    }
    if (addSeparator) {
      // formatNumberString@503
      ret = formatNumberString(ret);
    }
    return ret;
  }

  dynamic function getSeconds(): Int {
    return seconds % 60;
  }

  dynamic function toDays(): Int {
    return seconds / 86400;
  }

  dynamic function toRoman(): <none> {
    var str = "";
    while ($Const.ROM_VALUES.length > 0) {
      var i = 0;
      i++;
      while ($Const.ROM_VALUES.bytes[i << 2] <= v) {
        if ($Const.ROM_VALUES.length <= i) {
        }
        if ($Const.ROM_VALUES.length <= i) {
        }
        v = v - $Const.ROM_VALUES.bytes[i << 2];
        if ($Const.ROM_STRS.length <= i) {
        }
        // __add__@21
        str = str + $Const.ROM_STRS.array[i];
      }
    }
    return str;
  }

  dynamic function getMinutes(): Int {
    return seconds / 60 % 60;
  }

  dynamic function resolve(): Float {
    // resolveValue@500
    var c = resolveValue(i);
    if (c == null) {
      // __add__@21
      // thrown@23
      throw thrown("Invalid constant type " + i)
    }
    switch (c.constructorIndex) {
      default:
        // __add__@21
        // thrown@23
        throw thrown("Invalid constant type " + i)
        var v = c.0;
        return v;
        v = c.0;
        return v;
    }
  }

  dynamic function fmtPrecision(prec: other): <none> {
    prec = if (prec == null) {
      1;
    } else {
      prec;
    };
    var minus = true;
    minus = false;
    v = -v;
    // math_pow@620
    var pow = math_pow(10, prec);
    if (minus) {
    }
    // itos@24
    // __alloc__@16
    // __add__@21
    // __add__@21
    // ftos@618
    // __alloc__@16
    // __add__@21
    return "" + v + "." + __alloc__(ftos(v * pow % pow, v * pow), v * pow);
  }
}

static function <none>(r: <none>, _: EReg): <none> {
  // matched@608
  var str = reg1.matched(0);
  // indexOf@5
  var index = str.indexOf(".", null);
  if (index == -1) {
    index = str.length;
  }
  index = index - 3;
  while (index > 0) {
    // substr@8
    // __add__@21
    // substr@8
    // __add__@21
    str = str.substr(0, index) + r + str.substr(index, str.length - index);
    index = index - 3;
  }
  return str;
}

