# Changelog

All notable changes to the Fire Station Heist system will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [1.0.3] - 2024-01-05

### BREAKING CHANGES
- **Project renamed** from `paleto-heist` to `nemu-firestation-heist`
- **All event names changed** from `paleto-heist:*` to `firestation-heist:*`
- **Installation folder name** must be `nemu-firestation-heist`

### Added
- **Buyer blip on map** after all 7 loot locations cleared
- Green flashing blip (suitcase icon) marks buyer location
- GPS waypoint automatically set to buyer after looting complete
- Buyer blip removed after heist completion

### Changed
- Project name: `nemu-firestation-heist`
- Description: "Advanced Fire Station Heist System"
- Version bumped to 1.0.3
- All internal event names updated for consistency
- Server startup messages updated
- README installation instructions updated

## [1.0.2] - 2024-01-05

### Fixed
- **CRITICAL**: Separated enemy spawn locations from loot locations
- Enemies no longer spawn directly on top of loot spots
- Players can now properly interact with all 7 loot locations

### Changed
- Added 11 dedicated enemy spawn locations around the area
- Reduced enemy spawn offset from ±10m to ±2m for better positioning
- Changed enemy count: 11 enemies (1 per spawn location) instead of 21 (3 per loot location)
- Enemies now patrol the general area instead of camping loot spots

## [1.0.1] - 2024-01-05

### Fixed
- Improved loot location marker visibility with dual marker system (ground circle + vertical cylinder)
- Increased marker colors opacity from 100 to 150 for better visibility
- Increased circle radius from 1.5 to 2.0 for easier spotting
- Increased interaction distance from 2.0 to 3.0 meters

### Added
- Map blips for all loot locations (red crate icons)
- Blips automatically removed when location is looted
- Progress counter notification showing "X/7 locations looted"
- ps-dispatch integration for professional police alerts
- Config.UseDispatch toggle for dispatch system
- Enhanced debug logging for troubleshooting
- Better interaction prompts with color codes

### Changed
- Improved NPC targeting distance to 3.0 meters
- Enhanced notification messages with duration settings
- Optimized marker drawing loop performance (5ms instead of 0ms)

## [1.0.0] - 2024-01-05

### Added
- Initial release of Paleto Bay Heist system
- Quest NPC at Paleto Bay for heist initiation
- 7 loot locations with visual markers
- Enemy spawn system with armed NPCs
- Combat mechanics with various weapons
- Looting animation system (15 seconds per location)
- Buyer NPC for reward collection
- Configurable reward system (default: $20,000,000)
- 30-minute cooldown system between heists
- Police requirement system (configurable minimum)
- Admin command for cooldown reset
- qb-target integration for NPC interactions
- Performance optimization for low-end servers
- Comprehensive configuration file
- Full English documentation
- Installation guide
- MIT License

### Features
- **Quest System**: Accept jobs from NPC
- **Combat**: Face armed enemies at each location
- **Looting**: Interactive looting with progress bar
- **Rewards**: Cash payment upon completion
- **Cooldowns**: Per-player cooldown management
- **Police Check**: Requires minimum police online
- **Admin Tools**: Cooldown reset command

### Dependencies
- QBCore Framework
- qb-target
- Paleto Bay Fire Station MLO (required)

### Technical Details
- Clean code structure with client/server separation
- Optimized performance (~0.01ms idle)
- Proper entity cleanup on resource stop
- Configurable enemy types and weapons
- Customizable loot locations
- Visual markers with adjustable colors and radius

### Configuration Options
- Reward amount
- Cooldown duration
- Minimum police count
- Police job names
- Enemy models and weapons
- Looting time per location
- Visual marker settings
- Language strings

---

## Future Considerations

### Potential Features for Next Versions
- [ ] Multiple heist difficulties
- [ ] Team-based rewards distribution
- [ ] Item rewards in addition to cash
- [ ] Dynamic enemy scaling based on player count
- [ ] Advanced police integration (automatic dispatch)
- [ ] Discord webhook notifications
- [ ] Database persistence for statistics
- [ ] Leaderboard system
- [ ] VIP/Donator reward multipliers
- [ ] Random loot location selection
- [ ] Time-based challenges
- [ ] Achievement system

### Known Limitations
- Requires specific MLO installation
- Single heist type (expandable in future)
- Basic police notification system
- No built-in economy balancing

---

**Developed by Nemu Studio LLC.**
