{-# LANGUAGE OverloadedStrings #-}
module Lib
    ( openWindow
    ) where

import SDL
import Linear ()
import Control.Monad (unless)


openWindow :: IO ()
openWindow = do
  initializeAll
  window <- createWindow "Zip Engine" defaultWindow
  renderer <- createRenderer window (-1) defaultRenderer
  appLoop renderer
  destroyWindow window

appLoop :: Renderer -> IO ()
appLoop renderer = do
  events <- pollEvents
  let eventIsQPress event =
        case eventPayload event of
          KeyboardEvent keyboardEvent ->
            keyboardEventKeyMotion keyboardEvent == Pressed &&
            keysymKeycode (keyboardEventKeysym keyboardEvent) == KeycodeQ
          _ -> False
      qPressed = any eventIsQPress events
  rendererDrawColor renderer $= V4 0 20 20 20
  clear renderer
  present renderer
  unless qPressed (appLoop renderer)
