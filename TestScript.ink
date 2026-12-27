[h1.key=helios1]
[i1.key=iscariotes1]
[r1.key=rain1]
[s1.key=spear1]
-> TestScript
=== TestScript ===
h1:테스트 대사 1
i1:테스트 대사 2
r1:테스트 대사 3
s1:테스트 대사 4
[h1.side=enemy]
h1:중간에 side 값 바뀌는지 테스트
[i1.side=none, i1.callsign="Change2"]
i1:중간에 side, callsign 값 바뀌는지 테스트
-> END