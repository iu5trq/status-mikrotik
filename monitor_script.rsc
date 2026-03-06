:global msgID

:local token "INSERT_TOKEN"
:local chat "INSERT_CHATID"
:local internet "8.8.8.8"

# ping resources
:local netPing [/ping address=$internet count=3 interval=500ms]
:local uptime [/system resource get uptime]
:local cpu [/system resource get cpu-load]
:local time [/system clock get time]
:local date [/system clock get date]

# status
:local status "OK"
:if ($netPing = 0) do={ :set status "DOWN" }

# message
:local msg ("Status: " . $status . "%0AUptime: " . $uptime . "%0ACPU: " . $cpu . "%0AUpdated: " . $date . " " . $time)

# If no message exists yet, send a new one and save its ID. Otherwise, update the existing one.
:if ([:len $msgID] = 0) do={
    :local result [/tool fetch url=("https://api.telegram.org/bot" . $token . "/sendMessage?chat_id=" . $chat . "&text=" . $msg) output=user as-value]
    :local data ($result->"data")
    :local idStart ([:find $data "\"message_id\":" 0] + 13)
    :local idEnd [:find $data "," $idStart]
    :set msgID [:pick $data $idStart $idEnd]
} else={
    /tool fetch url=("https://api.telegram.org/bot" . $token . "/editMessageText?chat_id=" . $chat . "&message_id=" . $msgID . "&text=" . $msg) keep-result=no
}
