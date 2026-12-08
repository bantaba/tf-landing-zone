# Connectivity Module
This module provides standard peering logic between Hub and Spoke virtual networks.

## Usage
Use this module to establish bi-directional peering between a Hub and a Spoke.

## Inputs
- `hub_vnet_id`: The ID of the Hub VNet
- `spoke_vnet_id`: The ID of the Spoke VNet
- `hub_rg_name`: The Resource Group name for the Hub
- `spoke_rg_name`: The Resource Group name for the Spoke
- `peering_name`: The name of the peering connection (default: hub-to-spoke-peering)
- `allow_gateway_transit`: Whether to allow gateway transit (Hub side)
- `allow_virtual_network_access`: Whether to allow virtual network access (Spoke side)
