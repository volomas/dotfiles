#!/usr/bin/env bash
set -euo pipefail

# macOS settings script — run manually when setting up a Mac or tweaking defaults.
# Includes your current non-standard macOS customizations plus Cmd<->Opt swap and
# Tahoe window corner radius override.
# Most changes apply after restarting apps; modifier keys and corner radius take
# full effect after logging out and back in.

echo "Applying macOS settings..."

# ------------------------------------------------------------------------------
# 1. Keyboard Modifier Mapping (Built-in Keyboard: VendorID 0, ProductID 0)
#    - Caps Lock -> Control
#    - Left/Right Option <-> Left/Right Command
# ------------------------------------------------------------------------------
CAPS_LOCK=30064771129      # 0x700000039
RIGHT_CTRL=30064771300     # 0x7000000E4
LEFT_OPT=30064771298       # 0x7000000E2
LEFT_CMD=30064771299       # 0x7000000E3
RIGHT_OPT=30064771302      # 0x7000000E6
RIGHT_CMD=30064771303      # 0x7000000E7

# Persist in System Settings -> Keyboard -> Keyboard Shortcuts -> Modifier Keys
defaults -currentHost write -g com.apple.keyboard.modifiermapping.0-0-0 -array \
  "<dict><key>HIDKeyboardModifierMappingSrc</key><integer>${CAPS_LOCK}</integer><key>HIDKeyboardModifierMappingDst</key><integer>${RIGHT_CTRL}</integer></dict>" \
  "<dict><key>HIDKeyboardModifierMappingSrc</key><integer>${LEFT_OPT}</integer><key>HIDKeyboardModifierMappingDst</key><integer>${LEFT_CMD}</integer></dict>" \
  "<dict><key>HIDKeyboardModifierMappingSrc</key><integer>${LEFT_CMD}</integer><key>HIDKeyboardModifierMappingDst</key><integer>${LEFT_OPT}</integer></dict>" \
  "<dict><key>HIDKeyboardModifierMappingSrc</key><integer>${RIGHT_OPT}</integer><key>HIDKeyboardModifierMappingDst</key><integer>${RIGHT_CMD}</integer></dict>" \
  "<dict><key>HIDKeyboardModifierMappingSrc</key><integer>${RIGHT_CMD}</integer><key>HIDKeyboardModifierMappingDst</key><integer>${RIGHT_OPT}</integer></dict>"

# Apply immediately to the built-in keyboard (scoped to 0-0 so it doesn't double-swap Karabiner VirtualHIDKeyboard)
hidutil property --matching '{"VendorID":0,"ProductID":0}' --set "{\"UserKeyMapping\":[
  {\"HIDKeyboardModifierMappingSrc\":${CAPS_LOCK},\"HIDKeyboardModifierMappingDst\":${RIGHT_CTRL}},
  {\"HIDKeyboardModifierMappingSrc\":${LEFT_OPT},\"HIDKeyboardModifierMappingDst\":${LEFT_CMD}},
  {\"HIDKeyboardModifierMappingSrc\":${LEFT_CMD},\"HIDKeyboardModifierMappingDst\":${LEFT_OPT}},
  {\"HIDKeyboardModifierMappingSrc\":${RIGHT_OPT},\"HIDKeyboardModifierMappingDst\":${RIGHT_CMD}},
  {\"HIDKeyboardModifierMappingSrc\":${RIGHT_CMD},\"HIDKeyboardModifierMappingDst\":${RIGHT_OPT}}
]}" >/dev/null

# ------------------------------------------------------------------------------
# 2. Window Corners & Appearance (macOS Tahoe)
# ------------------------------------------------------------------------------
# Square window corners for standard windows (Override1) and utility/inspector panels (Override2).
# Tahoe default: 26, Sequoia: 10; AppKit ignores 0, so 0.01 is the sharpest effective value.
# Revert: defaults delete -g NSConvolutionOverride1; defaults delete -g NSConvolutionOverride2
defaults write -g NSConvolutionOverride1 -float 0.01
defaults write -g NSConvolutionOverride2 -float 0.01

# Disable floating Liquid Glass sidebar appearance and remove glass sidebar corner rounding
# Revert: defaults delete -g NSSplitViewItemSidebarDefaultsToFloatingAppearance; defaults delete -g NSSplitViewItemGlassMinimumCornerRadius
defaults write -g NSSplitViewItemSidebarDefaultsToFloatingAppearance -bool false
defaults write -g NSSplitViewItemGlassMinimumCornerRadius -float 0

# Dark mode
defaults write -g AppleInterfaceStyle -string "Dark"

# Solid black wallpaper on all displays (blends the MacBook notch into the bezel without TopNotch)
swift -e 'import AppKit; let u = URL(fileURLWithPath: "/System/Library/Desktop Pictures/Solid Colors/Black.png"); for s in NSScreen.screens { try? NSWorkspace.shared.setDesktopImageURL(u, for: s, options: [:]) }'

# Disable wallpaper tinting in windows
defaults write -g AppleReduceDesktopTinting -bool true

# Reduce Motion (keep Reduce Transparency off so solid-black menu bar / notch hiding works)
defaults write com.apple.universalaccess reduceMotion -bool true 2>/dev/null || true
defaults write com.apple.universalaccess reduceTransparency -bool false 2>/dev/null || true

# ------------------------------------------------------------------------------
# 3. Speed & Animations
# ------------------------------------------------------------------------------
# Disable window open/close animations
defaults write -g NSAutomaticWindowAnimationsEnabled -bool false

# Make window resize and sheet animations nearly instant
defaults write -g NSWindowResizeTime -float 0.001

# Remove Quick Look panel animation delay
defaults write -g QLPanelAnimationDuration -float 0

# Remove Mission Control / Exposé animation delay
defaults write com.apple.dock expose-animation-duration -float 0

# Disable Dock app-launch bounce animation
defaults write com.apple.dock launchanim -bool false

# Disable all Finder animations
defaults write com.apple.finder DisableAllAnimations -bool true

# ------------------------------------------------------------------------------
# 4. Keyboard, Mouse & Scrolling
# ------------------------------------------------------------------------------
# Disable press-and-hold accent menu in favor of key repeat (for Vim/Neovim)
defaults write -g ApplePressAndHoldEnabled -bool false

# Don't minimize windows when double-clicking the titlebar
defaults write -g AppleMiniaturizeOnDoubleClick -bool false

# Traditional scroll direction (disable "Natural" scrolling)
defaults write -g com.apple.swipescrolldirection -bool false

# Disable mouse acceleration (linear pointer movement) and set tracking speed
defaults write -g com.apple.mouse.linear -bool true
defaults write -g com.apple.mouse.scaling -float 0.6875

# Optional: faster key repeat (uncomment if desired)
# defaults write -g KeyRepeat -int 2
# defaults write -g InitialKeyRepeat -int 15

# ------------------------------------------------------------------------------
# 5. Dock, Spaces & Window Manager (OmniWM friendly)
# ------------------------------------------------------------------------------
# Auto-hide Dock with zero delay and instant slide
defaults write com.apple.dock autohide -bool true
defaults write com.apple.dock autohide-delay -float 0
defaults write com.apple.dock autohide-time-modifier -float 0

# Group windows by application in Mission Control
defaults write com.apple.dock expose-group-apps -bool true

# Don't automatically rearrange Spaces based on most recent use
defaults write com.apple.dock mru-spaces -bool false

# Remove margins around macOS tiled windows
defaults write com.apple.WindowManager EnableTiledWindowMargins -bool false

# Hide desktop items and desktop widgets
defaults write com.apple.WindowManager HideDesktop -bool true
defaults write com.apple.WindowManager StandardHideWidgets -bool true
defaults write com.apple.WindowManager StageManagerHideWidgets -bool true

# ------------------------------------------------------------------------------
# 6. Finder
# ------------------------------------------------------------------------------
# Use list view in Finder windows by default
defaults write com.apple.finder FXPreferredViewStyle -string "Nlsv"

# ------------------------------------------------------------------------------
# Restart affected UI services
# ------------------------------------------------------------------------------
killall Dock Finder SystemUIServer 2>/dev/null || true

echo "Done! Log out and log back in (or restart apps) for corner radius and all global defaults to fully apply."
