{ pkgs ? import <nixpkgs> {} }:

pkgs.writeTextFile {
  name = "ha-config-3";
  destination = "/configuration.yaml";
  text = ''
    # Loads default set of integrations. Do not remove.
    default_config:

    frontend:
      themes: !include_dir_merge_named themes

    automation: !include automations.yaml
    script: !include scripts.yaml
    scene: !include scenes.yaml

    homeassistant:
      name: My Nix Home
      time_zone: Europe/London

    template:
      - switch:
          - name: "Example Switch"
            unique_id: nix_example_switch
            state: "{{ is_state('input_boolean.nix_switch', 'on') }}"
            turn_on:
              service: input_boolean.turn_on
              target:
                entity_id: input_boolean.nix_switch
            turn_off:
              service: input_boolean.turn_off
              target:
                entity_id: input_boolean.nix_switch

    input_boolean:
      nix_switch:
        name: "Example Switch"
        initial: false
        icon: mdi:toggle-switch
  '';
}