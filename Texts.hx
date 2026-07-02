// Decompiled from hlbc https://github.com/Gui-Yom/hlbc best effort. Information Use Only

class Texts {
  static var ui_time_days: <none>;
  static var ui_time_hours: <none>;
  static var ui_time_minutes: <none>;
  static var ui_time_seconds: <none>;
  static var ui_input: <none>;
  static var ui_output: <none>;
  static var ui_skills: <none>;
  static var ui_submit: <none>;
  static var ui_yes: <none>;
  static var ui_no: <none>;
  static var ui_warning: <none>;
  static var ui_continue_btn: <none>;
  static var ui_cancel: <none>;
  static var ui_planet: <none>;
  static var ui_sector: <none>;
  static var ui_distance: Function;
  static var ui_distance_meters: Function;
  static var ui_price: <none>;
  static var ui_ingredients: <none>;
  static var ui_msg_docking_to: Function;
  static var ui_msg_undocking: <none>;
  static var ui_inventory: <none>;
  static var ui_all: <none>;
  static var ui_select_item: <none>;
  static var ui_select_craft: <none>;
  static var ui_select_building: <none>;
  static var ui_deploy_base: <none>;
  static var ui_deploy_for_corpo: <none>;
  static var ui_beacon: other;
  static var ui_storage: <none>;
  static var ui_chest: <none>;
  static var ui_description: <none>;
  static var ui_specs: <none>;
  static var ui_recipes: <none>;
  static var ui_comp: other;
  static var ui_press_to_action: Function;
  static var ui_elevator: other;
  static var ui_max_thrust: <none>;
  static var ui_sector_label: Function;
  static var ui_navigator_target: Function;
  static var ui_item_column_name: hl.types.ArrayObj;
  static var ui_planet_fully_discovered: <none>;
  static var ui_level_up: Function;
  static var ui_unlocked_recipes: hl.types.ArrayObj;
  static var ui_message_title: <none>;
  static var ui_confirm_title: <none>;
  static var ui_permit_unlocked: Function;
  static var ui_corpo_license_unlocked: Function;
  static var ui_corpo_contract_completed: Function;
  static var ui_custo_unlocked: Function;
  static var ui_discover_sector: Function;
  static var ui_improved_knowledge: Function;
  static var ui_discover_enrichment: Function;
  static var ui_science: other;
  static var ui_start_mission_confirm: Function;
  static var ui_start_mission_notify: Function;
  static var ui_mission_target_sector: Function;
  static var ui_mission_target_system: Function;
  static var ui_mission_target_system_unknown: Function;
  static var ui_intercom_continue: <none>;
  static var ui_intercom_finish: <none>;
  static var ui_beacon_name: <none>;
  static var ui_mission_completed: Function;
  static var ui_mission_failed: Function;
  static var ui_techXP: other;
  static var ui_default_chest_name: <none>;
  static var ui_towing_title: <none>;
  static var ui_towing_desc: <none>;
  static var ui_towing_confirm: Function;
  static var ui_towing_timer_text: <none>;
  static var ui_death_title: <none>;
  static var ui_death_desc: <none>;
  static var ui_death_confirm: Function;
  static var ui_death_overweight: <none>;
  static var ui_towing_cargo_loss_title: <none>;
  static var ui_towing_cargo_loss_description: <none>;
  static var ui_blueprint_item_name: Function;
  static var ui_bus_title: <none>;
  static var ui_bus_desc: <none>;
  static var ui_bus_confirm: Function;
  static var ui_show_battery_breakdown: <none>;
  static var ui_feedback: other;
  static var ui_patch_notes_title: <none>;
  static var ui_modding: other;
  static var ui_no_shuttle_in_inventory: <none>;
  static var ui_instance_loot_recap: Function;
  static var ui_skill_selected_attachment: Function;
  static var ui_not_assigned: <none>;
  static var ui_requires_navigator: <none>;
  static var ui_max_thrust_change_tip: <none>;
  static var ui_emote_selector: <none>;
  static var ui_global_shutdown: <none>;
  static var shop_item_confirm: Function;
  static var shop_thank_you: <none>;
  static var shop_info: <none>;
  static var transfer_quadrant_title: <none>;
  static var transfer_quadrant_help: Function;
  static var transfer_quadrant_confirm: Function;
  static var ui_gain_xp: Function;
  static var ui_choose_ship: <none>;
  static var options_volume: other;
  static var options_reset_account_success: <none>;
  static var options_reset_account_failed: <none>;
  static var options_rebind: Function;
  static var options_press_a_key: <none>;
  static var options_mouse_sensitivity_ship: <none>;
  static var options_mouse_sensitivity_persona: <none>;
  static var options_fov: <none>;
  static var options_zone_not_available: <none>;
  static var options_restart_game: <none>;
  static var locate_resource_title: <none>;
  static var locate_resource_desc: Function;
  static var locate_resource_new_res: <none>;
  static var locate_resource_new_deposit: <none>;
  static var locate_resource_confirm: Function;
  static var locate_resource_not_found: <none>;
  static var locate_resource_found: Function;
  static var corpo_title_resources: <none>;
  static var corpo_title_assets: <none>;
  static var corpo_title_infos: <none>;
  static var corpo_title_contracts: <none>;
  static var corpo_title_members: <none>;
  static var corpo_title_log: <none>;
  static var corpo_title_setup_groups: <none>;
  static var corpo_title_description: <none>;
  static var corpo_no_corpo_message: <none>;
  static var corpo_ships: <none>;
  static var corpo_bases: <none>;
  static var corpo_debt: <none>;
  static var corpo_name: <none>;
  static var corpo_location: <none>;
  static var corpo_invites: <none>;
  static var corpo_pending_invites: Function;
  static var corpo_rename_title: <none>;
  static var corpo_create_title: <none>;
  static var corpo_create_label: <none>;
  static var corpo_invalid_name: <none>;
  static var corpo_duplicate_name: <none>;
  static var corpo_create_desc: <none>;
  static var corpo_contracts_count_solo: Function;
  static var corpo_contract_bad_level: <none>;
  static var corpo_contract_completed: <none>;
  static var corpo_contract_completed_desc: <none>;
  static var corpo_name_confirm: Function;
  static var corpo_no_invite_message: <none>;
  static var corpo_group_name: <none>;
  static var corpo_admin_group: <none>;
  static var corpo_member_group: <none>;
  static var corpo_null_group: <none>;
  static var corpo_invite_sent: <none>;
  static var corpo_joined_message: Function;
  static var corpo_invited_by: <none>;
  static var corpo_dismantled_name: <none>;
  static var corpo_transfer_amount: <none>;
  static var corpo_transfer_title: <none>;
  static var corpo_transfer_assets_title: <none>;
  static var corpo_transfer_asset: <none>;
  static var corpo_transfer_select: <none>;
  static var corpo_transfer_to: <none>;
  static var corpo_transfer_confirm_give: Function;
  static var corpo_transfer_confirm: Function;
  static var corpo_transfer_confirm_give_asset: Function;
  static var corpo_transfer_confirm_asset: Function;
  static var corpo_infos_default: <none>;
  static var corpo_description_default: <none>;
  static var corpo_no_public_desc: <none>;
  static var corpo_send_required_rights: <none>;
  static var corpo_send_assets_required_rights: <none>;
  static var corpo_logs: other;
  static var corpo_storages: <none>;
  static var corpo_storage_amount: <none>;
  static var corpo_contract_level: Function;
  static var corpo_contract_level_desc: Function;
  static var corpo_contract_completion_help: <none>;
  static var corpo_contract_time_help: <none>;
  static var ranking_corpo_empty: <none>;
  static var corpo_ranking_desc: <none>;
  static var mission_title: <none>;
  static var mission_empty_pin: Function;
  static var mission_title_list: <none>;
  static var mission_title_main: <none>;
  static var mission_title_active: <none>;
  static var mission_title_complete: <none>;
  static var mission_title_info: <none>;
  static var mission_title_achievements: <none>;
  static var mission_toggle_pin_help: <none>;
  static var mission_title_goals: <none>;
  static var mission_title_reward: <none>;
  static var mission_custo_reward: Function;
  static var loadout_inventory_title: <none>;
  static var loadout_progression_title: <none>;
  static var loadout_belongings_title: <none>;
  static var loadout_equipments_title: <none>;
  static var loadout_equipments_points: <none>;
  static var loadout_equipments_range: Function;
  static var loadout_rank_label: <none>;
  static var loadout_rank_level: <none>;
  static var loadout_temperature_range: Function;
  static var loadout_custo: <none>;
  static var encyclopedia_title: <none>;
  static var encyclopedia_cant_be_crafted: <none>;
  static var encyclopedia_craft_permit_required: <none>;
  static var encyclopedia_link_to_encyclopedia: <none>;
  static var encyclopedia_link_to_permit: Function;
  static var encyclopedia_level_req: Function;
  static var encyclopedia_science_req: Function;
  static var encyclopedia_goto_permit: <none>;
  static var encyclopedia_study_levels: <none>;
  static var encyclopedia_can_be_studied: <none>;
  static var encyclopedia_study_count: Function;
  static var encyclopedia_study_progress: <none>;
  static var encyclopedia_loot: <none>;
  static var encyclopedia_rare_finds: <none>;
  static var encyclopedia_sources: <none>;
  static var encyclopedia_recipe: <none>;
  static var encyclopedia_recipes: <none>;
  static var encyclopedia_blueprint_recipe: <none>;
  static var encyclopedia_blueprint_recipes: <none>;
  static var encyclopedia_construction: <none>;
  static var encyclopedia_knowledge_progress: Function;
  static var craft_time: Function;
  static var craft_added_value: <none>;
  static var craft_auto_craft_activated: <none>;
  static var craft_auto_craft_disabled: <none>;
  static var craft_item: <none>;
  static var craft_auto: <none>;
  static var craft_recipes: <none>;
  static var craft_busy: <none>;
  static var craft_additional_outputs: <none>;
  static var craft_shortcut: <none>;
  static var dlg_connecting_to_server: <none>;
  static var dlg_changing_server: <none>;
  static var dlg_loading_game: <none>;
  static var dlg_disconnected: <none>;
  static var dlg_connect_wait: <none>;
  static var dlg_couldnt_connect: <none>;
  static var dlg_wrong_version: <none>;
  static var dlg_client_error: <none>;
  static var dlg_init_error: <none>;
  static var dlg_connecting_title: <none>;
  static var dlg_empty: <none>;
  static var dlg_choice_cost_not: Function;
  static var dlg_choice_cost_has: Function;
  static var dlg_choice_cost_zero: Function;
  static var dlg_choice_gain: Function;
  static var dlg_choice_cost_use: Function;
  static var dlg_choice_cost_use_item: Function;
  static var dlg_copyright: <none>;
  static var dlg_community: <none>;
  static var contracts_title: <none>;
  static var contracts_level: Function;
  static var contracts_location: Function;
  static var contracts_rewards: <none>;
  static var contracts_expired: <none>;
  static var ship_ship: <none>;
  static var ship_attributes: <none>;
  static var ship_modules: <none>;
  static var ship_ground_not_flat: <none>;
  static var ship_landing_not_allowed: <none>;
  static var ship_underwater: <none>;
  static var ship_ship_points: Function;
  static var ship_player_name_ship: Function;
  static var ship_crushing: <none>;
  static var ship_pressure: <none>;
  static var ship_cannot_board_invalid: <none>;
  static var battery_title: <none>;
  static var battery_power_prod: <none>;
  static var battery_power_conso: <none>;
  static var battery_power_diff: <none>;
  static var battery_efficiency: <none>;
  static var battery_waste: <none>;
  static var battery_total: <none>;
  static var battery_no_batteries: <none>;
  static var battery_outrage: <none>;
  static var battery_modules_efficiency: Function;
  static var tanks_full: <none>;
  static var tanks_clear_confirm: Function;
  static var fluid_gather_action: Function;
  static var fluid_gather_no_module: <none>;
  static var fluid_gather_collecting_item: Function;
  static var fluid_gather_collecting_nothing: <none>;
  static var building_turn_on: <none>;
  static var building_turn_off: <none>;
  static var building_exchange: <none>;
  static var building_energy_management: <none>;
  static var building_energy_consumption: <none>;
  static var building_energy_production: <none>;
  static var building_status: <none>;
  static var building_efficiency: <none>;
  static var building_build_points: <none>;
  static var building_exp_avail: Function;
  static var building_deco_points: <none>;
  static var building_networks: <none>;
  static var building_power_state: Function;
  static var building_load: Function;
  static var building_status_values: hl.types.ArrayObj;
  static var building_power_state_values: hl.types.ArrayObj;
  static var building_select_fuel: <none>;
  static var building_set_liquid: <none>;
  static var building_select_liquid: <none>;
  static var building_liquid: <none>;
  static var building_progress: <none>;
  static var building_logistics: <none>;
  static var building_solar_panel_tilt: <none>;
  static var building_solar_panel_orient: <none>;
  static var building_filter_drone_item: <none>;
  static var building_drone_route_requires: Function;
  static var building_help_adjust_rotation: <none>;
  static var building_help_adjust_level: <none>;
  static var building_help_connector: <none>;
  static var building_help_connect_to: Function;
  static var building_help_solar_panel: <none>;
  static var building_obstructed_by: Function;
  static var building_remove_blueprint_confirm: <none>;
  static var building_abandoned_base: <none>;
  static var building_power_transmitter_choose: <none>;
  static var building_pathway_no_exit_point: <none>;
  static var building_processing: <none>;
  static var building_no_cistern: <none>;
  static var building_farm_temperature: other;
  static var building_farm_light: other;
  static var building_farm_settings: <none>;
  static var building_farm_zone: Function;
  static var building_farm_supplements: <none>;
  static var building_farm_filter_supplement: <none>;
  static var farm_plant_properties: <none>;
  static var farm_plant_duration: <none>;
  static var farm_plant_duration_seed: <none>;
  static var farm_plant_requirements: <none>;
  static var farm_plant_requirements_neg: <none>;
  static var farm_plant_biotags: other;
  static var farm_plant_biotag_descs: other;
  static var farm_plant_neighbor_biotag: <none>;
  static var farm_plant_variants: <none>;
  static var farm_plant_grows_into: <none>;
  static var farm_plant_products: <none>;
  static var farm_plant_adjacency: <none>;
  static var farm_plant_enrichment: <none>;
  static var logistics_import: <none>;
  static var logistics_export: <none>;
  static var logistics_no_export: <none>;
  static var logistics_no_import: <none>;
  static var logistics_inactive: <none>;
  static var logistics_returning: <none>;
  static var logistics_incoming: <none>;
  static var logistics_outgoing: <none>;
  static var logistics_select_destination: <none>;
  static var logistics_start_route: <none>;
  static var logistics_create_route: <none>;
  static var logistics_modify_route: <none>;
  static var logistics_edit_route: <none>;
  static var logistics_send_shuttle: <none>;
  static var logistics_return_here: <none>;
  static var logistics_returning_route: <none>;
  static var logistics_select_item_to_import: <none>;
  static var logistics_select_item_to_export: <none>;
  static var logistics_set_max: <none>;
  static var logistics_cannot_create_route_with_no_items: <none>;
  static var logistics_export_item_unavailable: Function;
  static var logistics_name_already_used: <none>;
  static var logistics_name_must_not_be_empty: <none>;
  static var logistics_station_no_storage: <none>;
  static var logistics_station_no_storage_possible: <none>;
  static var logistics_target_too_far: <none>;
  static var market_store_name: <none>;
  static var market_buy: <none>;
  static var market_sell: <none>;
  static var market_trade: <none>;
  static var market_store: <none>;
  static var market_store_in: <none>;
  static var market_store_out: <none>;
  static var market_tradestation: <none>;
  static var market_unsellable: <none>;
  static var market_balance: <none>;
  static var market_confirmBuyoutSell: Function;
  static var market_confirmBuyoutBuy: Function;
  static var market_confirmBuyoutTradeWinCredits: Function;
  static var market_confirmBuyoutTradeLoseCredits: Function;
  static var market_title: Function;
  static var market_select_item: <none>;
  static var market_sell_amount: <none>;
  static var market_sell_price: <none>;
  static var market_buy_avg_text: Function;
  static var market_sell_avg_text: Function;
  static var market_sell_no_price: <none>;
  static var market_tax_text: Function;
  static var market_orders: <none>;
  static var market_sell_tax_tip: Function;
  static var market_sell_avg_price_tip: <none>;
  static var market_select_buy_title: <none>;
  static var market_select_sell_title: <none>;
  static var market_no_corpo: <none>;
  static var market_no_storage: <none>;
  static var market_not_enough_storage: <none>;
  static var market_not_enough_fee_money: <none>;
  static var market_sell_order_done: <none>;
  static var market_sell_order_fail: <none>;
  static var market_no_item_order: <none>;
  static var market_buy_order_done: <none>;
  static var market_buy_order_fail: <none>;
  static var market_price_too_low: Function;
  static var market_order_expire: Function;
  static var market_sellOrder: <none>;
  static var market_sellOrderFor: Function;
  static var market_seller: <none>;
  static var huds_space_base_default_name: <none>;
  static var huds_resource_need_scan: <none>;
  static var huds_pathway: Function;
  static var tips_ftl_requires: Function;
  static var tips_ftl_required_attribute_error: Function;
  static var tips_unknown_system: <none>;
  static var tips_default_item_desc: Function;
  static var tips_required_attribute_error: Function;
  static var tips_ftl_skill_key: Function;
  static var tips_ftl_charging: Function;
  static var tips_teleporting_to: Function;
  static var tips_equipment_destroyed: <none>;
  static var tips_experience_required: <none>;
  static var tips_ship_user: Function;
  static var combat_unknown_model: <none>;
  static var combat_remaining_dist_to_engage: Function;
  static var combat_nearest_lock: Function;
  static var combat_engage_action: Function;
  static var combat_approach_warning: <none>;
  static var combat_miss: <none>;
  static var combat_absorb: <none>;
  static var ship_editor_choose_ship: <none>;
  static var ship_editor_blueprint: <none>;
  static var ship_editor_from_clipboard: <none>;
  static var ship_editor_ship: <none>;
  static var ship_editor_piece: <none>;
  static var ship_editor_label_rotate: <none>;
  static var ship_editor_label_scale: <none>;
  static var ship_editor_label_alpha: <none>;
  static var ship_editor_label_stretch: <none>;
  static var ship_editor_label_thickness: <none>;
  static var ship_editor_label_priority: <none>;
  static var ship_editor_load_blueprint: <none>;
  static var ship_editor_no_files: <none>;
  static var ship_editor_delete: <none>;
  static var ship_editor_load: <none>;
  static var ship_editor_confirm_delete: Function;
  static var ship_editor_default_group_title: <none>;
  static var ship_editor_leave_confirm_message: <none>;
  static var ship_editor_invalid_ship_title: <none>;
  static var ship_editor_color: <none>;
  static var ship_editor_colors: <none>;
  static var ship_editor_decal: <none>;
  static var ship_editor_decals: <none>;
  static var ship_editor_skills_selector: <none>;
  static var ship_editor_skill_settings: <none>;
  static var ship_editor_power_toggle: <none>;
  static var ship_editor_ammo_selection: <none>;
  static var ship_editor_no_module: <none>;
  static var ship_editor_ship_stats: <none>;
  static var ship_editor_modify_skill: <none>;
  static var ship_editor_color_uppercase: <none>;
  static var ship_editor_ship_colors_uppercase: <none>;
  static var ship_editor_group_colors_uppercase: <none>;
  static var ship_editor_custom_color_uppercase: <none>;
  static var ship_editor_material_uppercase: <none>;
  static var ship_editor_assembly: <none>;
  static var ship_editor_tools: <none>;
  static var ship_editor_customization: <none>;
  static var ship_editor_inventory: <none>;
  static var ship_editor_requires_structure_access: Function;
  static var ship_editor_requires_deco_access: Function;
  static var ship_editor_requires_decal_access: Function;
  static var ship_editor_need_repair: <none>;
  static var ship_editor_remove_unknown_decal: <none>;
  static var character_creation_title: <none>;
  static var character_creation_name: <none>;
  static var character_creation_invalid_name: <none>;
  static var character_creation_validate: <none>;
  static var character_creation_body: <none>;
  static var character_creation_body_type: <none>;
  static var character_creation_outfit: <none>;
  static var character_creation_face: <none>;
  static var character_creation_face_type: <none>;
  static var character_creation_skin_color: <none>;
  static var character_creation_eyes_color: <none>;
  static var character_creation_hair: <none>;
  static var character_creation_haircut: <none>;
  static var character_creation_hair_color: <none>;
  static var character_creation_hair_secondary_color: <none>;
  static var galaxy_discovered: <none>;
  static var galaxy_not_discovered: <none>;
  static var galaxy_telluric_planet: <none>;
  static var galaxy_ocean_planet: <none>;
  static var galaxy_station: <none>;
  static var galaxy_stations: <none>;
  static var galaxy_deposits: <none>;
  static var galaxy_resources: <none>;
  static var galaxy_conditions: <none>;
  static var galaxy_missions: <none>;
  static var galaxy_floors: <none>;
  static var galaxy_sector: <none>;
  static var galaxy_owner: <none>;
  static var galaxy_finished: <none>;
  static var galaxy_accessible: <none>;
  static var galaxy_required_level: <none>;
  static var galaxy_map_pan: <none>;
  static var galaxy_map_zoom: <none>;
  static var galaxy_map_show_path: <none>;
  static var galaxy_nav_no_path: <none>;
  static var galaxy_nav_unknown: <none>;
  static var galaxy_distance: <none>;
  static var interaction_wire_details: Function;
  static var ctrl_alt_mouse: Function;
  static var menu_quadrant: Function;
  static var menu_region: Function;
  static var menu_choose_quadrant: <none>;
  static var menu_confirm_quadrant: Function;
  static var menu_choose_save: <none>;
  static var menu_default_save: <none>;
  static var menu_player: Function;
  static var demo: other;
  static var cistern_tank: <none>;
  static var cistern_other: <none>;
  static var popups_planet_discover_progress: <none>;
  static var permits_requires: Function;
  static var permits_upkeep_price: Function;
  static var unknown_object: <none>;
  static var welcome_tests: <none>;
  static var regions: other;
  static var teleport_target_tip: Function;
  static var teleport_target_not_set_tip: <none>;

  static function resolve(id: <none>): <none> {
    // resolve@551
    // get_value@642
    var val = get_value($Data.text.resolve(id, null, null));
    if (val.constructorIndex == 0) {
      var t = val.0;
      return t;
    }
    // __add__@21
    // thrown@23
    throw thrown("Invalid text kind: " + id)
  }

  static function reload() {
    // get@532
    var __o = $Data.text.byId.get("ui_time_days");
    var ui_time_days_value = __o["value"];
    $Texts.ui_time_days = ui_time_days_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_time_hours");
    var ui_time_hours_value = __o["value"];
    $Texts.ui_time_hours = ui_time_hours_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_time_minutes");
    var ui_time_minutes_value = __o["value"];
    $Texts.ui_time_minutes = ui_time_minutes_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_time_seconds");
    var ui_time_seconds_value = __o["value"];
    $Texts.ui_time_seconds = ui_time_seconds_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_input");
    var ui_input_value = __o["value"];
    $Texts.ui_input = ui_input_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_output");
    var ui_output_value = __o["value"];
    $Texts.ui_output = ui_output_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_skills");
    var ui_skills_value = __o["value"];
    $Texts.ui_skills = ui_skills_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_submit");
    var ui_submit_value = __o["value"];
    $Texts.ui_submit = ui_submit_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_yes");
    var ui_yes_value = __o["value"];
    $Texts.ui_yes = ui_yes_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_no");
    var ui_no_value = __o["value"];
    $Texts.ui_no = ui_no_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_warning");
    var ui_warning_value = __o["value"];
    $Texts.ui_warning = ui_warning_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_continue_btn");
    var ui_continue_btn_value = __o["value"];
    $Texts.ui_continue_btn = ui_continue_btn_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_cancel");
    var ui_cancel_value = __o["value"];
    $Texts.ui_cancel = ui_cancel_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_planet");
    var ui_planet_value = __o["value"];
    $Texts.ui_planet = ui_planet_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_sector");
    var ui_sector_value = __o["value"];
    $Texts.ui_sector = ui_sector_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_distance");
    var ui_distance_value = __o["value"];
    // closure : <none>@17681
    $Texts.ui_distance = ui_distance_value.<none>;
    // get@532
    __o = $Data.text.byId.get("ui_distance_meters");
    var ui_distance_meters_value = __o["value"];
    // closure : <none>@17683
    $Texts.ui_distance_meters = ui_distance_meters_value.<none>;
    // get@532
    __o = $Data.text.byId.get("ui_price");
    var ui_price_value = __o["value"];
    $Texts.ui_price = ui_price_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_ingredients");
    var ui_ingredients_value = __o["value"];
    $Texts.ui_ingredients = ui_ingredients_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_msg_docking_to");
    var ui_msg_docking_to_value = __o["value"];
    // closure : <none>@17684
    $Texts.ui_msg_docking_to = ui_msg_docking_to_value.<none>;
    // get@532
    __o = $Data.text.byId.get("ui_msg_undocking");
    var ui_msg_undocking_value = __o["value"];
    $Texts.ui_msg_undocking = ui_msg_undocking_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_inventory");
    var ui_inventory_value = __o["value"];
    $Texts.ui_inventory = ui_inventory_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_all");
    var ui_all_value = __o["value"];
    $Texts.ui_all = ui_all_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_select_item");
    var ui_select_item_value = __o["value"];
    $Texts.ui_select_item = ui_select_item_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_select_craft");
    var ui_select_craft_value = __o["value"];
    $Texts.ui_select_craft = ui_select_craft_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_select_building");
    var ui_select_building_value = __o["value"];
    $Texts.ui_select_building = ui_select_building_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_deploy_base");
    var ui_deploy_base_value = __o["value"];
    $Texts.ui_deploy_base = ui_deploy_base_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_deploy_for_corpo");
    var ui_deploy_for_corpo_value = __o["value"];
    $Texts.ui_deploy_for_corpo = ui_deploy_for_corpo_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_beacon");
    var ui_beacon_value = __o["value"];
    var ui_beacon_group = ui_beacon_value["group"];
    var ui_beacon_ref = null;
    var ui_beacon_format_value = ui_beacon_group.array(0)["value"];
    // closure : <none>@17685
    var ui_beacon_format = ui_beacon_format_value.<none>;
    var ui_beacon_deposits_value = ui_beacon_group.array(1)["value"];
    // closure : <none>@17686
    var ui_beacon_deposits = ui_beacon_deposits_value.<none>;
    var ui_beacon_found_deposit_value = ui_beacon_group.array(2)["value"];
    var ui_beacon_found_deposit = ui_beacon_found_deposit_value["text"];
    var ui_beacon_position_value = ui_beacon_group.array(3)["value"];
    var ui_beacon_position = ui_beacon_position_value["text"];
    var ui_beacon_instance_value = ui_beacon_group.array(4)["value"];
    var ui_beacon_instance = ui_beacon_instance_value["text"];
    var ui_beacon_abandoned_base_value = ui_beacon_group.array(5)["value"];
    var ui_beacon_abandoned_base = ui_beacon_abandoned_base_value["text"];
    var ui_beacon_keys.0 = "format";
    var ui_beacon_keys.1 = "deposits";
    ui_beacon_ref = {abandoned_base: ui_beacon_abandoned_base, deposits: ui_beacon_deposits, format: ui_beacon_format, found_deposit: ui_beacon_found_deposit, instance: ui_beacon_instance, position: ui_beacon_position};
    $Texts.ui_beacon = ui_beacon_ref;
    // get@532
    __o = $Data.text.byId.get("ui_storage");
    var ui_storage_value = __o["value"];
    $Texts.ui_storage = ui_storage_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_chest");
    var ui_chest_value = __o["value"];
    $Texts.ui_chest = ui_chest_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_description");
    var ui_description_value = __o["value"];
    $Texts.ui_description = ui_description_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_specs");
    var ui_specs_value = __o["value"];
    $Texts.ui_specs = ui_specs_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_recipes");
    var ui_recipes_value = __o["value"];
    $Texts.ui_recipes = ui_recipes_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_comp");
    var ui_comp_value = __o["value"];
    var ui_comp_group = ui_comp_value["group"];
    var ui_comp_ref = null;
    var ui_comp_altitude_tag_value = ui_comp_group.array(0)["value"];
    var ui_comp_altitude_tag = ui_comp_altitude_tag_value["text"];
    var ui_comp_temperature_tag_value = ui_comp_group.array(1)["value"];
    var ui_comp_temperature_tag = ui_comp_temperature_tag_value["text"];
    var ui_comp_temperature_val_value = ui_comp_group.array(2)["value"];
    // closure : <none>@17687
    var ui_comp_temperature_val = ui_comp_temperature_val_value.<none>;
    var ui_comp_pressure_tag_value = ui_comp_group.array(3)["value"];
    var ui_comp_pressure_tag = ui_comp_pressure_tag_value["text"];
    var ui_comp_keys.0 = "altitude_tag";
    var ui_comp_keys.1 = "temperature_tag";
    ui_comp_ref = {altitude_tag: ui_comp_altitude_tag, pressure_tag: ui_comp_pressure_tag, temperature_tag: ui_comp_temperature_tag, temperature_val: ui_comp_temperature_val};
    $Texts.ui_comp = ui_comp_ref;
    // get@532
    __o = $Data.text.byId.get("ui_press_to_action");
    var ui_press_to_action_value = __o["value"];
    // closure : <none>@17688
    $Texts.ui_press_to_action = ui_press_to_action_value.<none>;
    // get@532
    __o = $Data.text.byId.get("ui_elevator");
    var ui_elevator_value = __o["value"];
    var ui_elevator_group = ui_elevator_value["group"];
    var ui_elevator_ref = null;
    var ui_elevator_level_control_value = ui_elevator_group.array(0)["value"];
    var ui_elevator_level_control = ui_elevator_level_control_value["text"];
    var ui_elevator_services_value = ui_elevator_group.array(1)["value"];
    var ui_elevator_services = ui_elevator_services_value["text"];
    var ui_elevator_docks_value = ui_elevator_group.array(2)["value"];
    var ui_elevator_docks = ui_elevator_docks_value["text"];
    var ui_elevator_ships_docked_value = ui_elevator_group.array(3)["value"];
    var ui_elevator_ships_docked = ui_elevator_ships_docked_value["text"];
    var ui_elevator_no_docks_value = ui_elevator_group.array(4)["value"];
    var ui_elevator_no_docks = ui_elevator_no_docks_value["text"];
    var ui_elevator_no_services_value = ui_elevator_group.array(5)["value"];
    var ui_elevator_no_services = ui_elevator_no_services_value["text"];
    var ui_elevator_keys.0 = "level_control";
    var ui_elevator_keys.1 = "services";
    ui_elevator_ref = {docks: ui_elevator_docks, level_control: ui_elevator_level_control, no_docks: ui_elevator_no_docks, no_services: ui_elevator_no_services, services: ui_elevator_services, ships_docked: ui_elevator_ships_docked};
    $Texts.ui_elevator = ui_elevator_ref;
    // get@532
    __o = $Data.text.byId.get("ui_max_thrust");
    var ui_max_thrust_value = __o["value"];
    $Texts.ui_max_thrust = ui_max_thrust_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_sector_label");
    var ui_sector_label_value = __o["value"];
    // closure : <none>@17689
    $Texts.ui_sector_label = ui_sector_label_value.<none>;
    // get@532
    __o = $Data.text.byId.get("ui_navigator_target");
    var ui_navigator_target_value = __o["value"];
    // closure : <none>@17690
    $Texts.ui_navigator_target = ui_navigator_target_value.<none>;
    // get@532
    __o = $Data.text.byId.get("ui_item_column_name");
    var ui_item_column_name_value = __o["value"];
    // alloc_array@333
    // <none>@334
    // alloc@626
    while (ui_item_column_name_value["list"].get_length() > 0) {
      // get_length@552
      var l = ui_item_column_name_value["list"].array(0);
      0++;
      // push@559
    }
    $Texts.ui_item_column_name = alloc(<none>(alloc_array([missing expr], 0)), true);
    // get@532
    __o = $Data.text.byId.get("ui_planet_fully_discovered");
    var ui_planet_fully_discovered_value = __o["value"];
    $Texts.ui_planet_fully_discovered = ui_planet_fully_discovered_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_level_up");
    var ui_level_up_value = __o["value"];
    // closure : <none>@17691
    $Texts.ui_level_up = ui_level_up_value.<none>;
    // get@532
    __o = $Data.text.byId.get("ui_unlocked_recipes");
    var ui_unlocked_recipes_value = __o["value"];
    // alloc_array@333
    // <none>@334
    // alloc@626
    while (ui_unlocked_recipes_value["list"].get_length() > 0) {
      // get_length@552
      l = ui_unlocked_recipes_value["list"].array(0);
      0++;
      // push@559
    }
    $Texts.ui_unlocked_recipes = alloc(<none>(alloc_array([missing expr], 0)), true);
    // get@532
    __o = $Data.text.byId.get("ui_message_title");
    var ui_message_title_value = __o["value"];
    $Texts.ui_message_title = ui_message_title_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_confirm_title");
    var ui_confirm_title_value = __o["value"];
    $Texts.ui_confirm_title = ui_confirm_title_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_permit_unlocked");
    var ui_permit_unlocked_value = __o["value"];
    // closure : <none>@17692
    $Texts.ui_permit_unlocked = ui_permit_unlocked_value.<none>;
    // get@532
    __o = $Data.text.byId.get("ui_corpo_license_unlocked");
    var ui_corpo_license_unlocked_value = __o["value"];
    // closure : <none>@17693
    $Texts.ui_corpo_license_unlocked = ui_corpo_license_unlocked_value.<none>;
    // get@532
    __o = $Data.text.byId.get("ui_corpo_contract_completed");
    var ui_corpo_contract_completed_value = __o["value"];
    // closure : <none>@17694
    $Texts.ui_corpo_contract_completed = ui_corpo_contract_completed_value.<none>;
    // get@532
    __o = $Data.text.byId.get("ui_custo_unlocked");
    var ui_custo_unlocked_value = __o["value"];
    // closure : <none>@17695
    $Texts.ui_custo_unlocked = ui_custo_unlocked_value.<none>;
    // get@532
    __o = $Data.text.byId.get("ui_discover_sector");
    var ui_discover_sector_value = __o["value"];
    // closure : <none>@17696
    $Texts.ui_discover_sector = ui_discover_sector_value.<none>;
    // get@532
    __o = $Data.text.byId.get("ui_improved_knowledge");
    var ui_improved_knowledge_value = __o["value"];
    // closure : <none>@17697
    $Texts.ui_improved_knowledge = ui_improved_knowledge_value.<none>;
    // get@532
    __o = $Data.text.byId.get("ui_discover_enrichment");
    var ui_discover_enrichment_value = __o["value"];
    // closure : <none>@17698
    $Texts.ui_discover_enrichment = ui_discover_enrichment_value.<none>;
    // get@532
    __o = $Data.text.byId.get("ui_science");
    var ui_science_value = __o["value"];
    var ui_science_group = ui_science_value["group"];
    var ui_science_ref = null;
    var ui_science_laboratory_value = ui_science_group.array(0)["value"];
    var ui_science_laboratory = ui_science_laboratory_value["text"];
    var ui_science_study_materials_title_value = ui_science_group.array(1)["value"];
    var ui_science_study_materials_title = ui_science_study_materials_title_value["text"];
    var ui_science_studying_title_value = ui_science_group.array(2)["value"];
    var ui_science_studying_title = ui_science_studying_title_value["text"];
    var ui_science_study_complete_value = ui_science_group.array(3)["value"];
    var ui_science_study_complete = ui_science_study_complete_value["text"];
    var ui_science_study_rewards_title_value = ui_science_group.array(4)["value"];
    var ui_science_study_rewards_title = ui_science_study_rewards_title_value["text"];
    var ui_science_study_ready_value = ui_science_group.array(5)["value"];
    // closure : <none>@17699
    var ui_science_study_ready = ui_science_study_ready_value.<none>;
    var ui_science_study_labels_value = ui_science_group.array(6)["value"];
    // alloc_array@333
    // <none>@334
    // alloc@626
    var ui_science_study_labels = alloc(<none>(alloc_array([missing expr], 0)), true);
    while (ui_science_study_labels_value["list"].get_length() > 0) {
      // get_length@552
      l = ui_science_study_labels_value["list"].array(0);
      0++;
      // push@559
    }
    var ui_science_keys.0 = "laboratory";
    var ui_science_keys.1 = "study_materials_title";
    ui_science_ref = {laboratory: ui_science_laboratory, study_complete: ui_science_study_complete, study_labels: ui_science_study_labels, study_materials_title: ui_science_study_materials_title, study_ready: ui_science_study_ready, study_rewards_title: ui_science_study_rewards_title, studying_title: ui_science_studying_title};
    $Texts.ui_science = ui_science_ref;
    // get@532
    __o = $Data.text.byId.get("ui_start_mission_confirm");
    var ui_start_mission_confirm_value = __o["value"];
    // closure : <none>@17700
    $Texts.ui_start_mission_confirm = ui_start_mission_confirm_value.<none>;
    // get@532
    __o = $Data.text.byId.get("ui_start_mission_notify");
    var ui_start_mission_notify_value = __o["value"];
    // closure : <none>@17701
    $Texts.ui_start_mission_notify = ui_start_mission_notify_value.<none>;
    // get@532
    __o = $Data.text.byId.get("ui_mission_target_sector");
    var ui_mission_target_sector_value = __o["value"];
    // closure : <none>@17702
    $Texts.ui_mission_target_sector = ui_mission_target_sector_value.<none>;
    // get@532
    __o = $Data.text.byId.get("ui_mission_target_system");
    var ui_mission_target_system_value = __o["value"];
    // closure : <none>@17703
    $Texts.ui_mission_target_system = ui_mission_target_system_value.<none>;
    // get@532
    __o = $Data.text.byId.get("ui_mission_target_system_unknown");
    var ui_mission_target_system_unknown_value = __o["value"];
    // closure : <none>@17704
    $Texts.ui_mission_target_system_unknown = ui_mission_target_system_unknown_value.<none>;
    // get@532
    __o = $Data.text.byId.get("ui_intercom_continue");
    var ui_intercom_continue_value = __o["value"];
    $Texts.ui_intercom_continue = ui_intercom_continue_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_intercom_finish");
    var ui_intercom_finish_value = __o["value"];
    $Texts.ui_intercom_finish = ui_intercom_finish_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_beacon_name");
    var ui_beacon_name_value = __o["value"];
    $Texts.ui_beacon_name = ui_beacon_name_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_mission_completed");
    var ui_mission_completed_value = __o["value"];
    // closure : <none>@17705
    $Texts.ui_mission_completed = ui_mission_completed_value.<none>;
    // get@532
    __o = $Data.text.byId.get("ui_mission_failed");
    var ui_mission_failed_value = __o["value"];
    // closure : <none>@17706
    $Texts.ui_mission_failed = ui_mission_failed_value.<none>;
    // get@532
    __o = $Data.text.byId.get("ui_techXP");
    var ui_techXP_value = __o["value"];
    var ui_techXP_group = ui_techXP_value["group"];
    var ui_techXP_ref = null;
    var ui_techXP_title_value = ui_techXP_group.array(0)["value"];
    var ui_techXP_title = ui_techXP_title_value["text"];
    var ui_techXP_desc_value = ui_techXP_group.array(1)["value"];
    var ui_techXP_desc = ui_techXP_desc_value["text"];
    var ui_techXP_full_value = ui_techXP_group.array(2)["value"];
    var ui_techXP_full = ui_techXP_full_value["text"];
    var ui_techXP_to_claim_value = ui_techXP_group.array(3)["value"];
    // closure : <none>@17707
    var ui_techXP_to_claim = ui_techXP_to_claim_value.<none>;
    var ui_techXP_no_claim_value = ui_techXP_group.array(4)["value"];
    var ui_techXP_no_claim = ui_techXP_no_claim_value["text"];
    var ui_techXP_claim_xp_value = ui_techXP_group.array(5)["value"];
    var ui_techXP_claim_xp = ui_techXP_claim_xp_value["text"];
    var ui_techXP_keys.0 = "title";
    var ui_techXP_keys.1 = "desc";
    ui_techXP_ref = {claim_xp: ui_techXP_claim_xp, desc: ui_techXP_desc, full: ui_techXP_full, no_claim: ui_techXP_no_claim, title: ui_techXP_title, to_claim: ui_techXP_to_claim};
    $Texts.ui_techXP = ui_techXP_ref;
    // get@532
    __o = $Data.text.byId.get("ui_default_chest_name");
    var ui_default_chest_name_value = __o["value"];
    $Texts.ui_default_chest_name = ui_default_chest_name_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_towing_title");
    var ui_towing_title_value = __o["value"];
    $Texts.ui_towing_title = ui_towing_title_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_towing_desc");
    var ui_towing_desc_value = __o["value"];
    $Texts.ui_towing_desc = ui_towing_desc_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_towing_confirm");
    var ui_towing_confirm_value = __o["value"];
    // closure : <none>@17708
    $Texts.ui_towing_confirm = ui_towing_confirm_value.<none>;
    // get@532
    __o = $Data.text.byId.get("ui_towing_timer_text");
    var ui_towing_timer_text_value = __o["value"];
    $Texts.ui_towing_timer_text = ui_towing_timer_text_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_death_title");
    var ui_death_title_value = __o["value"];
    $Texts.ui_death_title = ui_death_title_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_death_desc");
    var ui_death_desc_value = __o["value"];
    $Texts.ui_death_desc = ui_death_desc_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_death_confirm");
    var ui_death_confirm_value = __o["value"];
    // closure : <none>@17709
    $Texts.ui_death_confirm = ui_death_confirm_value.<none>;
    // get@532
    __o = $Data.text.byId.get("ui_death_overweight");
    var ui_death_overweight_value = __o["value"];
    $Texts.ui_death_overweight = ui_death_overweight_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_towing_cargo_loss_title");
    var ui_towing_cargo_loss_title_value = __o["value"];
    $Texts.ui_towing_cargo_loss_title = ui_towing_cargo_loss_title_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_towing_cargo_loss_description");
    var ui_towing_cargo_loss_description_value = __o["value"];
    $Texts.ui_towing_cargo_loss_description = ui_towing_cargo_loss_description_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_blueprint_item_name");
    var ui_blueprint_item_name_value = __o["value"];
    // closure : <none>@17710
    $Texts.ui_blueprint_item_name = ui_blueprint_item_name_value.<none>;
    // get@532
    __o = $Data.text.byId.get("ui_bus_title");
    var ui_bus_title_value = __o["value"];
    $Texts.ui_bus_title = ui_bus_title_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_bus_desc");
    var ui_bus_desc_value = __o["value"];
    $Texts.ui_bus_desc = ui_bus_desc_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_bus_confirm");
    var ui_bus_confirm_value = __o["value"];
    // closure : <none>@17711
    $Texts.ui_bus_confirm = ui_bus_confirm_value.<none>;
    // get@532
    __o = $Data.text.byId.get("ui_show_battery_breakdown");
    var ui_show_battery_breakdown_value = __o["value"];
    $Texts.ui_show_battery_breakdown = ui_show_battery_breakdown_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_feedback");
    var ui_feedback_value = __o["value"];
    var ui_feedback_group = ui_feedback_value["group"];
    var ui_feedback_ref = null;
    var ui_feedback_title_value = ui_feedback_group.array(0)["value"];
    var ui_feedback_title = ui_feedback_title_value["text"];
    var ui_feedback_category_value = ui_feedback_group.array(1)["value"];
    var ui_feedback_category = ui_feedback_category_value["text"];
    var ui_feedback_message_value = ui_feedback_group.array(2)["value"];
    var ui_feedback_message = ui_feedback_message_value["text"];
    var ui_feedback_confirm_value = ui_feedback_group.array(3)["value"];
    var ui_feedback_confirm = ui_feedback_confirm_value["text"];
    var ui_feedback_sent_value = ui_feedback_group.array(4)["value"];
    var ui_feedback_sent = ui_feedback_sent_value["text"];
    var ui_feedback_desc_value = ui_feedback_group.array(5)["value"];
    var ui_feedback_desc = ui_feedback_desc_value["text"];
    var ui_feedback_keys.0 = "title";
    var ui_feedback_keys.1 = "category";
    ui_feedback_ref = {category: ui_feedback_category, confirm: ui_feedback_confirm, desc: ui_feedback_desc, message: ui_feedback_message, sent: ui_feedback_sent, title: ui_feedback_title};
    $Texts.ui_feedback = ui_feedback_ref;
    // get@532
    __o = $Data.text.byId.get("ui_patch_notes_title");
    var ui_patch_notes_title_value = __o["value"];
    $Texts.ui_patch_notes_title = ui_patch_notes_title_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_modding");
    var ui_modding_value = __o["value"];
    var ui_modding_group = ui_modding_value["group"];
    var ui_modding_ref = null;
    var ui_modding_title_value = ui_modding_group.array(0)["value"];
    var ui_modding_title = ui_modding_title_value["text"];
    var ui_modding_set_item_value = ui_modding_group.array(1)["value"];
    var ui_modding_set_item = ui_modding_set_item_value["text"];
    var ui_modding_set_patches_value = ui_modding_group.array(2)["value"];
    var ui_modding_set_patches = ui_modding_set_patches_value["text"];
    var ui_modding_item_value = ui_modding_group.array(3)["value"];
    var ui_modding_item = ui_modding_item_value["text"];
    var ui_modding_slots_value = ui_modding_group.array(4)["value"];
    var ui_modding_slots = ui_modding_slots_value["text"];
    var ui_modding_keys.0 = "title";
    var ui_modding_keys.1 = "set_item";
    ui_modding_ref = {item: ui_modding_item, set_item: ui_modding_set_item, set_patches: ui_modding_set_patches, slots: ui_modding_slots, title: ui_modding_title};
    $Texts.ui_modding = ui_modding_ref;
    // get@532
    __o = $Data.text.byId.get("ui_no_shuttle_in_inventory");
    var ui_no_shuttle_in_inventory_value = __o["value"];
    $Texts.ui_no_shuttle_in_inventory = ui_no_shuttle_in_inventory_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_instance_loot_recap");
    var ui_instance_loot_recap_value = __o["value"];
    // closure : <none>@17712
    $Texts.ui_instance_loot_recap = ui_instance_loot_recap_value.<none>;
    // get@532
    __o = $Data.text.byId.get("ui_skill_selected_attachment");
    var ui_skill_selected_attachment_value = __o["value"];
    // closure : <none>@17713
    $Texts.ui_skill_selected_attachment = ui_skill_selected_attachment_value.<none>;
    // get@532
    __o = $Data.text.byId.get("ui_not_assigned");
    var ui_not_assigned_value = __o["value"];
    $Texts.ui_not_assigned = ui_not_assigned_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_requires_navigator");
    var ui_requires_navigator_value = __o["value"];
    $Texts.ui_requires_navigator = ui_requires_navigator_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_max_thrust_change_tip");
    var ui_max_thrust_change_tip_value = __o["value"];
    $Texts.ui_max_thrust_change_tip = ui_max_thrust_change_tip_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_emote_selector");
    var ui_emote_selector_value = __o["value"];
    $Texts.ui_emote_selector = ui_emote_selector_value["text"];
    // get@532
    __o = $Data.text.byId.get("ui_global_shutdown");
    var ui_global_shutdown_value = __o["value"];
    $Texts.ui_global_shutdown = ui_global_shutdown_value["text"];
    // get@532
    __o = $Data.text.byId.get("shop_item_confirm");
    var shop_item_confirm_value = __o["value"];
    // closure : <none>@17714
    $Texts.shop_item_confirm = shop_item_confirm_value.<none>;
    // get@532
    __o = $Data.text.byId.get("shop_thank_you");
    var shop_thank_you_value = __o["value"];
    $Texts.shop_thank_you = shop_thank_you_value["text"];
    // get@532
    __o = $Data.text.byId.get("shop_info");
    var shop_info_value = __o["value"];
    $Texts.shop_info = shop_info_value["text"];
    // get@532
    __o = $Data.text.byId.get("transfer_quadrant_title");
    var transfer_quadrant_title_value = __o["value"];
    $Texts.transfer_quadrant_title = transfer_quadrant_title_value["text"];
    // get@532
    __o = $Data.text.byId.get("transfer_quadrant_help");
    var transfer_quadrant_help_value = __o["value"];
    // closure : <none>@17715
    $Texts.transfer_quadrant_help = transfer_quadrant_help_value.<none>;
    // get@532
    __o = $Data.text.byId.get("transfer_quadrant_confirm");
    var transfer_quadrant_confirm_value = __o["value"];
    // closure : <none>@17716
    $Texts.transfer_quadrant_confirm = transfer_quadrant_confirm_value.<none>;
    // get@532
    __o = $Data.text.byId.get("ui_gain_xp");
    var ui_gain_xp_value = __o["value"];
    // closure : <none>@17717
    $Texts.ui_gain_xp = ui_gain_xp_value.<none>;
    // get@532
    __o = $Data.text.byId.get("ui_choose_ship");
    var ui_choose_ship_value = __o["value"];
    $Texts.ui_choose_ship = ui_choose_ship_value["text"];
    // get@532
    __o = $Data.text.byId.get("options_volume");
    var options_volume_value = __o["value"];
    var options_volume_group = options_volume_value["group"];
    var options_volume_ref = null;
    var options_volume_global_value = options_volume_group.array(0)["value"];
    var options_volume_global = options_volume_global_value["text"];
    var options_volume_music_value = options_volume_group.array(1)["value"];
    var options_volume_music = options_volume_music_value["text"];
    var options_volume_ambient_value = options_volume_group.array(2)["value"];
    var options_volume_ambient = options_volume_ambient_value["text"];
    var options_volume_sfx_value = options_volume_group.array(3)["value"];
    var options_volume_sfx = options_volume_sfx_value["text"];
    var options_volume_voice_value = options_volume_group.array(4)["value"];
    var options_volume_voice = options_volume_voice_value["text"];
    var options_volume_keys.0 = "global";
    var options_volume_keys.1 = "music";
    options_volume_ref = {ambient: options_volume_ambient, global: options_volume_global, music: options_volume_music, sfx: options_volume_sfx, voice: options_volume_voice};
    $Texts.options_volume = options_volume_ref;
    // get@532
    __o = $Data.text.byId.get("options_reset_account_success");
    var options_reset_account_success_value = __o["value"];
    $Texts.options_reset_account_success = options_reset_account_success_value["text"];
    // get@532
    __o = $Data.text.byId.get("options_reset_account_failed");
    var options_reset_account_failed_value = __o["value"];
    $Texts.options_reset_account_failed = options_reset_account_failed_value["text"];
    // get@532
    __o = $Data.text.byId.get("options_rebind");
    var options_rebind_value = __o["value"];
    // closure : <none>@17718
    $Texts.options_rebind = options_rebind_value.<none>;
    // get@532
    __o = $Data.text.byId.get("options_press_a_key");
    var options_press_a_key_value = __o["value"];
    $Texts.options_press_a_key = options_press_a_key_value["text"];
    // get@532
    __o = $Data.text.byId.get("options_mouse_sensitivity_ship");
    var options_mouse_sensitivity_ship_value = __o["value"];
    $Texts.options_mouse_sensitivity_ship = options_mouse_sensitivity_ship_value["text"];
    // get@532
    __o = $Data.text.byId.get("options_mouse_sensitivity_persona");
    var options_mouse_sensitivity_persona_value = __o["value"];
    $Texts.options_mouse_sensitivity_persona = options_mouse_sensitivity_persona_value["text"];
    // get@532
    __o = $Data.text.byId.get("options_fov");
    var options_fov_value = __o["value"];
    $Texts.options_fov = options_fov_value["text"];
    // get@532
    __o = $Data.text.byId.get("options_zone_not_available");
    var options_zone_not_available_value = __o["value"];
    $Texts.options_zone_not_available = options_zone_not_available_value["text"];
    // get@532
    __o = $Data.text.byId.get("options_restart_game");
    var options_restart_game_value = __o["value"];
    $Texts.options_restart_game = options_restart_game_value["text"];
    // get@532
    __o = $Data.text.byId.get("locate_resource_title");
    var locate_resource_title_value = __o["value"];
    $Texts.locate_resource_title = locate_resource_title_value["text"];
    // get@532
    __o = $Data.text.byId.get("locate_resource_desc");
    var locate_resource_desc_value = __o["value"];
    // closure : <none>@17719
    $Texts.locate_resource_desc = locate_resource_desc_value.<none>;
    // get@532
    __o = $Data.text.byId.get("locate_resource_new_res");
    var locate_resource_new_res_value = __o["value"];
    $Texts.locate_resource_new_res = locate_resource_new_res_value["text"];
    // get@532
    __o = $Data.text.byId.get("locate_resource_new_deposit");
    var locate_resource_new_deposit_value = __o["value"];
    $Texts.locate_resource_new_deposit = locate_resource_new_deposit_value["text"];
    // get@532
    __o = $Data.text.byId.get("locate_resource_confirm");
    var locate_resource_confirm_value = __o["value"];
    // closure : <none>@17720
    $Texts.locate_resource_confirm = locate_resource_confirm_value.<none>;
    // get@532
    __o = $Data.text.byId.get("locate_resource_not_found");
    var locate_resource_not_found_value = __o["value"];
    $Texts.locate_resource_not_found = locate_resource_not_found_value["text"];
    // get@532
    __o = $Data.text.byId.get("locate_resource_found");
    var locate_resource_found_value = __o["value"];
    // closure : <none>@17721
    $Texts.locate_resource_found = locate_resource_found_value.<none>;
    // get@532
    __o = $Data.text.byId.get("corpo_title_resources");
    var corpo_title_resources_value = __o["value"];
    $Texts.corpo_title_resources = corpo_title_resources_value["text"];
    // get@532
    __o = $Data.text.byId.get("corpo_title_assets");
    var corpo_title_assets_value = __o["value"];
    $Texts.corpo_title_assets = corpo_title_assets_value["text"];
    // get@532
    __o = $Data.text.byId.get("corpo_title_infos");
    var corpo_title_infos_value = __o["value"];
    $Texts.corpo_title_infos = corpo_title_infos_value["text"];
    // get@532
    __o = $Data.text.byId.get("corpo_title_contracts");
    var corpo_title_contracts_value = __o["value"];
    $Texts.corpo_title_contracts = corpo_title_contracts_value["text"];
    // get@532
    __o = $Data.text.byId.get("corpo_title_members");
    var corpo_title_members_value = __o["value"];
    $Texts.corpo_title_members = corpo_title_members_value["text"];
    // get@532
    __o = $Data.text.byId.get("corpo_title_log");
    var corpo_title_log_value = __o["value"];
    $Texts.corpo_title_log = corpo_title_log_value["text"];
    // get@532
    __o = $Data.text.byId.get("corpo_title_setup_groups");
    var corpo_title_setup_groups_value = __o["value"];
    $Texts.corpo_title_setup_groups = corpo_title_setup_groups_value["text"];
    // get@532
    __o = $Data.text.byId.get("corpo_title_description");
    var corpo_title_description_value = __o["value"];
    $Texts.corpo_title_description = corpo_title_description_value["text"];
    // get@532
    __o = $Data.text.byId.get("corpo_no_corpo_message");
    var corpo_no_corpo_message_value = __o["value"];
    $Texts.corpo_no_corpo_message = corpo_no_corpo_message_value["text"];
    // get@532
    __o = $Data.text.byId.get("corpo_ships");
    var corpo_ships_value = __o["value"];
    $Texts.corpo_ships = corpo_ships_value["text"];
    // get@532
    __o = $Data.text.byId.get("corpo_bases");
    var corpo_bases_value = __o["value"];
    $Texts.corpo_bases = corpo_bases_value["text"];
    // get@532
    __o = $Data.text.byId.get("corpo_debt");
    var corpo_debt_value = __o["value"];
    $Texts.corpo_debt = corpo_debt_value["text"];
    // get@532
    __o = $Data.text.byId.get("corpo_name");
    var corpo_name_value = __o["value"];
    $Texts.corpo_name = corpo_name_value["text"];
    // get@532
    __o = $Data.text.byId.get("corpo_location");
    var corpo_location_value = __o["value"];
    $Texts.corpo_location = corpo_location_value["text"];
    // get@532
    __o = $Data.text.byId.get("corpo_invites");
    var corpo_invites_value = __o["value"];
    $Texts.corpo_invites = corpo_invites_value["text"];
    // get@532
    __o = $Data.text.byId.get("corpo_pending_invites");
    var corpo_pending_invites_value = __o["value"];
    // closure : <none>@17722
    $Texts.corpo_pending_invites = corpo_pending_invites_value.<none>;
    // get@532
    __o = $Data.text.byId.get("corpo_rename_title");
    var corpo_rename_title_value = __o["value"];
    $Texts.corpo_rename_title = corpo_rename_title_value["text"];
    // get@532
    __o = $Data.text.byId.get("corpo_create_title");
    var corpo_create_title_value = __o["value"];
    $Texts.corpo_create_title = corpo_create_title_value["text"];
    // get@532
    __o = $Data.text.byId.get("corpo_create_label");
    var corpo_create_label_value = __o["value"];
    $Texts.corpo_create_label = corpo_create_label_value["text"];
    // get@532
    __o = $Data.text.byId.get("corpo_invalid_name");
    var corpo_invalid_name_value = __o["value"];
    $Texts.corpo_invalid_name = corpo_invalid_name_value["text"];
    // get@532
    __o = $Data.text.byId.get("corpo_duplicate_name");
    var corpo_duplicate_name_value = __o["value"];
    $Texts.corpo_duplicate_name = corpo_duplicate_name_value["text"];
    // get@532
    __o = $Data.text.byId.get("corpo_create_desc");
    var corpo_create_desc_value = __o["value"];
    $Texts.corpo_create_desc = corpo_create_desc_value["text"];
    // get@532
    __o = $Data.text.byId.get("corpo_contracts_count_solo");
    var corpo_contracts_count_solo_value = __o["value"];
    // closure : <none>@17723
    $Texts.corpo_contracts_count_solo = corpo_contracts_count_solo_value.<none>;
    // get@532
    __o = $Data.text.byId.get("corpo_contract_bad_level");
    var corpo_contract_bad_level_value = __o["value"];
    $Texts.corpo_contract_bad_level = corpo_contract_bad_level_value["text"];
    // get@532
    __o = $Data.text.byId.get("corpo_contract_completed");
    var corpo_contract_completed_value = __o["value"];
    $Texts.corpo_contract_completed = corpo_contract_completed_value["text"];
    // get@532
    __o = $Data.text.byId.get("corpo_contract_completed_desc");
    var corpo_contract_completed_desc_value = __o["value"];
    $Texts.corpo_contract_completed_desc = corpo_contract_completed_desc_value["text"];
    // get@532
    __o = $Data.text.byId.get("corpo_name_confirm");
    var corpo_name_confirm_value = __o["value"];
    // closure : <none>@17724
    $Texts.corpo_name_confirm = corpo_name_confirm_value.<none>;
    // get@532
    __o = $Data.text.byId.get("corpo_no_invite_message");
    var corpo_no_invite_message_value = __o["value"];
    $Texts.corpo_no_invite_message = corpo_no_invite_message_value["text"];
    // get@532
    __o = $Data.text.byId.get("corpo_group_name");
    var corpo_group_name_value = __o["value"];
    $Texts.corpo_group_name = corpo_group_name_value["text"];
    // get@532
    __o = $Data.text.byId.get("corpo_admin_group");
    var corpo_admin_group_value = __o["value"];
    $Texts.corpo_admin_group = corpo_admin_group_value["text"];
    // get@532
    __o = $Data.text.byId.get("corpo_member_group");
    var corpo_member_group_value = __o["value"];
    $Texts.corpo_member_group = corpo_member_group_value["text"];
    // get@532
    __o = $Data.text.byId.get("corpo_null_group");
    var corpo_null_group_value = __o["value"];
    $Texts.corpo_null_group = corpo_null_group_value["text"];
    // get@532
    __o = $Data.text.byId.get("corpo_invite_sent");
    var corpo_invite_sent_value = __o["value"];
    $Texts.corpo_invite_sent = corpo_invite_sent_value["text"];
    // get@532
    __o = $Data.text.byId.get("corpo_joined_message");
    var corpo_joined_message_value = __o["value"];
    // closure : <none>@17725
    $Texts.corpo_joined_message = corpo_joined_message_value.<none>;
    // get@532
    __o = $Data.text.byId.get("corpo_invited_by");
    var corpo_invited_by_value = __o["value"];
    $Texts.corpo_invited_by = corpo_invited_by_value["text"];
    // get@532
    __o = $Data.text.byId.get("corpo_dismantled_name");
    var corpo_dismantled_name_value = __o["value"];
    $Texts.corpo_dismantled_name = corpo_dismantled_name_value["text"];
    // get@532
    __o = $Data.text.byId.get("corpo_transfer_amount");
    var corpo_transfer_amount_value = __o["value"];
    $Texts.corpo_transfer_amount = corpo_transfer_amount_value["text"];
    // get@532
    __o = $Data.text.byId.get("corpo_transfer_title");
    var corpo_transfer_title_value = __o["value"];
    $Texts.corpo_transfer_title = corpo_transfer_title_value["text"];
    // get@532
    __o = $Data.text.byId.get("corpo_transfer_assets_title");
    var corpo_transfer_assets_title_value = __o["value"];
    $Texts.corpo_transfer_assets_title = corpo_transfer_assets_title_value["text"];
    // get@532
    __o = $Data.text.byId.get("corpo_transfer_asset");
    var corpo_transfer_asset_value = __o["value"];
    $Texts.corpo_transfer_asset = corpo_transfer_asset_value["text"];
    // get@532
    __o = $Data.text.byId.get("corpo_transfer_select");
    var corpo_transfer_select_value = __o["value"];
    $Texts.corpo_transfer_select = corpo_transfer_select_value["text"];
    // get@532
    __o = $Data.text.byId.get("corpo_transfer_to");
    var corpo_transfer_to_value = __o["value"];
    $Texts.corpo_transfer_to = corpo_transfer_to_value["text"];
    // get@532
    __o = $Data.text.byId.get("corpo_transfer_confirm_give");
    var corpo_transfer_confirm_give_value = __o["value"];
    // closure : <none>@17726
    $Texts.corpo_transfer_confirm_give = corpo_transfer_confirm_give_value.<none>;
    // get@532
    __o = $Data.text.byId.get("corpo_transfer_confirm");
    var corpo_transfer_confirm_value = __o["value"];
    // closure : <none>@17727
    $Texts.corpo_transfer_confirm = corpo_transfer_confirm_value.<none>;
    // get@532
    __o = $Data.text.byId.get("corpo_transfer_confirm_give_asset");
    var corpo_transfer_confirm_give_asset_value = __o["value"];
    // closure : <none>@17728
    $Texts.corpo_transfer_confirm_give_asset = corpo_transfer_confirm_give_asset_value.<none>;
    // get@532
    __o = $Data.text.byId.get("corpo_transfer_confirm_asset");
    var corpo_transfer_confirm_asset_value = __o["value"];
    // closure : <none>@17729
    $Texts.corpo_transfer_confirm_asset = corpo_transfer_confirm_asset_value.<none>;
    // get@532
    __o = $Data.text.byId.get("corpo_infos_default");
    var corpo_infos_default_value = __o["value"];
    $Texts.corpo_infos_default = corpo_infos_default_value["text"];
    // get@532
    __o = $Data.text.byId.get("corpo_description_default");
    var corpo_description_default_value = __o["value"];
    $Texts.corpo_description_default = corpo_description_default_value["text"];
    // get@532
    __o = $Data.text.byId.get("corpo_no_public_desc");
    var corpo_no_public_desc_value = __o["value"];
    $Texts.corpo_no_public_desc = corpo_no_public_desc_value["text"];
    // get@532
    __o = $Data.text.byId.get("corpo_send_required_rights");
    var corpo_send_required_rights_value = __o["value"];
    $Texts.corpo_send_required_rights = corpo_send_required_rights_value["text"];
    // get@532
    __o = $Data.text.byId.get("corpo_send_assets_required_rights");
    var corpo_send_assets_required_rights_value = __o["value"];
    $Texts.corpo_send_assets_required_rights = corpo_send_assets_required_rights_value["text"];
    // get@532
    __o = $Data.text.byId.get("corpo_logs");
    var corpo_logs_value = __o["value"];
    var corpo_logs_group = corpo_logs_value["group"];
    var corpo_logs_ref = null;
    var corpo_logs_chat_value = corpo_logs_group.array(0)["value"];
    // closure : <none>@17730
    var corpo_logs_chat = corpo_logs_chat_value.<none>;
    var corpo_logs_contract_value = corpo_logs_group.array(1)["value"];
    // closure : <none>@17731
    var corpo_logs_contract = corpo_logs_contract_value.<none>;
    var corpo_logs_contract_fail_value = corpo_logs_group.array(2)["value"];
    // closure : <none>@17732
    var corpo_logs_contract_fail = corpo_logs_contract_fail_value.<none>;
    var corpo_logs_memberjoined_value = corpo_logs_group.array(3)["value"];
    var corpo_logs_memberjoined = corpo_logs_memberjoined_value["text"];
    var corpo_logs_memberleft_value = corpo_logs_group.array(4)["value"];
    var corpo_logs_memberleft = corpo_logs_memberleft_value["text"];
    var corpo_logs_keys.0 = "chat";
    var corpo_logs_keys.1 = "contract";
    corpo_logs_ref = {chat: corpo_logs_chat, contract: corpo_logs_contract, contract_fail: corpo_logs_contract_fail, memberjoined: corpo_logs_memberjoined, memberleft: corpo_logs_memberleft};
    $Texts.corpo_logs = corpo_logs_ref;
    // get@532
    __o = $Data.text.byId.get("corpo_storages");
    var corpo_storages_value = __o["value"];
    $Texts.corpo_storages = corpo_storages_value["text"];
    // get@532
    __o = $Data.text.byId.get("corpo_storage_amount");
    var corpo_storage_amount_value = __o["value"];
    $Texts.corpo_storage_amount = corpo_storage_amount_value["text"];
    // get@532
    __o = $Data.text.byId.get("corpo_contract_level");
    var corpo_contract_level_value = __o["value"];
    // closure : <none>@17733
    $Texts.corpo_contract_level = corpo_contract_level_value.<none>;
    // get@532
    __o = $Data.text.byId.get("corpo_contract_level_desc");
    var corpo_contract_level_desc_value = __o["value"];
    // closure : <none>@17734
    $Texts.corpo_contract_level_desc = corpo_contract_level_desc_value.<none>;
    // get@532
    __o = $Data.text.byId.get("corpo_contract_completion_help");
    var corpo_contract_completion_help_value = __o["value"];
    $Texts.corpo_contract_completion_help = corpo_contract_completion_help_value["text"];
    // get@532
    __o = $Data.text.byId.get("corpo_contract_time_help");
    var corpo_contract_time_help_value = __o["value"];
    $Texts.corpo_contract_time_help = corpo_contract_time_help_value["text"];
    // get@532
    __o = $Data.text.byId.get("ranking_corpo_empty");
    var ranking_corpo_empty_value = __o["value"];
    $Texts.ranking_corpo_empty = ranking_corpo_empty_value["text"];
    // get@532
    __o = $Data.text.byId.get("corpo_ranking_desc");
    var corpo_ranking_desc_value = __o["value"];
    $Texts.corpo_ranking_desc = corpo_ranking_desc_value["text"];
    // get@532
    __o = $Data.text.byId.get("mission_title");
    var mission_title_value = __o["value"];
    $Texts.mission_title = mission_title_value["text"];
    // get@532
    __o = $Data.text.byId.get("mission_empty_pin");
    var mission_empty_pin_value = __o["value"];
    // closure : <none>@17735
    $Texts.mission_empty_pin = mission_empty_pin_value.<none>;
    // get@532
    __o = $Data.text.byId.get("mission_title_list");
    var mission_title_list_value = __o["value"];
    $Texts.mission_title_list = mission_title_list_value["text"];
    // get@532
    __o = $Data.text.byId.get("mission_title_main");
    var mission_title_main_value = __o["value"];
    $Texts.mission_title_main = mission_title_main_value["text"];
    // get@532
    __o = $Data.text.byId.get("mission_title_active");
    var mission_title_active_value = __o["value"];
    $Texts.mission_title_active = mission_title_active_value["text"];
    // get@532
    __o = $Data.text.byId.get("mission_title_complete");
    var mission_title_complete_value = __o["value"];
    $Texts.mission_title_complete = mission_title_complete_value["text"];
    // get@532
    __o = $Data.text.byId.get("mission_title_info");
    var mission_title_info_value = __o["value"];
    $Texts.mission_title_info = mission_title_info_value["text"];
    // get@532
    __o = $Data.text.byId.get("mission_title_achievements");
    var mission_title_achievements_value = __o["value"];
    $Texts.mission_title_achievements = mission_title_achievements_value["text"];
    // get@532
    __o = $Data.text.byId.get("mission_toggle_pin_help");
    var mission_toggle_pin_help_value = __o["value"];
    $Texts.mission_toggle_pin_help = mission_toggle_pin_help_value["text"];
    // get@532
    __o = $Data.text.byId.get("mission_title_goals");
    var mission_title_goals_value = __o["value"];
    $Texts.mission_title_goals = mission_title_goals_value["text"];
    // get@532
    __o = $Data.text.byId.get("mission_title_reward");
    var mission_title_reward_value = __o["value"];
    $Texts.mission_title_reward = mission_title_reward_value["text"];
    // get@532
    __o = $Data.text.byId.get("mission_custo_reward");
    var mission_custo_reward_value = __o["value"];
    // closure : <none>@17736
    $Texts.mission_custo_reward = mission_custo_reward_value.<none>;
    // get@532
    __o = $Data.text.byId.get("loadout_inventory_title");
    var loadout_inventory_title_value = __o["value"];
    $Texts.loadout_inventory_title = loadout_inventory_title_value["text"];
    // get@532
    __o = $Data.text.byId.get("loadout_progression_title");
    var loadout_progression_title_value = __o["value"];
    $Texts.loadout_progression_title = loadout_progression_title_value["text"];
    // get@532
    __o = $Data.text.byId.get("loadout_belongings_title");
    var loadout_belongings_title_value = __o["value"];
    $Texts.loadout_belongings_title = loadout_belongings_title_value["text"];
    // get@532
    __o = $Data.text.byId.get("loadout_equipments_title");
    var loadout_equipments_title_value = __o["value"];
    $Texts.loadout_equipments_title = loadout_equipments_title_value["text"];
    // get@532
    __o = $Data.text.byId.get("loadout_equipments_points");
    var loadout_equipments_points_value = __o["value"];
    $Texts.loadout_equipments_points = loadout_equipments_points_value["text"];
    // get@532
    __o = $Data.text.byId.get("loadout_equipments_range");
    var loadout_equipments_range_value = __o["value"];
    // closure : <none>@17737
    $Texts.loadout_equipments_range = loadout_equipments_range_value.<none>;
    // get@532
    __o = $Data.text.byId.get("loadout_rank_label");
    var loadout_rank_label_value = __o["value"];
    $Texts.loadout_rank_label = loadout_rank_label_value["text"];
    // get@532
    __o = $Data.text.byId.get("loadout_rank_level");
    var loadout_rank_level_value = __o["value"];
    $Texts.loadout_rank_level = loadout_rank_level_value["text"];
    // get@532
    __o = $Data.text.byId.get("loadout_temperature_range");
    var loadout_temperature_range_value = __o["value"];
    // closure : <none>@17738
    $Texts.loadout_temperature_range = loadout_temperature_range_value.<none>;
    // get@532
    __o = $Data.text.byId.get("loadout_custo");
    var loadout_custo_value = __o["value"];
    $Texts.loadout_custo = loadout_custo_value["text"];
    // get@532
    __o = $Data.text.byId.get("encyclopedia_title");
    var encyclopedia_title_value = __o["value"];
    $Texts.encyclopedia_title = encyclopedia_title_value["text"];
    // get@532
    __o = $Data.text.byId.get("encyclopedia_cant_be_crafted");
    var encyclopedia_cant_be_crafted_value = __o["value"];
    $Texts.encyclopedia_cant_be_crafted = encyclopedia_cant_be_crafted_value["text"];
    // get@532
    __o = $Data.text.byId.get("encyclopedia_craft_permit_required");
    var encyclopedia_craft_permit_required_value = __o["value"];
    $Texts.encyclopedia_craft_permit_required = encyclopedia_craft_permit_required_value["text"];
    // get@532
    __o = $Data.text.byId.get("encyclopedia_link_to_encyclopedia");
    var encyclopedia_link_to_encyclopedia_value = __o["value"];
    $Texts.encyclopedia_link_to_encyclopedia = encyclopedia_link_to_encyclopedia_value["text"];
    // get@532
    __o = $Data.text.byId.get("encyclopedia_link_to_permit");
    var encyclopedia_link_to_permit_value = __o["value"];
    // closure : <none>@17739
    $Texts.encyclopedia_link_to_permit = encyclopedia_link_to_permit_value.<none>;
    // get@532
    __o = $Data.text.byId.get("encyclopedia_level_req");
    var encyclopedia_level_req_value = __o["value"];
    // closure : <none>@17740
    $Texts.encyclopedia_level_req = encyclopedia_level_req_value.<none>;
    // get@532
    __o = $Data.text.byId.get("encyclopedia_science_req");
    var encyclopedia_science_req_value = __o["value"];
    // closure : <none>@17741
    $Texts.encyclopedia_science_req = encyclopedia_science_req_value.<none>;
    // get@532
    __o = $Data.text.byId.get("encyclopedia_goto_permit");
    var encyclopedia_goto_permit_value = __o["value"];
    $Texts.encyclopedia_goto_permit = encyclopedia_goto_permit_value["text"];
    // get@532
    __o = $Data.text.byId.get("encyclopedia_study_levels");
    var encyclopedia_study_levels_value = __o["value"];
    $Texts.encyclopedia_study_levels = encyclopedia_study_levels_value["text"];
    // get@532
    __o = $Data.text.byId.get("encyclopedia_can_be_studied");
    var encyclopedia_can_be_studied_value = __o["value"];
    $Texts.encyclopedia_can_be_studied = encyclopedia_can_be_studied_value["text"];
    // get@532
    __o = $Data.text.byId.get("encyclopedia_study_count");
    var encyclopedia_study_count_value = __o["value"];
    // closure : <none>@17742
    $Texts.encyclopedia_study_count = encyclopedia_study_count_value.<none>;
    // get@532
    __o = $Data.text.byId.get("encyclopedia_study_progress");
    var encyclopedia_study_progress_value = __o["value"];
    $Texts.encyclopedia_study_progress = encyclopedia_study_progress_value["text"];
    // get@532
    __o = $Data.text.byId.get("encyclopedia_loot");
    var encyclopedia_loot_value = __o["value"];
    $Texts.encyclopedia_loot = encyclopedia_loot_value["text"];
    // get@532
    __o = $Data.text.byId.get("encyclopedia_rare_finds");
    var encyclopedia_rare_finds_value = __o["value"];
    $Texts.encyclopedia_rare_finds = encyclopedia_rare_finds_value["text"];
    // get@532
    __o = $Data.text.byId.get("encyclopedia_sources");
    var encyclopedia_sources_value = __o["value"];
    $Texts.encyclopedia_sources = encyclopedia_sources_value["text"];
    // get@532
    __o = $Data.text.byId.get("encyclopedia_recipe");
    var encyclopedia_recipe_value = __o["value"];
    $Texts.encyclopedia_recipe = encyclopedia_recipe_value["text"];
    // get@532
    __o = $Data.text.byId.get("encyclopedia_recipes");
    var encyclopedia_recipes_value = __o["value"];
    $Texts.encyclopedia_recipes = encyclopedia_recipes_value["text"];
    // get@532
    __o = $Data.text.byId.get("encyclopedia_blueprint_recipe");
    var encyclopedia_blueprint_recipe_value = __o["value"];
    $Texts.encyclopedia_blueprint_recipe = encyclopedia_blueprint_recipe_value["text"];
    // get@532
    __o = $Data.text.byId.get("encyclopedia_blueprint_recipes");
    var encyclopedia_blueprint_recipes_value = __o["value"];
    $Texts.encyclopedia_blueprint_recipes = encyclopedia_blueprint_recipes_value["text"];
    // get@532
    __o = $Data.text.byId.get("encyclopedia_construction");
    var encyclopedia_construction_value = __o["value"];
    $Texts.encyclopedia_construction = encyclopedia_construction_value["text"];
    // get@532
    __o = $Data.text.byId.get("encyclopedia_knowledge_progress");
    var encyclopedia_knowledge_progress_value = __o["value"];
    // closure : <none>@17743
    $Texts.encyclopedia_knowledge_progress = encyclopedia_knowledge_progress_value.<none>;
    // get@532
    __o = $Data.text.byId.get("craft_time");
    var craft_time_value = __o["value"];
    // closure : <none>@17744
    $Texts.craft_time = craft_time_value.<none>;
    // get@532
    __o = $Data.text.byId.get("craft_added_value");
    var craft_added_value_value = __o["value"];
    $Texts.craft_added_value = craft_added_value_value["text"];
    // get@532
    __o = $Data.text.byId.get("craft_auto_craft_activated");
    var craft_auto_craft_activated_value = __o["value"];
    $Texts.craft_auto_craft_activated = craft_auto_craft_activated_value["text"];
    // get@532
    __o = $Data.text.byId.get("craft_auto_craft_disabled");
    var craft_auto_craft_disabled_value = __o["value"];
    $Texts.craft_auto_craft_disabled = craft_auto_craft_disabled_value["text"];
    // get@532
    __o = $Data.text.byId.get("craft_item");
    var craft_item_value = __o["value"];
    $Texts.craft_item = craft_item_value["text"];
    // get@532
    __o = $Data.text.byId.get("craft_auto");
    var craft_auto_value = __o["value"];
    $Texts.craft_auto = craft_auto_value["text"];
    // get@532
    __o = $Data.text.byId.get("craft_recipes");
    var craft_recipes_value = __o["value"];
    $Texts.craft_recipes = craft_recipes_value["text"];
    // get@532
    __o = $Data.text.byId.get("craft_busy");
    var craft_busy_value = __o["value"];
    $Texts.craft_busy = craft_busy_value["text"];
    // get@532
    __o = $Data.text.byId.get("craft_additional_outputs");
    var craft_additional_outputs_value = __o["value"];
    $Texts.craft_additional_outputs = craft_additional_outputs_value["text"];
    // get@532
    __o = $Data.text.byId.get("craft_shortcut");
    var craft_shortcut_value = __o["value"];
    $Texts.craft_shortcut = craft_shortcut_value["text"];
    // get@532
    __o = $Data.text.byId.get("dlg_connecting_to_server");
    var dlg_connecting_to_server_value = __o["value"];
    $Texts.dlg_connecting_to_server = dlg_connecting_to_server_value["text"];
    // get@532
    __o = $Data.text.byId.get("dlg_changing_server");
    var dlg_changing_server_value = __o["value"];
    $Texts.dlg_changing_server = dlg_changing_server_value["text"];
    // get@532
    __o = $Data.text.byId.get("dlg_loading_game");
    var dlg_loading_game_value = __o["value"];
    $Texts.dlg_loading_game = dlg_loading_game_value["text"];
    // get@532
    __o = $Data.text.byId.get("dlg_disconnected");
    var dlg_disconnected_value = __o["value"];
    $Texts.dlg_disconnected = dlg_disconnected_value["text"];
    // get@532
    __o = $Data.text.byId.get("dlg_connect_wait");
    var dlg_connect_wait_value = __o["value"];
    $Texts.dlg_connect_wait = dlg_connect_wait_value["text"];
    // get@532
    __o = $Data.text.byId.get("dlg_couldnt_connect");
    var dlg_couldnt_connect_value = __o["value"];
    $Texts.dlg_couldnt_connect = dlg_couldnt_connect_value["text"];
    // get@532
    __o = $Data.text.byId.get("dlg_wrong_version");
    var dlg_wrong_version_value = __o["value"];
    $Texts.dlg_wrong_version = dlg_wrong_version_value["text"];
    // get@532
    __o = $Data.text.byId.get("dlg_client_error");
    var dlg_client_error_value = __o["value"];
    $Texts.dlg_client_error = dlg_client_error_value["text"];
    // get@532
    __o = $Data.text.byId.get("dlg_init_error");
    var dlg_init_error_value = __o["value"];
    $Texts.dlg_init_error = dlg_init_error_value["text"];
    // get@532
    __o = $Data.text.byId.get("dlg_connecting_title");
    var dlg_connecting_title_value = __o["value"];
    $Texts.dlg_connecting_title = dlg_connecting_title_value["text"];
    // get@532
    __o = $Data.text.byId.get("dlg_empty");
    var dlg_empty_value = __o["value"];
    $Texts.dlg_empty = dlg_empty_value["text"];
    // get@532
    __o = $Data.text.byId.get("dlg_choice_cost_not");
    var dlg_choice_cost_not_value = __o["value"];
    // closure : <none>@17745
    $Texts.dlg_choice_cost_not = dlg_choice_cost_not_value.<none>;
    // get@532
    __o = $Data.text.byId.get("dlg_choice_cost_has");
    var dlg_choice_cost_has_value = __o["value"];
    // closure : <none>@17746
    $Texts.dlg_choice_cost_has = dlg_choice_cost_has_value.<none>;
    // get@532
    __o = $Data.text.byId.get("dlg_choice_cost_zero");
    var dlg_choice_cost_zero_value = __o["value"];
    // closure : <none>@17747
    $Texts.dlg_choice_cost_zero = dlg_choice_cost_zero_value.<none>;
    // get@532
    __o = $Data.text.byId.get("dlg_choice_gain");
    var dlg_choice_gain_value = __o["value"];
    // closure : <none>@17748
    $Texts.dlg_choice_gain = dlg_choice_gain_value.<none>;
    // get@532
    __o = $Data.text.byId.get("dlg_choice_cost_use");
    var dlg_choice_cost_use_value = __o["value"];
    // closure : <none>@17749
    $Texts.dlg_choice_cost_use = dlg_choice_cost_use_value.<none>;
    // get@532
    __o = $Data.text.byId.get("dlg_choice_cost_use_item");
    var dlg_choice_cost_use_item_value = __o["value"];
    // closure : <none>@17750
    $Texts.dlg_choice_cost_use_item = dlg_choice_cost_use_item_value.<none>;
    // get@532
    __o = $Data.text.byId.get("dlg_copyright");
    var dlg_copyright_value = __o["value"];
    $Texts.dlg_copyright = dlg_copyright_value["text"];
    // get@532
    __o = $Data.text.byId.get("dlg_community");
    var dlg_community_value = __o["value"];
    $Texts.dlg_community = dlg_community_value["text"];
    // get@532
    __o = $Data.text.byId.get("contracts_title");
    var contracts_title_value = __o["value"];
    $Texts.contracts_title = contracts_title_value["text"];
    // get@532
    __o = $Data.text.byId.get("contracts_level");
    var contracts_level_value = __o["value"];
    // closure : <none>@17751
    $Texts.contracts_level = contracts_level_value.<none>;
    // get@532
    __o = $Data.text.byId.get("contracts_location");
    var contracts_location_value = __o["value"];
    // closure : <none>@17752
    $Texts.contracts_location = contracts_location_value.<none>;
    // get@532
    __o = $Data.text.byId.get("contracts_rewards");
    var contracts_rewards_value = __o["value"];
    $Texts.contracts_rewards = contracts_rewards_value["text"];
    // get@532
    __o = $Data.text.byId.get("contracts_expired");
    var contracts_expired_value = __o["value"];
    $Texts.contracts_expired = contracts_expired_value["text"];
    // get@532
    __o = $Data.text.byId.get("ship_ship");
    var ship_ship_value = __o["value"];
    $Texts.ship_ship = ship_ship_value["text"];
    // get@532
    __o = $Data.text.byId.get("ship_attributes");
    var ship_attributes_value = __o["value"];
    $Texts.ship_attributes = ship_attributes_value["text"];
    // get@532
    __o = $Data.text.byId.get("ship_modules");
    var ship_modules_value = __o["value"];
    $Texts.ship_modules = ship_modules_value["text"];
    // get@532
    __o = $Data.text.byId.get("ship_ground_not_flat");
    var ship_ground_not_flat_value = __o["value"];
    $Texts.ship_ground_not_flat = ship_ground_not_flat_value["text"];
    // get@532
    __o = $Data.text.byId.get("ship_landing_not_allowed");
    var ship_landing_not_allowed_value = __o["value"];
    $Texts.ship_landing_not_allowed = ship_landing_not_allowed_value["text"];
    // get@532
    __o = $Data.text.byId.get("ship_underwater");
    var ship_underwater_value = __o["value"];
    $Texts.ship_underwater = ship_underwater_value["text"];
    // get@532
    __o = $Data.text.byId.get("ship_ship_points");
    var ship_ship_points_value = __o["value"];
    // closure : <none>@17753
    $Texts.ship_ship_points = ship_ship_points_value.<none>;
    // get@532
    __o = $Data.text.byId.get("ship_player_name_ship");
    var ship_player_name_ship_value = __o["value"];
    // closure : <none>@17754
    $Texts.ship_player_name_ship = ship_player_name_ship_value.<none>;
    // get@532
    __o = $Data.text.byId.get("ship_crushing");
    var ship_crushing_value = __o["value"];
    $Texts.ship_crushing = ship_crushing_value["text"];
    // get@532
    __o = $Data.text.byId.get("ship_pressure");
    var ship_pressure_value = __o["value"];
    $Texts.ship_pressure = ship_pressure_value["text"];
    // get@532
    __o = $Data.text.byId.get("ship_cannot_board_invalid");
    var ship_cannot_board_invalid_value = __o["value"];
    $Texts.ship_cannot_board_invalid = ship_cannot_board_invalid_value["text"];
    // get@532
    __o = $Data.text.byId.get("battery_title");
    var battery_title_value = __o["value"];
    $Texts.battery_title = battery_title_value["text"];
    // get@532
    __o = $Data.text.byId.get("battery_power_prod");
    var battery_power_prod_value = __o["value"];
    $Texts.battery_power_prod = battery_power_prod_value["text"];
    // get@532
    __o = $Data.text.byId.get("battery_power_conso");
    var battery_power_conso_value = __o["value"];
    $Texts.battery_power_conso = battery_power_conso_value["text"];
    // get@532
    __o = $Data.text.byId.get("battery_power_diff");
    var battery_power_diff_value = __o["value"];
    $Texts.battery_power_diff = battery_power_diff_value["text"];
    // get@532
    __o = $Data.text.byId.get("battery_efficiency");
    var battery_efficiency_value = __o["value"];
    $Texts.battery_efficiency = battery_efficiency_value["text"];
    // get@532
    __o = $Data.text.byId.get("battery_waste");
    var battery_waste_value = __o["value"];
    $Texts.battery_waste = battery_waste_value["text"];
    // get@532
    __o = $Data.text.byId.get("battery_total");
    var battery_total_value = __o["value"];
    $Texts.battery_total = battery_total_value["text"];
    // get@532
    __o = $Data.text.byId.get("battery_no_batteries");
    var battery_no_batteries_value = __o["value"];
    $Texts.battery_no_batteries = battery_no_batteries_value["text"];
    // get@532
    __o = $Data.text.byId.get("battery_outrage");
    var battery_outrage_value = __o["value"];
    $Texts.battery_outrage = battery_outrage_value["text"];
    // get@532
    __o = $Data.text.byId.get("battery_modules_efficiency");
    var battery_modules_efficiency_value = __o["value"];
    // closure : <none>@17755
    $Texts.battery_modules_efficiency = battery_modules_efficiency_value.<none>;
    // get@532
    __o = $Data.text.byId.get("tanks_full");
    var tanks_full_value = __o["value"];
    $Texts.tanks_full = tanks_full_value["text"];
    // get@532
    __o = $Data.text.byId.get("tanks_clear_confirm");
    var tanks_clear_confirm_value = __o["value"];
    // closure : <none>@17756
    $Texts.tanks_clear_confirm = tanks_clear_confirm_value.<none>;
    // get@532
    __o = $Data.text.byId.get("fluid_gather_action");
    var fluid_gather_action_value = __o["value"];
    // closure : <none>@17757
    $Texts.fluid_gather_action = fluid_gather_action_value.<none>;
    // get@532
    __o = $Data.text.byId.get("fluid_gather_no_module");
    var fluid_gather_no_module_value = __o["value"];
    $Texts.fluid_gather_no_module = fluid_gather_no_module_value["text"];
    // get@532
    __o = $Data.text.byId.get("fluid_gather_collecting_item");
    var fluid_gather_collecting_item_value = __o["value"];
    // closure : <none>@17758
    $Texts.fluid_gather_collecting_item = fluid_gather_collecting_item_value.<none>;
    // get@532
    __o = $Data.text.byId.get("fluid_gather_collecting_nothing");
    var fluid_gather_collecting_nothing_value = __o["value"];
    $Texts.fluid_gather_collecting_nothing = fluid_gather_collecting_nothing_value["text"];
    // get@532
    __o = $Data.text.byId.get("building_turn_on");
    var building_turn_on_value = __o["value"];
    $Texts.building_turn_on = building_turn_on_value["text"];
    // get@532
    __o = $Data.text.byId.get("building_turn_off");
    var building_turn_off_value = __o["value"];
    $Texts.building_turn_off = building_turn_off_value["text"];
    // get@532
    __o = $Data.text.byId.get("building_exchange");
    var building_exchange_value = __o["value"];
    $Texts.building_exchange = building_exchange_value["text"];
    // get@532
    __o = $Data.text.byId.get("building_energy_management");
    var building_energy_management_value = __o["value"];
    $Texts.building_energy_management = building_energy_management_value["text"];
    // get@532
    __o = $Data.text.byId.get("building_energy_consumption");
    var building_energy_consumption_value = __o["value"];
    $Texts.building_energy_consumption = building_energy_consumption_value["text"];
    // get@532
    __o = $Data.text.byId.get("building_energy_production");
    var building_energy_production_value = __o["value"];
    $Texts.building_energy_production = building_energy_production_value["text"];
    // get@532
    __o = $Data.text.byId.get("building_status");
    var building_status_value = __o["value"];
    $Texts.building_status = building_status_value["text"];
    // get@532
    __o = $Data.text.byId.get("building_efficiency");
    var building_efficiency_value = __o["value"];
    $Texts.building_efficiency = building_efficiency_value["text"];
    // get@532
    __o = $Data.text.byId.get("building_build_points");
    var building_build_points_value = __o["value"];
    $Texts.building_build_points = building_build_points_value["text"];
    // get@532
    __o = $Data.text.byId.get("building_exp_avail");
    var building_exp_avail_value = __o["value"];
    // closure : <none>@17759
    $Texts.building_exp_avail = building_exp_avail_value.<none>;
    // get@532
    __o = $Data.text.byId.get("building_deco_points");
    var building_deco_points_value = __o["value"];
    $Texts.building_deco_points = building_deco_points_value["text"];
    // get@532
    __o = $Data.text.byId.get("building_networks");
    var building_networks_value = __o["value"];
    $Texts.building_networks = building_networks_value["text"];
    // get@532
    __o = $Data.text.byId.get("building_power_state");
    var building_power_state_value = __o["value"];
    // closure : <none>@17760
    $Texts.building_power_state = building_power_state_value.<none>;
    // get@532
    __o = $Data.text.byId.get("building_load");
    var building_load_value = __o["value"];
    // closure : <none>@17761
    $Texts.building_load = building_load_value.<none>;
    // get@532
    __o = $Data.text.byId.get("building_status_values");
    var building_status_values_value = __o["value"];
    // alloc_array@333
    // <none>@334
    // alloc@626
    while (building_status_values_value["list"].get_length() > 0) {
      // get_length@552
      l = building_status_values_value["list"].array(0);
      0++;
      // push@559
    }
    $Texts.building_status_values = alloc(<none>(alloc_array([missing expr], 0)), true);
    // get@532
    __o = $Data.text.byId.get("building_power_state_values");
    var building_power_state_values_value = __o["value"];
    // alloc_array@333
    // <none>@334
    // alloc@626
    while (building_power_state_values_value["list"].get_length() > 0) {
      // get_length@552
      l = building_power_state_values_value["list"].array(0);
      0++;
      // push@559
    }
    $Texts.building_power_state_values = alloc(<none>(alloc_array([missing expr], 0)), true);
    // get@532
    __o = $Data.text.byId.get("building_select_fuel");
    var building_select_fuel_value = __o["value"];
    $Texts.building_select_fuel = building_select_fuel_value["text"];
    // get@532
    __o = $Data.text.byId.get("building_set_liquid");
    var building_set_liquid_value = __o["value"];
    $Texts.building_set_liquid = building_set_liquid_value["text"];
    // get@532
    __o = $Data.text.byId.get("building_select_liquid");
    var building_select_liquid_value = __o["value"];
    $Texts.building_select_liquid = building_select_liquid_value["text"];
    // get@532
    __o = $Data.text.byId.get("building_liquid");
    var building_liquid_value = __o["value"];
    $Texts.building_liquid = building_liquid_value["text"];
    // get@532
    __o = $Data.text.byId.get("building_progress");
    var building_progress_value = __o["value"];
    $Texts.building_progress = building_progress_value["text"];
    // get@532
    __o = $Data.text.byId.get("building_logistics");
    var building_logistics_value = __o["value"];
    $Texts.building_logistics = building_logistics_value["text"];
    // get@532
    __o = $Data.text.byId.get("building_solar_panel_tilt");
    var building_solar_panel_tilt_value = __o["value"];
    $Texts.building_solar_panel_tilt = building_solar_panel_tilt_value["text"];
    // get@532
    __o = $Data.text.byId.get("building_solar_panel_orient");
    var building_solar_panel_orient_value = __o["value"];
    $Texts.building_solar_panel_orient = building_solar_panel_orient_value["text"];
    // get@532
    __o = $Data.text.byId.get("building_filter_drone_item");
    var building_filter_drone_item_value = __o["value"];
    $Texts.building_filter_drone_item = building_filter_drone_item_value["text"];
    // get@532
    __o = $Data.text.byId.get("building_drone_route_requires");
    var building_drone_route_requires_value = __o["value"];
    // closure : <none>@17762
    $Texts.building_drone_route_requires = building_drone_route_requires_value.<none>;
    // get@532
    __o = $Data.text.byId.get("building_help_adjust_rotation");
    var building_help_adjust_rotation_value = __o["value"];
    $Texts.building_help_adjust_rotation = building_help_adjust_rotation_value["text"];
    // get@532
    __o = $Data.text.byId.get("building_help_adjust_level");
    var building_help_adjust_level_value = __o["value"];
    $Texts.building_help_adjust_level = building_help_adjust_level_value["text"];
    // get@532
    __o = $Data.text.byId.get("building_help_connector");
    var building_help_connector_value = __o["value"];
    $Texts.building_help_connector = building_help_connector_value["text"];
    // get@532
    __o = $Data.text.byId.get("building_help_connect_to");
    var building_help_connect_to_value = __o["value"];
    // closure : <none>@17763
    $Texts.building_help_connect_to = building_help_connect_to_value.<none>;
    // get@532
    __o = $Data.text.byId.get("building_help_solar_panel");
    var building_help_solar_panel_value = __o["value"];
    $Texts.building_help_solar_panel = building_help_solar_panel_value["text"];
    // get@532
    __o = $Data.text.byId.get("building_obstructed_by");
    var building_obstructed_by_value = __o["value"];
    // closure : <none>@17764
    $Texts.building_obstructed_by = building_obstructed_by_value.<none>;
    // get@532
    __o = $Data.text.byId.get("building_remove_blueprint_confirm");
    var building_remove_blueprint_confirm_value = __o["value"];
    $Texts.building_remove_blueprint_confirm = building_remove_blueprint_confirm_value["text"];
    // get@532
    __o = $Data.text.byId.get("building_abandoned_base");
    var building_abandoned_base_value = __o["value"];
    $Texts.building_abandoned_base = building_abandoned_base_value["text"];
    // get@532
    __o = $Data.text.byId.get("building_power_transmitter_choose");
    var building_power_transmitter_choose_value = __o["value"];
    $Texts.building_power_transmitter_choose = building_power_transmitter_choose_value["text"];
    // get@532
    __o = $Data.text.byId.get("building_pathway_no_exit_point");
    var building_pathway_no_exit_point_value = __o["value"];
    $Texts.building_pathway_no_exit_point = building_pathway_no_exit_point_value["text"];
    // get@532
    __o = $Data.text.byId.get("building_processing");
    var building_processing_value = __o["value"];
    $Texts.building_processing = building_processing_value["text"];
    // get@532
    __o = $Data.text.byId.get("building_no_cistern");
    var building_no_cistern_value = __o["value"];
    $Texts.building_no_cistern = building_no_cistern_value["text"];
    // get@532
    __o = $Data.text.byId.get("building_farm_temperature");
    var building_farm_temperature_value = __o["value"];
    var building_farm_temperature_group = building_farm_temperature_value["group"];
    var building_farm_temperature_ref = null;
    var building_farm_temperature_farm_cold_value = building_farm_temperature_group.array(0)["value"];
    var building_farm_temperature_farm_cold = building_farm_temperature_farm_cold_value["text"];
    var building_farm_temperature_farm_temperate_value = building_farm_temperature_group.array(1)["value"];
    var building_farm_temperature_farm_temperate = building_farm_temperature_farm_temperate_value["text"];
    var building_farm_temperature_farm_warm_value = building_farm_temperature_group.array(2)["value"];
    var building_farm_temperature_farm_warm = building_farm_temperature_farm_warm_value["text"];
    var building_farm_temperature_farm_hot_value = building_farm_temperature_group.array(3)["value"];
    var building_farm_temperature_farm_hot = building_farm_temperature_farm_hot_value["text"];
    var building_farm_temperature_keys.0 = "farm_cold";
    var building_farm_temperature_keys.1 = "farm_temperate";
    building_farm_temperature_ref = {farm_cold: building_farm_temperature_farm_cold, farm_hot: building_farm_temperature_farm_hot, farm_temperate: building_farm_temperature_farm_temperate, farm_warm: building_farm_temperature_farm_warm};
    $Texts.building_farm_temperature = building_farm_temperature_ref;
    // get@532
    __o = $Data.text.byId.get("building_farm_light");
    var building_farm_light_value = __o["value"];
    var building_farm_light_group = building_farm_light_value["group"];
    var building_farm_light_ref = null;
    var building_farm_light_farm_uv_value = building_farm_light_group.array(0)["value"];
    var building_farm_light_farm_uv = building_farm_light_farm_uv_value["text"];
    var building_farm_light_farm_natural_value = building_farm_light_group.array(1)["value"];
    var building_farm_light_farm_natural = building_farm_light_farm_natural_value["text"];
    var building_farm_light_farm_dark_value = building_farm_light_group.array(2)["value"];
    var building_farm_light_farm_dark = building_farm_light_farm_dark_value["text"];
    var building_farm_light_keys.0 = "farm_uv";
    var building_farm_light_keys.1 = "farm_natural";
    building_farm_light_ref = {farm_dark: building_farm_light_farm_dark, farm_natural: building_farm_light_farm_natural, farm_uv: building_farm_light_farm_uv};
    $Texts.building_farm_light = building_farm_light_ref;
    // get@532
    __o = $Data.text.byId.get("building_farm_settings");
    var building_farm_settings_value = __o["value"];
    $Texts.building_farm_settings = building_farm_settings_value["text"];
    // get@532
    __o = $Data.text.byId.get("building_farm_zone");
    var building_farm_zone_value = __o["value"];
    // closure : <none>@17765
    $Texts.building_farm_zone = building_farm_zone_value.<none>;
    // get@532
    __o = $Data.text.byId.get("building_farm_supplements");
    var building_farm_supplements_value = __o["value"];
    $Texts.building_farm_supplements = building_farm_supplements_value["text"];
    // get@532
    __o = $Data.text.byId.get("building_farm_filter_supplement");
    var building_farm_filter_supplement_value = __o["value"];
    $Texts.building_farm_filter_supplement = building_farm_filter_supplement_value["text"];
    // get@532
    __o = $Data.text.byId.get("farm_plant_properties");
    var farm_plant_properties_value = __o["value"];
    $Texts.farm_plant_properties = farm_plant_properties_value["text"];
    // get@532
    __o = $Data.text.byId.get("farm_plant_duration");
    var farm_plant_duration_value = __o["value"];
    $Texts.farm_plant_duration = farm_plant_duration_value["text"];
    // get@532
    __o = $Data.text.byId.get("farm_plant_duration_seed");
    var farm_plant_duration_seed_value = __o["value"];
    $Texts.farm_plant_duration_seed = farm_plant_duration_seed_value["text"];
    // get@532
    __o = $Data.text.byId.get("farm_plant_requirements");
    var farm_plant_requirements_value = __o["value"];
    $Texts.farm_plant_requirements = farm_plant_requirements_value["text"];
    // get@532
    __o = $Data.text.byId.get("farm_plant_requirements_neg");
    var farm_plant_requirements_neg_value = __o["value"];
    $Texts.farm_plant_requirements_neg = farm_plant_requirements_neg_value["text"];
    // get@532
    __o = $Data.text.byId.get("farm_plant_biotags");
    var farm_plant_biotags_value = __o["value"];
    var farm_plant_biotags_group = farm_plant_biotags_value["group"];
    var farm_plant_biotags_ref = null;
    var farm_plant_biotags_biotag_invasive_value = farm_plant_biotags_group.array(0)["value"];
    var farm_plant_biotags_biotag_invasive = farm_plant_biotags_biotag_invasive_value["text"];
    var farm_plant_biotags_biotag_reclusive_value = farm_plant_biotags_group.array(1)["value"];
    var farm_plant_biotags_biotag_reclusive = farm_plant_biotags_biotag_reclusive_value["text"];
    var farm_plant_biotags_biotag_putrescent_value = farm_plant_biotags_group.array(2)["value"];
    var farm_plant_biotags_biotag_putrescent = farm_plant_biotags_biotag_putrescent_value["text"];
    var farm_plant_biotags_keys.0 = "biotag_invasive";
    var farm_plant_biotags_keys.1 = "biotag_reclusive";
    farm_plant_biotags_ref = {biotag_invasive: farm_plant_biotags_biotag_invasive, biotag_putrescent: farm_plant_biotags_biotag_putrescent, biotag_reclusive: farm_plant_biotags_biotag_reclusive};
    $Texts.farm_plant_biotags = farm_plant_biotags_ref;
    // get@532
    __o = $Data.text.byId.get("farm_plant_biotag_descs");
    var farm_plant_biotag_descs_value = __o["value"];
    var farm_plant_biotag_descs_group = farm_plant_biotag_descs_value["group"];
    var farm_plant_biotag_descs_ref = null;
    var farm_plant_biotag_descs_biotag_invasive_value = farm_plant_biotag_descs_group.array(0)["value"];
    var farm_plant_biotag_descs_biotag_invasive = farm_plant_biotag_descs_biotag_invasive_value["text"];
    var farm_plant_biotag_descs_biotag_reclusive_value = farm_plant_biotag_descs_group.array(1)["value"];
    var farm_plant_biotag_descs_biotag_reclusive = farm_plant_biotag_descs_biotag_reclusive_value["text"];
    var farm_plant_biotag_descs_biotag_putrescent_value = farm_plant_biotag_descs_group.array(2)["value"];
    var farm_plant_biotag_descs_biotag_putrescent = farm_plant_biotag_descs_biotag_putrescent_value["text"];
    var farm_plant_biotag_descs_keys.0 = "biotag_invasive";
    var farm_plant_biotag_descs_keys.1 = "biotag_reclusive";
    farm_plant_biotag_descs_ref = {biotag_invasive: farm_plant_biotag_descs_biotag_invasive, biotag_putrescent: farm_plant_biotag_descs_biotag_putrescent, biotag_reclusive: farm_plant_biotag_descs_biotag_reclusive};
    $Texts.farm_plant_biotag_descs = farm_plant_biotag_descs_ref;
    // get@532
    __o = $Data.text.byId.get("farm_plant_neighbor_biotag");
    var farm_plant_neighbor_biotag_value = __o["value"];
    $Texts.farm_plant_neighbor_biotag = farm_plant_neighbor_biotag_value["text"];
    // get@532
    __o = $Data.text.byId.get("farm_plant_variants");
    var farm_plant_variants_value = __o["value"];
    $Texts.farm_plant_variants = farm_plant_variants_value["text"];
    // get@532
    __o = $Data.text.byId.get("farm_plant_grows_into");
    var farm_plant_grows_into_value = __o["value"];
    $Texts.farm_plant_grows_into = farm_plant_grows_into_value["text"];
    // get@532
    __o = $Data.text.byId.get("farm_plant_products");
    var farm_plant_products_value = __o["value"];
    $Texts.farm_plant_products = farm_plant_products_value["text"];
    // get@532
    __o = $Data.text.byId.get("farm_plant_adjacency");
    var farm_plant_adjacency_value = __o["value"];
    $Texts.farm_plant_adjacency = farm_plant_adjacency_value["text"];
    // get@532
    __o = $Data.text.byId.get("farm_plant_enrichment");
    var farm_plant_enrichment_value = __o["value"];
    $Texts.farm_plant_enrichment = farm_plant_enrichment_value["text"];
    // get@532
    __o = $Data.text.byId.get("logistics_import");
    var logistics_import_value = __o["value"];
    $Texts.logistics_import = logistics_import_value["text"];
    // get@532
    __o = $Data.text.byId.get("logistics_export");
    var logistics_export_value = __o["value"];
    $Texts.logistics_export = logistics_export_value["text"];
    // get@532
    __o = $Data.text.byId.get("logistics_no_export");
    var logistics_no_export_value = __o["value"];
    $Texts.logistics_no_export = logistics_no_export_value["text"];
    // get@532
    __o = $Data.text.byId.get("logistics_no_import");
    var logistics_no_import_value = __o["value"];
    $Texts.logistics_no_import = logistics_no_import_value["text"];
    // get@532
    __o = $Data.text.byId.get("logistics_inactive");
    var logistics_inactive_value = __o["value"];
    $Texts.logistics_inactive = logistics_inactive_value["text"];
    // get@532
    __o = $Data.text.byId.get("logistics_returning");
    var logistics_returning_value = __o["value"];
    $Texts.logistics_returning = logistics_returning_value["text"];
    // get@532
    __o = $Data.text.byId.get("logistics_incoming");
    var logistics_incoming_value = __o["value"];
    $Texts.logistics_incoming = logistics_incoming_value["text"];
    // get@532
    __o = $Data.text.byId.get("logistics_outgoing");
    var logistics_outgoing_value = __o["value"];
    $Texts.logistics_outgoing = logistics_outgoing_value["text"];
    // get@532
    __o = $Data.text.byId.get("logistics_select_destination");
    var logistics_select_destination_value = __o["value"];
    $Texts.logistics_select_destination = logistics_select_destination_value["text"];
    // get@532
    __o = $Data.text.byId.get("logistics_start_route");
    var logistics_start_route_value = __o["value"];
    $Texts.logistics_start_route = logistics_start_route_value["text"];
    // get@532
    __o = $Data.text.byId.get("logistics_create_route");
    var logistics_create_route_value = __o["value"];
    $Texts.logistics_create_route = logistics_create_route_value["text"];
    // get@532
    __o = $Data.text.byId.get("logistics_modify_route");
    var logistics_modify_route_value = __o["value"];
    $Texts.logistics_modify_route = logistics_modify_route_value["text"];
    // get@532
    __o = $Data.text.byId.get("logistics_edit_route");
    var logistics_edit_route_value = __o["value"];
    $Texts.logistics_edit_route = logistics_edit_route_value["text"];
    // get@532
    __o = $Data.text.byId.get("logistics_send_shuttle");
    var logistics_send_shuttle_value = __o["value"];
    $Texts.logistics_send_shuttle = logistics_send_shuttle_value["text"];
    // get@532
    __o = $Data.text.byId.get("logistics_return_here");
    var logistics_return_here_value = __o["value"];
    $Texts.logistics_return_here = logistics_return_here_value["text"];
    // get@532
    __o = $Data.text.byId.get("logistics_returning_route");
    var logistics_returning_route_value = __o["value"];
    $Texts.logistics_returning_route = logistics_returning_route_value["text"];
    // get@532
    __o = $Data.text.byId.get("logistics_select_item_to_import");
    var logistics_select_item_to_import_value = __o["value"];
    $Texts.logistics_select_item_to_import = logistics_select_item_to_import_value["text"];
    // get@532
    __o = $Data.text.byId.get("logistics_select_item_to_export");
    var logistics_select_item_to_export_value = __o["value"];
    $Texts.logistics_select_item_to_export = logistics_select_item_to_export_value["text"];
    // get@532
    __o = $Data.text.byId.get("logistics_set_max");
    var logistics_set_max_value = __o["value"];
    $Texts.logistics_set_max = logistics_set_max_value["text"];
    // get@532
    __o = $Data.text.byId.get("logistics_cannot_create_route_with_no_items");
    var logistics_cannot_create_route_with_no_items_value = __o["value"];
    $Texts.logistics_cannot_create_route_with_no_items = logistics_cannot_create_route_with_no_items_value["text"];
    // get@532
    __o = $Data.text.byId.get("logistics_export_item_unavailable");
    var logistics_export_item_unavailable_value = __o["value"];
    // closure : <none>@17766
    $Texts.logistics_export_item_unavailable = logistics_export_item_unavailable_value.<none>;
    // get@532
    __o = $Data.text.byId.get("logistics_name_already_used");
    var logistics_name_already_used_value = __o["value"];
    $Texts.logistics_name_already_used = logistics_name_already_used_value["text"];
    // get@532
    __o = $Data.text.byId.get("logistics_name_must_not_be_empty");
    var logistics_name_must_not_be_empty_value = __o["value"];
    $Texts.logistics_name_must_not_be_empty = logistics_name_must_not_be_empty_value["text"];
    // get@532
    __o = $Data.text.byId.get("logistics_station_no_storage");
    var logistics_station_no_storage_value = __o["value"];
    $Texts.logistics_station_no_storage = logistics_station_no_storage_value["text"];
    // get@532
    __o = $Data.text.byId.get("logistics_station_no_storage_possible");
    var logistics_station_no_storage_possible_value = __o["value"];
    $Texts.logistics_station_no_storage_possible = logistics_station_no_storage_possible_value["text"];
    // get@532
    __o = $Data.text.byId.get("logistics_target_too_far");
    var logistics_target_too_far_value = __o["value"];
    $Texts.logistics_target_too_far = logistics_target_too_far_value["text"];
    // get@532
    __o = $Data.text.byId.get("market_store_name");
    var market_store_name_value = __o["value"];
    $Texts.market_store_name = market_store_name_value["text"];
    // get@532
    __o = $Data.text.byId.get("market_buy");
    var market_buy_value = __o["value"];
    $Texts.market_buy = market_buy_value["text"];
    // get@532
    __o = $Data.text.byId.get("market_sell");
    var market_sell_value = __o["value"];
    $Texts.market_sell = market_sell_value["text"];
    // get@532
    __o = $Data.text.byId.get("market_trade");
    var market_trade_value = __o["value"];
    $Texts.market_trade = market_trade_value["text"];
    // get@532
    __o = $Data.text.byId.get("market_store");
    var market_store_value = __o["value"];
    $Texts.market_store = market_store_value["text"];
    // get@532
    __o = $Data.text.byId.get("market_store_in");
    var market_store_in_value = __o["value"];
    $Texts.market_store_in = market_store_in_value["text"];
    // get@532
    __o = $Data.text.byId.get("market_store_out");
    var market_store_out_value = __o["value"];
    $Texts.market_store_out = market_store_out_value["text"];
    // get@532
    __o = $Data.text.byId.get("market_tradestation");
    var market_tradestation_value = __o["value"];
    $Texts.market_tradestation = market_tradestation_value["text"];
    // get@532
    __o = $Data.text.byId.get("market_unsellable");
    var market_unsellable_value = __o["value"];
    $Texts.market_unsellable = market_unsellable_value["text"];
    // get@532
    __o = $Data.text.byId.get("market_balance");
    var market_balance_value = __o["value"];
    $Texts.market_balance = market_balance_value["text"];
    // get@532
    __o = $Data.text.byId.get("market_confirmBuyoutSell");
    var market_confirmBuyoutSell_value = __o["value"];
    // closure : <none>@17767
    $Texts.market_confirmBuyoutSell = market_confirmBuyoutSell_value.<none>;
    // get@532
    __o = $Data.text.byId.get("market_confirmBuyoutBuy");
    var market_confirmBuyoutBuy_value = __o["value"];
    // closure : <none>@17768
    $Texts.market_confirmBuyoutBuy = market_confirmBuyoutBuy_value.<none>;
    // get@532
    __o = $Data.text.byId.get("market_confirmBuyoutTradeWinCredits");
    var market_confirmBuyoutTradeWinCredits_value = __o["value"];
    // closure : <none>@17769
    $Texts.market_confirmBuyoutTradeWinCredits = market_confirmBuyoutTradeWinCredits_value.<none>;
    // get@532
    __o = $Data.text.byId.get("market_confirmBuyoutTradeLoseCredits");
    var market_confirmBuyoutTradeLoseCredits_value = __o["value"];
    // closure : <none>@17770
    $Texts.market_confirmBuyoutTradeLoseCredits = market_confirmBuyoutTradeLoseCredits_value.<none>;
    // get@532
    __o = $Data.text.byId.get("market_title");
    var market_title_value = __o["value"];
    // closure : <none>@17771
    $Texts.market_title = market_title_value.<none>;
    // get@532
    __o = $Data.text.byId.get("market_select_item");
    var market_select_item_value = __o["value"];
    $Texts.market_select_item = market_select_item_value["text"];
    // get@532
    __o = $Data.text.byId.get("market_sell_amount");
    var market_sell_amount_value = __o["value"];
    $Texts.market_sell_amount = market_sell_amount_value["text"];
    // get@532
    __o = $Data.text.byId.get("market_sell_price");
    var market_sell_price_value = __o["value"];
    $Texts.market_sell_price = market_sell_price_value["text"];
    // get@532
    __o = $Data.text.byId.get("market_buy_avg_text");
    var market_buy_avg_text_value = __o["value"];
    // closure : <none>@17772
    $Texts.market_buy_avg_text = market_buy_avg_text_value.<none>;
    // get@532
    __o = $Data.text.byId.get("market_sell_avg_text");
    var market_sell_avg_text_value = __o["value"];
    // closure : <none>@17773
    $Texts.market_sell_avg_text = market_sell_avg_text_value.<none>;
    // get@532
    __o = $Data.text.byId.get("market_sell_no_price");
    var market_sell_no_price_value = __o["value"];
    $Texts.market_sell_no_price = market_sell_no_price_value["text"];
    // get@532
    __o = $Data.text.byId.get("market_tax_text");
    var market_tax_text_value = __o["value"];
    // closure : <none>@17774
    $Texts.market_tax_text = market_tax_text_value.<none>;
    // get@532
    __o = $Data.text.byId.get("market_orders");
    var market_orders_value = __o["value"];
    $Texts.market_orders = market_orders_value["text"];
    // get@532
    __o = $Data.text.byId.get("market_sell_tax_tip");
    var market_sell_tax_tip_value = __o["value"];
    // closure : <none>@17775
    $Texts.market_sell_tax_tip = market_sell_tax_tip_value.<none>;
    // get@532
    __o = $Data.text.byId.get("market_sell_avg_price_tip");
    var market_sell_avg_price_tip_value = __o["value"];
    $Texts.market_sell_avg_price_tip = market_sell_avg_price_tip_value["text"];
    // get@532
    __o = $Data.text.byId.get("market_select_buy_title");
    var market_select_buy_title_value = __o["value"];
    $Texts.market_select_buy_title = market_select_buy_title_value["text"];
    // get@532
    __o = $Data.text.byId.get("market_select_sell_title");
    var market_select_sell_title_value = __o["value"];
    $Texts.market_select_sell_title = market_select_sell_title_value["text"];
    // get@532
    __o = $Data.text.byId.get("market_no_corpo");
    var market_no_corpo_value = __o["value"];
    $Texts.market_no_corpo = market_no_corpo_value["text"];
    // get@532
    __o = $Data.text.byId.get("market_no_storage");
    var market_no_storage_value = __o["value"];
    $Texts.market_no_storage = market_no_storage_value["text"];
    // get@532
    __o = $Data.text.byId.get("market_not_enough_storage");
    var market_not_enough_storage_value = __o["value"];
    $Texts.market_not_enough_storage = market_not_enough_storage_value["text"];
    // get@532
    __o = $Data.text.byId.get("market_not_enough_fee_money");
    var market_not_enough_fee_money_value = __o["value"];
    $Texts.market_not_enough_fee_money = market_not_enough_fee_money_value["text"];
    // get@532
    __o = $Data.text.byId.get("market_sell_order_done");
    var market_sell_order_done_value = __o["value"];
    $Texts.market_sell_order_done = market_sell_order_done_value["text"];
    // get@532
    __o = $Data.text.byId.get("market_sell_order_fail");
    var market_sell_order_fail_value = __o["value"];
    $Texts.market_sell_order_fail = market_sell_order_fail_value["text"];
    // get@532
    __o = $Data.text.byId.get("market_no_item_order");
    var market_no_item_order_value = __o["value"];
    $Texts.market_no_item_order = market_no_item_order_value["text"];
    // get@532
    __o = $Data.text.byId.get("market_buy_order_done");
    var market_buy_order_done_value = __o["value"];
    $Texts.market_buy_order_done = market_buy_order_done_value["text"];
    // get@532
    __o = $Data.text.byId.get("market_buy_order_fail");
    var market_buy_order_fail_value = __o["value"];
    $Texts.market_buy_order_fail = market_buy_order_fail_value["text"];
    // get@532
    __o = $Data.text.byId.get("market_price_too_low");
    var market_price_too_low_value = __o["value"];
    // closure : <none>@17776
    $Texts.market_price_too_low = market_price_too_low_value.<none>;
    // get@532
    __o = $Data.text.byId.get("market_order_expire");
    var market_order_expire_value = __o["value"];
    // closure : <none>@17777
    $Texts.market_order_expire = market_order_expire_value.<none>;
    // get@532
    __o = $Data.text.byId.get("market_sellOrder");
    var market_sellOrder_value = __o["value"];
    $Texts.market_sellOrder = market_sellOrder_value["text"];
    // get@532
    __o = $Data.text.byId.get("market_sellOrderFor");
    var market_sellOrderFor_value = __o["value"];
    // closure : <none>@17778
    $Texts.market_sellOrderFor = market_sellOrderFor_value.<none>;
    // get@532
    __o = $Data.text.byId.get("market_seller");
    var market_seller_value = __o["value"];
    $Texts.market_seller = market_seller_value["text"];
    // get@532
    __o = $Data.text.byId.get("huds_space_base_default_name");
    var huds_space_base_default_name_value = __o["value"];
    $Texts.huds_space_base_default_name = huds_space_base_default_name_value["text"];
    // get@532
    __o = $Data.text.byId.get("huds_resource_need_scan");
    var huds_resource_need_scan_value = __o["value"];
    $Texts.huds_resource_need_scan = huds_resource_need_scan_value["text"];
    // get@532
    __o = $Data.text.byId.get("huds_pathway");
    var huds_pathway_value = __o["value"];
    // closure : <none>@17779
    $Texts.huds_pathway = huds_pathway_value.<none>;
    // get@532
    __o = $Data.text.byId.get("tips_ftl_requires");
    var tips_ftl_requires_value = __o["value"];
    // closure : <none>@17780
    $Texts.tips_ftl_requires = tips_ftl_requires_value.<none>;
    // get@532
    __o = $Data.text.byId.get("tips_ftl_required_attribute_error");
    var tips_ftl_required_attribute_error_value = __o["value"];
    // closure : <none>@17781
    $Texts.tips_ftl_required_attribute_error = tips_ftl_required_attribute_error_value.<none>;
    // get@532
    __o = $Data.text.byId.get("tips_unknown_system");
    var tips_unknown_system_value = __o["value"];
    $Texts.tips_unknown_system = tips_unknown_system_value["text"];
    // get@532
    __o = $Data.text.byId.get("tips_default_item_desc");
    var tips_default_item_desc_value = __o["value"];
    // closure : <none>@17782
    $Texts.tips_default_item_desc = tips_default_item_desc_value.<none>;
    // get@532
    __o = $Data.text.byId.get("tips_required_attribute_error");
    var tips_required_attribute_error_value = __o["value"];
    // closure : <none>@17783
    $Texts.tips_required_attribute_error = tips_required_attribute_error_value.<none>;
    // get@532
    __o = $Data.text.byId.get("tips_ftl_skill_key");
    var tips_ftl_skill_key_value = __o["value"];
    // closure : <none>@17784
    $Texts.tips_ftl_skill_key = tips_ftl_skill_key_value.<none>;
    // get@532
    __o = $Data.text.byId.get("tips_ftl_charging");
    var tips_ftl_charging_value = __o["value"];
    // closure : <none>@17785
    $Texts.tips_ftl_charging = tips_ftl_charging_value.<none>;
    // get@532
    __o = $Data.text.byId.get("tips_teleporting_to");
    var tips_teleporting_to_value = __o["value"];
    // closure : <none>@17786
    $Texts.tips_teleporting_to = tips_teleporting_to_value.<none>;
    // get@532
    __o = $Data.text.byId.get("tips_equipment_destroyed");
    var tips_equipment_destroyed_value = __o["value"];
    $Texts.tips_equipment_destroyed = tips_equipment_destroyed_value["text"];
    // get@532
    __o = $Data.text.byId.get("tips_experience_required");
    var tips_experience_required_value = __o["value"];
    $Texts.tips_experience_required = tips_experience_required_value["text"];
    // get@532
    __o = $Data.text.byId.get("tips_ship_user");
    var tips_ship_user_value = __o["value"];
    // closure : <none>@17787
    $Texts.tips_ship_user = tips_ship_user_value.<none>;
    // get@532
    __o = $Data.text.byId.get("combat_unknown_model");
    var combat_unknown_model_value = __o["value"];
    $Texts.combat_unknown_model = combat_unknown_model_value["text"];
    // get@532
    __o = $Data.text.byId.get("combat_remaining_dist_to_engage");
    var combat_remaining_dist_to_engage_value = __o["value"];
    // closure : <none>@17788
    $Texts.combat_remaining_dist_to_engage = combat_remaining_dist_to_engage_value.<none>;
    // get@532
    __o = $Data.text.byId.get("combat_nearest_lock");
    var combat_nearest_lock_value = __o["value"];
    // closure : <none>@17789
    $Texts.combat_nearest_lock = combat_nearest_lock_value.<none>;
    // get@532
    __o = $Data.text.byId.get("combat_engage_action");
    var combat_engage_action_value = __o["value"];
    // closure : <none>@17790
    $Texts.combat_engage_action = combat_engage_action_value.<none>;
    // get@532
    __o = $Data.text.byId.get("combat_approach_warning");
    var combat_approach_warning_value = __o["value"];
    $Texts.combat_approach_warning = combat_approach_warning_value["text"];
    // get@532
    __o = $Data.text.byId.get("combat_miss");
    var combat_miss_value = __o["value"];
    $Texts.combat_miss = combat_miss_value["text"];
    // get@532
    __o = $Data.text.byId.get("combat_absorb");
    var combat_absorb_value = __o["value"];
    $Texts.combat_absorb = combat_absorb_value["text"];
    // get@532
    __o = $Data.text.byId.get("ship_editor_choose_ship");
    var ship_editor_choose_ship_value = __o["value"];
    $Texts.ship_editor_choose_ship = ship_editor_choose_ship_value["text"];
    // get@532
    __o = $Data.text.byId.get("ship_editor_blueprint");
    var ship_editor_blueprint_value = __o["value"];
    $Texts.ship_editor_blueprint = ship_editor_blueprint_value["text"];
    // get@532
    __o = $Data.text.byId.get("ship_editor_from_clipboard");
    var ship_editor_from_clipboard_value = __o["value"];
    $Texts.ship_editor_from_clipboard = ship_editor_from_clipboard_value["text"];
    // get@532
    __o = $Data.text.byId.get("ship_editor_ship");
    var ship_editor_ship_value = __o["value"];
    $Texts.ship_editor_ship = ship_editor_ship_value["text"];
    // get@532
    __o = $Data.text.byId.get("ship_editor_piece");
    var ship_editor_piece_value = __o["value"];
    $Texts.ship_editor_piece = ship_editor_piece_value["text"];
    // get@532
    __o = $Data.text.byId.get("ship_editor_label_rotate");
    var ship_editor_label_rotate_value = __o["value"];
    $Texts.ship_editor_label_rotate = ship_editor_label_rotate_value["text"];
    // get@532
    __o = $Data.text.byId.get("ship_editor_label_scale");
    var ship_editor_label_scale_value = __o["value"];
    $Texts.ship_editor_label_scale = ship_editor_label_scale_value["text"];
    // get@532
    __o = $Data.text.byId.get("ship_editor_label_alpha");
    var ship_editor_label_alpha_value = __o["value"];
    $Texts.ship_editor_label_alpha = ship_editor_label_alpha_value["text"];
    // get@532
    __o = $Data.text.byId.get("ship_editor_label_stretch");
    var ship_editor_label_stretch_value = __o["value"];
    $Texts.ship_editor_label_stretch = ship_editor_label_stretch_value["text"];
    // get@532
    __o = $Data.text.byId.get("ship_editor_label_thickness");
    var ship_editor_label_thickness_value = __o["value"];
    $Texts.ship_editor_label_thickness = ship_editor_label_thickness_value["text"];
    // get@532
    __o = $Data.text.byId.get("ship_editor_label_priority");
    var ship_editor_label_priority_value = __o["value"];
    $Texts.ship_editor_label_priority = ship_editor_label_priority_value["text"];
    // get@532
    __o = $Data.text.byId.get("ship_editor_load_blueprint");
    var ship_editor_load_blueprint_value = __o["value"];
    $Texts.ship_editor_load_blueprint = ship_editor_load_blueprint_value["text"];
    // get@532
    __o = $Data.text.byId.get("ship_editor_no_files");
    var ship_editor_no_files_value = __o["value"];
    $Texts.ship_editor_no_files = ship_editor_no_files_value["text"];
    // get@532
    __o = $Data.text.byId.get("ship_editor_delete");
    var ship_editor_delete_value = __o["value"];
    $Texts.ship_editor_delete = ship_editor_delete_value["text"];
    // get@532
    __o = $Data.text.byId.get("ship_editor_load");
    var ship_editor_load_value = __o["value"];
    $Texts.ship_editor_load = ship_editor_load_value["text"];
    // get@532
    __o = $Data.text.byId.get("ship_editor_confirm_delete");
    var ship_editor_confirm_delete_value = __o["value"];
    // closure : <none>@17791
    $Texts.ship_editor_confirm_delete = ship_editor_confirm_delete_value.<none>;
    // get@532
    __o = $Data.text.byId.get("ship_editor_default_group_title");
    var ship_editor_default_group_title_value = __o["value"];
    $Texts.ship_editor_default_group_title = ship_editor_default_group_title_value["text"];
    // get@532
    __o = $Data.text.byId.get("ship_editor_leave_confirm_message");
    var ship_editor_leave_confirm_message_value = __o["value"];
    $Texts.ship_editor_leave_confirm_message = ship_editor_leave_confirm_message_value["text"];
    // get@532
    __o = $Data.text.byId.get("ship_editor_invalid_ship_title");
    var ship_editor_invalid_ship_title_value = __o["value"];
    $Texts.ship_editor_invalid_ship_title = ship_editor_invalid_ship_title_value["text"];
    // get@532
    __o = $Data.text.byId.get("ship_editor_color");
    var ship_editor_color_value = __o["value"];
    $Texts.ship_editor_color = ship_editor_color_value["text"];
    // get@532
    __o = $Data.text.byId.get("ship_editor_colors");
    var ship_editor_colors_value = __o["value"];
    $Texts.ship_editor_colors = ship_editor_colors_value["text"];
    // get@532
    __o = $Data.text.byId.get("ship_editor_decal");
    var ship_editor_decal_value = __o["value"];
    $Texts.ship_editor_decal = ship_editor_decal_value["text"];
    // get@532
    __o = $Data.text.byId.get("ship_editor_decals");
    var ship_editor_decals_value = __o["value"];
    $Texts.ship_editor_decals = ship_editor_decals_value["text"];
    // get@532
    __o = $Data.text.byId.get("ship_editor_skills_selector");
    var ship_editor_skills_selector_value = __o["value"];
    $Texts.ship_editor_skills_selector = ship_editor_skills_selector_value["text"];
    // get@532
    __o = $Data.text.byId.get("ship_editor_skill_settings");
    var ship_editor_skill_settings_value = __o["value"];
    $Texts.ship_editor_skill_settings = ship_editor_skill_settings_value["text"];
    // get@532
    __o = $Data.text.byId.get("ship_editor_power_toggle");
    var ship_editor_power_toggle_value = __o["value"];
    $Texts.ship_editor_power_toggle = ship_editor_power_toggle_value["text"];
    // get@532
    __o = $Data.text.byId.get("ship_editor_ammo_selection");
    var ship_editor_ammo_selection_value = __o["value"];
    $Texts.ship_editor_ammo_selection = ship_editor_ammo_selection_value["text"];
    // get@532
    __o = $Data.text.byId.get("ship_editor_no_module");
    var ship_editor_no_module_value = __o["value"];
    $Texts.ship_editor_no_module = ship_editor_no_module_value["text"];
    // get@532
    __o = $Data.text.byId.get("ship_editor_ship_stats");
    var ship_editor_ship_stats_value = __o["value"];
    $Texts.ship_editor_ship_stats = ship_editor_ship_stats_value["text"];
    // get@532
    __o = $Data.text.byId.get("ship_editor_modify_skill");
    var ship_editor_modify_skill_value = __o["value"];
    $Texts.ship_editor_modify_skill = ship_editor_modify_skill_value["text"];
    // get@532
    __o = $Data.text.byId.get("ship_editor_color_uppercase");
    var ship_editor_color_uppercase_value = __o["value"];
    $Texts.ship_editor_color_uppercase = ship_editor_color_uppercase_value["text"];
    // get@532
    __o = $Data.text.byId.get("ship_editor_ship_colors_uppercase");
    var ship_editor_ship_colors_uppercase_value = __o["value"];
    $Texts.ship_editor_ship_colors_uppercase = ship_editor_ship_colors_uppercase_value["text"];
    // get@532
    __o = $Data.text.byId.get("ship_editor_group_colors_uppercase");
    var ship_editor_group_colors_uppercase_value = __o["value"];
    $Texts.ship_editor_group_colors_uppercase = ship_editor_group_colors_uppercase_value["text"];
    // get@532
    __o = $Data.text.byId.get("ship_editor_custom_color_uppercase");
    var ship_editor_custom_color_uppercase_value = __o["value"];
    $Texts.ship_editor_custom_color_uppercase = ship_editor_custom_color_uppercase_value["text"];
    // get@532
    __o = $Data.text.byId.get("ship_editor_material_uppercase");
    var ship_editor_material_uppercase_value = __o["value"];
    $Texts.ship_editor_material_uppercase = ship_editor_material_uppercase_value["text"];
    // get@532
    __o = $Data.text.byId.get("ship_editor_assembly");
    var ship_editor_assembly_value = __o["value"];
    $Texts.ship_editor_assembly = ship_editor_assembly_value["text"];
    // get@532
    __o = $Data.text.byId.get("ship_editor_tools");
    var ship_editor_tools_value = __o["value"];
    $Texts.ship_editor_tools = ship_editor_tools_value["text"];
    // get@532
    __o = $Data.text.byId.get("ship_editor_customization");
    var ship_editor_customization_value = __o["value"];
    $Texts.ship_editor_customization = ship_editor_customization_value["text"];
    // get@532
    __o = $Data.text.byId.get("ship_editor_inventory");
    var ship_editor_inventory_value = __o["value"];
    $Texts.ship_editor_inventory = ship_editor_inventory_value["text"];
    // get@532
    __o = $Data.text.byId.get("ship_editor_requires_structure_access");
    var ship_editor_requires_structure_access_value = __o["value"];
    // closure : <none>@17792
    $Texts.ship_editor_requires_structure_access = ship_editor_requires_structure_access_value.<none>;
    // get@532
    __o = $Data.text.byId.get("ship_editor_requires_deco_access");
    var ship_editor_requires_deco_access_value = __o["value"];
    // closure : <none>@17793
    $Texts.ship_editor_requires_deco_access = ship_editor_requires_deco_access_value.<none>;
    // get@532
    __o = $Data.text.byId.get("ship_editor_requires_decal_access");
    var ship_editor_requires_decal_access_value = __o["value"];
    // closure : <none>@17794
    $Texts.ship_editor_requires_decal_access = ship_editor_requires_decal_access_value.<none>;
    // get@532
    __o = $Data.text.byId.get("ship_editor_need_repair");
    var ship_editor_need_repair_value = __o["value"];
    $Texts.ship_editor_need_repair = ship_editor_need_repair_value["text"];
    // get@532
    __o = $Data.text.byId.get("ship_editor_remove_unknown_decal");
    var ship_editor_remove_unknown_decal_value = __o["value"];
    $Texts.ship_editor_remove_unknown_decal = ship_editor_remove_unknown_decal_value["text"];
    // get@532
    __o = $Data.text.byId.get("character_creation_title");
    var character_creation_title_value = __o["value"];
    $Texts.character_creation_title = character_creation_title_value["text"];
    // get@532
    __o = $Data.text.byId.get("character_creation_name");
    var character_creation_name_value = __o["value"];
    $Texts.character_creation_name = character_creation_name_value["text"];
    // get@532
    __o = $Data.text.byId.get("character_creation_invalid_name");
    var character_creation_invalid_name_value = __o["value"];
    $Texts.character_creation_invalid_name = character_creation_invalid_name_value["text"];
    // get@532
    __o = $Data.text.byId.get("character_creation_validate");
    var character_creation_validate_value = __o["value"];
    $Texts.character_creation_validate = character_creation_validate_value["text"];
    // get@532
    __o = $Data.text.byId.get("character_creation_body");
    var character_creation_body_value = __o["value"];
    $Texts.character_creation_body = character_creation_body_value["text"];
    // get@532
    __o = $Data.text.byId.get("character_creation_body_type");
    var character_creation_body_type_value = __o["value"];
    $Texts.character_creation_body_type = character_creation_body_type_value["text"];
    // get@532
    __o = $Data.text.byId.get("character_creation_outfit");
    var character_creation_outfit_value = __o["value"];
    $Texts.character_creation_outfit = character_creation_outfit_value["text"];
    // get@532
    __o = $Data.text.byId.get("character_creation_face");
    var character_creation_face_value = __o["value"];
    $Texts.character_creation_face = character_creation_face_value["text"];
    // get@532
    __o = $Data.text.byId.get("character_creation_face_type");
    var character_creation_face_type_value = __o["value"];
    $Texts.character_creation_face_type = character_creation_face_type_value["text"];
    // get@532
    __o = $Data.text.byId.get("character_creation_skin_color");
    var character_creation_skin_color_value = __o["value"];
    $Texts.character_creation_skin_color = character_creation_skin_color_value["text"];
    // get@532
    __o = $Data.text.byId.get("character_creation_eyes_color");
    var character_creation_eyes_color_value = __o["value"];
    $Texts.character_creation_eyes_color = character_creation_eyes_color_value["text"];
    // get@532
    __o = $Data.text.byId.get("character_creation_hair");
    var character_creation_hair_value = __o["value"];
    $Texts.character_creation_hair = character_creation_hair_value["text"];
    // get@532
    __o = $Data.text.byId.get("character_creation_haircut");
    var character_creation_haircut_value = __o["value"];
    $Texts.character_creation_haircut = character_creation_haircut_value["text"];
    // get@532
    __o = $Data.text.byId.get("character_creation_hair_color");
    var character_creation_hair_color_value = __o["value"];
    $Texts.character_creation_hair_color = character_creation_hair_color_value["text"];
    // get@532
    __o = $Data.text.byId.get("character_creation_hair_secondary_color");
    var character_creation_hair_secondary_color_value = __o["value"];
    $Texts.character_creation_hair_secondary_color = character_creation_hair_secondary_color_value["text"];
    // get@532
    __o = $Data.text.byId.get("galaxy_discovered");
    var galaxy_discovered_value = __o["value"];
    $Texts.galaxy_discovered = galaxy_discovered_value["text"];
    // get@532
    __o = $Data.text.byId.get("galaxy_not_discovered");
    var galaxy_not_discovered_value = __o["value"];
    $Texts.galaxy_not_discovered = galaxy_not_discovered_value["text"];
    // get@532
    __o = $Data.text.byId.get("galaxy_telluric_planet");
    var galaxy_telluric_planet_value = __o["value"];
    $Texts.galaxy_telluric_planet = galaxy_telluric_planet_value["text"];
    // get@532
    __o = $Data.text.byId.get("galaxy_ocean_planet");
    var galaxy_ocean_planet_value = __o["value"];
    $Texts.galaxy_ocean_planet = galaxy_ocean_planet_value["text"];
    // get@532
    __o = $Data.text.byId.get("galaxy_station");
    var galaxy_station_value = __o["value"];
    $Texts.galaxy_station = galaxy_station_value["text"];
    // get@532
    __o = $Data.text.byId.get("galaxy_stations");
    var galaxy_stations_value = __o["value"];
    $Texts.galaxy_stations = galaxy_stations_value["text"];
    // get@532
    __o = $Data.text.byId.get("galaxy_deposits");
    var galaxy_deposits_value = __o["value"];
    $Texts.galaxy_deposits = galaxy_deposits_value["text"];
    // get@532
    __o = $Data.text.byId.get("galaxy_resources");
    var galaxy_resources_value = __o["value"];
    $Texts.galaxy_resources = galaxy_resources_value["text"];
    // get@532
    __o = $Data.text.byId.get("galaxy_conditions");
    var galaxy_conditions_value = __o["value"];
    $Texts.galaxy_conditions = galaxy_conditions_value["text"];
    // get@532
    __o = $Data.text.byId.get("galaxy_missions");
    var galaxy_missions_value = __o["value"];
    $Texts.galaxy_missions = galaxy_missions_value["text"];
    // get@532
    __o = $Data.text.byId.get("galaxy_floors");
    var galaxy_floors_value = __o["value"];
    $Texts.galaxy_floors = galaxy_floors_value["text"];
    // get@532
    __o = $Data.text.byId.get("galaxy_sector");
    var galaxy_sector_value = __o["value"];
    $Texts.galaxy_sector = galaxy_sector_value["text"];
    // get@532
    __o = $Data.text.byId.get("galaxy_owner");
    var galaxy_owner_value = __o["value"];
    $Texts.galaxy_owner = galaxy_owner_value["text"];
    // get@532
    __o = $Data.text.byId.get("galaxy_finished");
    var galaxy_finished_value = __o["value"];
    $Texts.galaxy_finished = galaxy_finished_value["text"];
    // get@532
    __o = $Data.text.byId.get("galaxy_accessible");
    var galaxy_accessible_value = __o["value"];
    $Texts.galaxy_accessible = galaxy_accessible_value["text"];
    // get@532
    __o = $Data.text.byId.get("galaxy_required_level");
    var galaxy_required_level_value = __o["value"];
    $Texts.galaxy_required_level = galaxy_required_level_value["text"];
    // get@532
    __o = $Data.text.byId.get("galaxy_map_pan");
    var galaxy_map_pan_value = __o["value"];
    $Texts.galaxy_map_pan = galaxy_map_pan_value["text"];
    // get@532
    __o = $Data.text.byId.get("galaxy_map_zoom");
    var galaxy_map_zoom_value = __o["value"];
    $Texts.galaxy_map_zoom = galaxy_map_zoom_value["text"];
    // get@532
    __o = $Data.text.byId.get("galaxy_map_show_path");
    var galaxy_map_show_path_value = __o["value"];
    $Texts.galaxy_map_show_path = galaxy_map_show_path_value["text"];
    // get@532
    __o = $Data.text.byId.get("galaxy_nav_no_path");
    var galaxy_nav_no_path_value = __o["value"];
    $Texts.galaxy_nav_no_path = galaxy_nav_no_path_value["text"];
    // get@532
    __o = $Data.text.byId.get("galaxy_nav_unknown");
    var galaxy_nav_unknown_value = __o["value"];
    $Texts.galaxy_nav_unknown = galaxy_nav_unknown_value["text"];
    // get@532
    __o = $Data.text.byId.get("galaxy_distance");
    var galaxy_distance_value = __o["value"];
    $Texts.galaxy_distance = galaxy_distance_value["text"];
    // get@532
    __o = $Data.text.byId.get("interaction_wire_details");
    var interaction_wire_details_value = __o["value"];
    // closure : <none>@17795
    $Texts.interaction_wire_details = interaction_wire_details_value.<none>;
    // get@532
    __o = $Data.text.byId.get("ctrl_alt_mouse");
    var ctrl_alt_mouse_value = __o["value"];
    // closure : <none>@17796
    $Texts.ctrl_alt_mouse = ctrl_alt_mouse_value.<none>;
    // get@532
    __o = $Data.text.byId.get("menu_quadrant");
    var menu_quadrant_value = __o["value"];
    // closure : <none>@17797
    $Texts.menu_quadrant = menu_quadrant_value.<none>;
    // get@532
    __o = $Data.text.byId.get("menu_region");
    var menu_region_value = __o["value"];
    // closure : <none>@17798
    $Texts.menu_region = menu_region_value.<none>;
    // get@532
    __o = $Data.text.byId.get("menu_choose_quadrant");
    var menu_choose_quadrant_value = __o["value"];
    $Texts.menu_choose_quadrant = menu_choose_quadrant_value["text"];
    // get@532
    __o = $Data.text.byId.get("menu_confirm_quadrant");
    var menu_confirm_quadrant_value = __o["value"];
    // closure : <none>@17799
    $Texts.menu_confirm_quadrant = menu_confirm_quadrant_value.<none>;
    // get@532
    __o = $Data.text.byId.get("menu_choose_save");
    var menu_choose_save_value = __o["value"];
    $Texts.menu_choose_save = menu_choose_save_value["text"];
    // get@532
    __o = $Data.text.byId.get("menu_default_save");
    var menu_default_save_value = __o["value"];
    $Texts.menu_default_save = menu_default_save_value["text"];
    // get@532
    __o = $Data.text.byId.get("menu_player");
    var menu_player_value = __o["value"];
    // closure : <none>@17800
    $Texts.menu_player = menu_player_value.<none>;
    // get@532
    __o = $Data.text.byId.get("demo");
    var demo_value = __o["value"];
    var demo_group = demo_value["group"];
    var demo_ref = null;
    var demo_end_title_value = demo_group.array(0)["value"];
    var demo_end_title = demo_end_title_value["text"];
    var demo_end_subtitle_value = demo_group.array(1)["value"];
    var demo_end_subtitle = demo_end_subtitle_value["text"];
    var demo_start_title_value = demo_group.array(2)["value"];
    var demo_start_title = demo_start_title_value["text"];
    var demo_start_text_value = demo_group.array(3)["value"];
    var demo_start_text = demo_start_text_value["text"];
    var demo_keys.0 = "end_title";
    var demo_keys.1 = "end_subtitle";
    demo_ref = {end_subtitle: demo_end_subtitle, end_title: demo_end_title, start_text: demo_start_text, start_title: demo_start_title};
    $Texts.demo = demo_ref;
    // get@532
    __o = $Data.text.byId.get("cistern_tank");
    var cistern_tank_value = __o["value"];
    $Texts.cistern_tank = cistern_tank_value["text"];
    // get@532
    __o = $Data.text.byId.get("cistern_other");
    var cistern_other_value = __o["value"];
    $Texts.cistern_other = cistern_other_value["text"];
    // get@532
    __o = $Data.text.byId.get("popups_planet_discover_progress");
    var popups_planet_discover_progress_value = __o["value"];
    $Texts.popups_planet_discover_progress = popups_planet_discover_progress_value["text"];
    // get@532
    __o = $Data.text.byId.get("permits_requires");
    var permits_requires_value = __o["value"];
    // closure : <none>@17801
    $Texts.permits_requires = permits_requires_value.<none>;
    // get@532
    __o = $Data.text.byId.get("permits_upkeep_price");
    var permits_upkeep_price_value = __o["value"];
    // closure : <none>@17802
    $Texts.permits_upkeep_price = permits_upkeep_price_value.<none>;
    // get@532
    __o = $Data.text.byId.get("unknown_object");
    var unknown_object_value = __o["value"];
    $Texts.unknown_object = unknown_object_value["text"];
    // get@532
    __o = $Data.text.byId.get("welcome_tests");
    var welcome_tests_value = __o["value"];
    $Texts.welcome_tests = welcome_tests_value["text"];
    // get@532
    __o = $Data.text.byId.get("regions");
    var regions_value = __o["value"];
    var regions_group = regions_value["group"];
    var regions_ref = null;
    var regions_eu_value = regions_group.array(0)["value"];
    var regions_eu = regions_eu_value["text"];
    var regions_na_value = regions_group.array(1)["value"];
    var regions_na = regions_na_value["text"];
    var regions_as_value = regions_group.array(2)["value"];
    var regions_as = regions_as_value["text"];
    var regions_cn_value = regions_group.array(3)["value"];
    var regions_cn = regions_cn_value["text"];
    var regions_off_value = regions_group.array(4)["value"];
    var regions_off = regions_off_value["text"];
    var regions_keys.0 = "eu";
    var regions_keys.1 = "na";
    regions_ref = {as: regions_as, cn: regions_cn, eu: regions_eu, na: regions_na, off: regions_off};
    $Texts.regions = regions_ref;
    // get@532
    __o = $Data.text.byId.get("teleport_target_tip");
    var teleport_target_tip_value = __o["value"];
    // closure : <none>@17803
    $Texts.teleport_target_tip = teleport_target_tip_value.<none>;
    // get@532
    __o = $Data.text.byId.get("teleport_target_not_set_tip");
    var teleport_target_not_set_tip_value = __o["value"];
    $Texts.teleport_target_not_set_tip = teleport_target_not_set_tip_value["text"];
  }
}

