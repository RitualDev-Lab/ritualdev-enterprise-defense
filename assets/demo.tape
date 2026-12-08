# Charm VHS script — ritualdev-enterprise-defense - Air-Gapped CI Security Gate
Output assets/demo.gif
Set Shell "bash"
Set FontSize 16
Set Width 920
Set Height 480
Set Theme "TokyoNight"
Set TypingSpeed 28ms

Type "# Problem: CI runners accidentally leak tokens or accept unvetted AI PR diffs"
Enter
Sleep 300ms
Type "npx -y @ritualdev-lab/agentshield doctor --air-gapped"
Enter
Sleep 2s
Sleep 3.5s
