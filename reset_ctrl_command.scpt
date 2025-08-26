try
    do shell script "hidutil property --set '{\"UserKeyMapping\":[]}'"
    display dialog "Key mappings reset successfully." buttons {"OK"} default button "OK"
on error errMsg
    display dialog "Error resetting key mappings: " & errMsg buttons {"OK"} default button "OK"
end try
