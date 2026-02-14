import XMonad
import XMonad.Util.EZConfig
import System.Exit
import XMonad.Util.SpawnOnce
import XMonad.Hooks.ManageHelpers

main :: IO ()
main = xmonad $ def
  {
    terminal = "kitty",
    modMask = mod4Mask,
    startupHook = spawnOnce "kitty",
    manageHook = myManageHook <+> manageHook def
  }
  `additionalKeysP`
    [ ("M-q", spawn "brave --force-device-scale-factor=2 %U")
    , ("M-e", spawn "kitty")
    , ("M-r", spawn "GDK_SCALE=2 emacs -fn \"Monospace-24\"")
    , ("M-w", kill)
    ]

myManageHook = composeAll [isFullscreen --> doFullFloat]
