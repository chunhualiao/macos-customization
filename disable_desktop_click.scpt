tell application "System Settings"
    activate
    delay 1 -- Wait for System Settings to open
end tell

tell application "System Events"
    tell process "System Settings"
        -- Navigate to Desktop & Dock
        tell menu bar 1
            tell menu bar item "View"
                tell menu "View"
                    click menu item "Desktop & Dock"
                end tell
            end tell
        end tell
        delay 1 -- Wait for Desktop & Dock pane to load

        -- Access Desktop & Stage Manager section
        tell window "Desktop & Dock"
            tell scroll area 1
                tell group 1
                    -- Set "Click wallpaper to reveal desktop" to "Only in Stage Manager"
                    tell pop up button 1
                        click
                        tell menu 1
                            click menu item "Only in Stage Manager"
                        end tell
                    end tell
                    delay 0.5

                    -- Ensure Stage Manager is turned off
                    tell button "Turn On" -- If Stage Manager is off, button says "Turn On"
                        if exists then
                            -- Stage Manager is already off, no action needed
                        else
                            -- Stage Manager is on, click to turn it off
                            tell button "Turn Off"
                                if exists then
                                    click
                                end if
                            end tell
                        end if
                    end tell
                end tell
            end tell
        end tell
    end tell
end tell

tell application "System Settings"
    quit
end tell
