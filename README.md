# Fire Station Heist System

<div align="center">

![Version](https://img.shields.io/badge/version-1.0.3-blue.svg)
![Framework](https://img.shields.io/badge/framework-QBCore-green.svg)
![License](https://img.shields.io/badge/license-MIT-yellow.svg)

An advanced heist system for FiveM using QBCore framework, featuring NPC interactions, combat enemies, looting mechanics, and configurable rewards.

</div>

## 📋 Features

- ✅ **Quest System**: Accept heist jobs from an NPC at Paleto Bay
- ✅ **Combat System**: Face armed enemies at designated spawn locations (11 enemies)
- ✅ **Looting Mechanics**: Search 7 separate loot locations with animated looting
- ✅ **Ground Markers**: Red circles on ground showing loot locations (50m visibility)
- ✅ **Buyer Blip**: Green map marker appears after all loot collected, with GPS waypoint
- ✅ **Reward System**: Deliver goods to buyer for cash reward
- ✅ **Police Integration**: Requires minimum police online to start, optional ps-dispatch alerts
- ✅ **Cooldown System**: 30-minute cooldown between heists
- ✅ **Configurable**: Easy-to-edit config file for all settings
- ✅ **Optimized**: Clean code with proper performance optimization

## 📦 Dependencies

### Required
- [qb-core](https://github.com/qbcore-framework/qb-core) - QBCore Framework
- [qb-target](https://github.com/qbcore-framework/qb-target) - Targeting system

### Optional
- [ps-dispatch](https://github.com/Project-Sloth/ps-dispatch) - Police dispatch system (highly recommended)

### Required MLO
- [Paleto Bay Fire Station MLO](https://forum.cfx.re/t/mlo-free-paleto-bay-fire-station/5058056) - **REQUIRED** for proper location functionality

## 🚀 Installation

1. **Download the resource**
   ```bash
   cd resources
   git clone <repository-url> nemu-firestation-heist
   ```

2. **Install the required MLO**
   - Download and install the [Paleto Bay Fire Station MLO](https://forum.cfx.re/t/mlo-free-paleto-bay-fire-station/5058056)
   - Follow the MLO installation instructions

3. **Add to server.cfg**
   ```cfg
   ensure nemu-firestation-heist
   ```

4. **Configure the script**
   - Open `config.lua`
   - Adjust reward amounts, cooldown times, and police requirements
   - Save the file

5. **Restart your server**
   ```
   refresh
   ensure nemu-firestation-heist
   ```

## ⚙️ Configuration

### Basic Settings

```lua
Config.Reward = 20000000          -- Heist reward amount ($20M default)
Config.CooldownTime = 30 * 60 * 1000  -- Cooldown in milliseconds (30 minutes)
Config.MinimumPolice = 0          -- Minimum police required to start
Config.PoliceJobs = {'police'}    -- Police job names
Config.UseDispatch = true         -- Enable ps-dispatch integration (set to false if not installed)
```

### Loot Settings

```lua
Config.LootingTime = 15000        -- Time to loot each location (15 seconds)
Config.EnemiesPerLocation = 1     -- Enemies per spawn point (11 spawn locations = 11 total enemies)
```

### Enemy Configuration

```lua
Config.EnemyModels = {
    'g_m_y_lost_01',
    'g_m_y_lost_02',
    'g_m_y_lost_03'
}

Config.EnemyWeapons = {
    'WEAPON_PISTOL',
    'WEAPON_SMG',
    'WEAPON_ASSAULTRIFLE'
}
```

## 🎮 How to Play

### Step 1: Start the Heist
- Go to the quest giver NPC at Paleto Bay
- **Location**: `1968.2419, 4623.5181, 41.0795`
- Press **[E]** to start the heist

### Step 2: Clear Locations
- Travel to the general heist area
- **Look for red circles on the ground** (visible within 50 meters)
- **11 enemies will spawn** at designated patrol points around the area
- Eliminate hostile enemies (they won't be camping directly on loot spots)
- Get close to red circles and press **[E]** to loot each location (15 seconds each)
- **Circles remain until looted** - track your progress with notifications
- Watch the progress counter to track your status (X/7 locations looted)

### Step 3: Deliver Goods
- After looting all locations, **green blip appears on map** showing buyer location
- GPS automatically set to buyer
- Go to the buyer at the marked location
- **Location**: `-2330.9053, 4128.7041, 26.1879`
- Press **[E]** to deliver and receive your reward

## 📍 Locations

### Quest Giver (Start)
```
Coordinates: 1968.2419, 4623.5181, 41.0795
Heading: 144.6653
```

### Loot Locations (7 spots)
1. `-374.5352, 6118.2739, 31.4396`
2. `-370.9165, 6113.5518, 31.4396`
3. `-366.3812, 6106.8486, 31.4396`
4. `-367.7601, 6103.7261, 31.4396`
5. `-375.1682, 6112.6865, 31.4396`
6. `-369.5491, 6111.3013, 35.4395`
7. `-372.0988, 6108.8218, 35.4395`

### Buyer (Finish)
```
Coordinates: -2330.9053, 4128.7041, 26.1879
Heading: 69.4482
```

## 🛠️ Admin Commands

### Reset Cooldown
```
/resetheistcooldown [player_id]
```
- **Permission**: Admin only
- **Description**: Reset heist cooldown for a player
- **Usage**: `/resetheistcooldown 1` or `/resetheistcooldown` (for yourself)

## 🔧 Troubleshooting

### Enemies not spawning
- Ensure you have the required MLO installed
- Check if coordinates are correct in config.lua
- Verify you have proper permissions

### Loot locations not visible
- Make sure you started the heist properly
- **Look for red circles on the ground** (not map blips)
- Red markers are visible within 50 meters
- Stand within 3 meters of the circle to see the [E] prompt
- Enable `Config.Debug = true` to see console logs

### Can't start heist
- Check if minimum police requirement is met
- Verify cooldown has expired
- Ensure no other heist is currently active

### ps-dispatch not working
- Verify ps-dispatch is installed and running
- Check `Config.UseDispatch = true` in config.lua
- If you don't have ps-dispatch, set `Config.UseDispatch = false`
- Police will still receive basic notifications without ps-dispatch
- **Custom dispatch setup**: If you use a custom dispatch system, edit the export in `client/main.lua` line ~351:
  ```lua
  -- Replace this line with your dispatch export:
  exports['your-dispatch']:YourHeistAlert()
  ```

### Not receiving reward
- Make sure you looted all 7 locations
- Check server console for errors
- Verify QBCore is up to date

## 📝 Customization

### Change Reward Amount
Edit in `config.lua`:
```lua
Config.Reward = 50000000  -- Change to desired amount
```

### Adjust Cooldown Time
Edit in `config.lua`:
```lua
Config.CooldownTime = 60 * 60 * 1000  -- 60 minutes
```

### Modify Police Requirement
Edit in `config.lua`:
```lua
Config.MinimumPolice = 3  -- Requires 3 police online
```

### Change Enemy Count
Edit in `config.lua`:
```lua
Config.EnemiesPerLocation = 2  -- 11 spawn points × 2 = 22 enemies total
```

### Add More Police Jobs
Edit in `config.lua`:
```lua
Config.PoliceJobs = {'police', 'sheriff', 'state'}
```

## 📊 Performance

- **Resmon**: ~0.01ms idle, ~0.05ms during heist
- **Network Events**: Optimized with proper event handling
- **Memory**: ~2MB average usage
- **Entity Count**: 1-2 persistent NPCs, temporary enemies during heist

## 🤝 Support

For issues, suggestions, or support:
- Create an issue on GitHub
- Check existing documentation
- Review config.lua comments

## 📜 License

This project is licensed under the MIT License.

## 👨‍💻 Credits

**Developed by Nemu Studio LLC.**

- Advanced heist mechanics
- Optimized performance
- Professional code structure
- Comprehensive documentation

## 🔄 Changelog

### Version 1.0.0 (Initial Release)
- ✅ Complete heist system
- ✅ NPC interactions with qb-target
- ✅ Enemy spawn and combat system
- ✅ Looting mechanics with animations
- ✅ Reward system
- ✅ Cooldown management
- ✅ Police requirement system
- ✅ Configurable settings
- ✅ Admin commands

---

<div align="center">

**Made with ❤️ by Nemu Studio LLC.**

[Report Bug](https://github.com) · [Request Feature](https://github.com)

</div>
