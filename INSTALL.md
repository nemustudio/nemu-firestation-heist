# Installation Guide

## Quick Start

Follow these steps to install and configure the Paleto Bay Heist system on your FiveM server.

## Prerequisites

Before installation, ensure you have:
- ✅ A working FiveM server
- ✅ QBCore Framework installed
- ✅ qb-target installed
- ✅ Basic knowledge of FiveM resource management

## Step-by-Step Installation

### 1. Download the Resource

```bash
cd /path/to/your/server/resources
git clone <repository-url> [paleto-heist]
```

Or manually download and extract to your resources folder.

### 2. Install Required MLO

**IMPORTANT**: This heist system requires the Paleto Bay Fire Station MLO to function properly.

1. Visit: https://forum.cfx.re/t/mlo-free-paleto-bay-fire-station/5058056
2. Download the MLO
3. Install it to your resources folder
4. Add to server.cfg: `ensure paleto-fire-station` (or the name of the MLO resource)

### 3. Configure the Script

Open `config.lua` and adjust settings to your preference:

```lua
-- Reward amount
Config.Reward = 20000000  -- $20 million default

-- Cooldown time (30 minutes)
Config.CooldownTime = 30 * 60 * 1000

-- Police requirement
Config.MinimumPolice = 0  -- Increase for more difficulty
```

### 4. Add to Server Config

Open your `server.cfg` and add:

```cfg
# Paleto Bay Heist System
ensure paleto-heist
```

**Important**: Make sure it loads AFTER qb-core and qb-target:

```cfg
ensure qb-core
ensure qb-target
ensure paleto-heist
```

### 5. Restart Server

```
refresh
restart paleto-heist
```

Or restart the entire server for a clean start.

## Verification

### Check if Resource Started

Look for these messages in your server console:

```
[Paleto Bay Heist] Resource started successfully
[Paleto Bay Heist] Developed by Nemu Studio LLC.
[Paleto Bay Heist] Reward: $20000000
[Paleto Bay Heist] Cooldown: 30 minutes
[Paleto Bay Heist] Minimum Police: 0
```

### Test In-Game

1. Join your server
2. Go to coordinates: `1968.2419, 4623.5181, 41.0795`
3. You should see an NPC with a target option
4. Try starting the heist

## Common Issues

### "Resource failed to start"

**Solution**: 
- Check if qb-core and qb-target are running
- Verify fxmanifest.lua is not corrupted
- Check server console for specific error messages

### "NPC not appearing"

**Solution**:
- Ensure you're at the correct coordinates
- Verify MLO is installed and loaded
- Restart the resource: `restart paleto-heist`

### "Can't target NPC"

**Solution**:
- Make sure qb-target is installed and running
- Check if your targeting distance is set correctly
- Try restarting qb-target: `restart qb-target`

### "Enemies not spawning"

**Solution**:
- Verify MLO is installed
- Check config.lua for correct coordinates
- Ensure you have proper weapon and ped permissions

## Advanced Configuration

### Adjust Difficulty

**Increase enemy count**:
```lua
Config.EnemiesPerLocation = 5  -- More enemies
```

**Change enemy weapons**:
```lua
Config.EnemyWeapons = {
    'WEAPON_ASSAULTRIFLE',
    'WEAPON_CARBINERIFLE',
    'WEAPON_HEAVYSNIPER'
}
```

**Increase police requirement**:
```lua
Config.MinimumPolice = 4  -- Needs 4 cops online
```

### Modify Looting Time

```lua
Config.LootingTime = 20000  -- 20 seconds per location
```

### Change Cooldown Period

```lua
Config.CooldownTime = 60 * 60 * 1000  -- 60 minutes
```

## Integration with Other Systems

### Police Dispatch Integration

To integrate with your police dispatch system, edit `server/main.lua`:

```lua
-- For ps-dispatch
exports['ps-dispatch']:CustomAlert({
    coords = coords,
    message = "Armed Robbery in Progress",
    dispatchCode = "10-90",
    description = "Paleto Bay Heist",
    radius = 0,
    sprite = 486,
    color = 1,
    scale = 1.0,
    length = 3,
})

-- For cd_dispatch
TriggerServerEvent('cd_dispatch:AddNotification', {
    job_table = {'police'},
    coords = coords,
    title = '10-90 - Armed Robbery',
    message = 'Heist in progress at Paleto Bay',
    flash = 0,
    unique_id = tostring(math.random(0000000, 9999999)),
    blip = {
        sprite = 486,
        scale = 1.0,
        colour = 1,
        flashes = false,
        text = '10-90 - Armed Robbery',
        time = (5 * 60 * 1000),
        sound = 1,
    }
})
```

### Discord Logging

Uncomment the discord log lines in `server/main.lua` and ensure you have a discord logging system installed (like qb-logs).

## Performance Optimization

### For Lower-End Servers

Reduce entity count:
```lua
Config.EnemiesPerLocation = 2  -- Fewer enemies
```

Increase marker draw distance threshold:
```lua
-- In client/main.lua, change:
if distance < 20.0 then  -- To: if distance < 10.0 then
```

## Support

If you encounter issues not covered here:
1. Check server console for error messages
2. Review the Troubleshooting section in README.md
3. Verify all dependencies are up to date
4. Create an issue on GitHub with detailed information

## Next Steps

After successful installation:
1. Test the heist with a friend
2. Adjust difficulty settings to your preference
3. Configure police integration
4. Set up Discord logging (optional)
5. Create server announcements about the new heist

---

**Installation Complete!** 🎉

Your Paleto Bay Heist system is now ready to use.
