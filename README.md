# ScriptPlayer-Valhalla
# 비밀번호 0589
# 스크립트 작성 규칙
>스크립트 플레이어는 ink라는 서드파티 플러그인을 사용하여 개발되었습니다.</br>
>해당 플러그인의 문법과 대체로 일치합니다만, 선택지 문법은 제대로 구현되어있지 않습니다.
>https://github.com/inkle/ink/blob/master/Documentation/WritingWithInk.md
## 필수 문법
스크립트가 성립되기 위해서는 아래 문법이 스크립트의 시작과 끝에 필수적으로 들어가야 합니다.
아래 문법이 없으면 스크립트가 제대로 작동하지 않습니다.
```
-> 스크립트 이름
=== 스크립트 이름 ===

~~~(스크립트 내용)~~~

-> END
```
## 파일 저장
확장자는 **.ink**입니다.</br>
메모장을 사용해도 되지만, Sublime Text나 VS Code와 같은 텍스트 편집기를 추천합니다.</br>
텍스트 편집기로 스크립트를 편집한 뒤, 확장자를 .ink로 변경하면 됩니다.
>Sublime Text: https://www.sublimetext.com/download</br>
>VS Code: https://code.visualstudio.com/download
## 캐릭터 선언
스크립트의 맨 위에 아래 4줄이 필수적으로 들어가야 합니다.
```
[h1.key=helios1]
[i1.key=iscariotes1]
[r1.key=rain1]
[s1.key=spear1]
```
위 문법은 스크립트에서 쓰일 화자와 실제 캐릭터를 연결 및 선언하는 문구로서, 이것이 없으면 캐릭터를 인식하지 못합니다.
## 캐릭터 상태 변화
스크립트에서는 캐릭터의 콜사인, 본명, 그리고 진영을 언제나 변경할 수 있습니다.
명령어는 아래와 같습니다.
상태 변화 문법을 문장 중간에 넣는 것은 권장하지 않습니다.
```
// 콜사인 변경 문법. 반드시 쌍따옴표를 사용해야 합니다.
[r1.callsign="Frog1"]

// 본명 변경 문법. 반드시 쌍따옴표를 사용해야 합니다.
[s1.realname="Rachel"]

// 진영 변경 문법. 쌍따옴표를 사용하면 안됩니다. ally, enemy, none 3개의 값을 사용 가능합니다.
[h1.side=ally]
```
# 테스트 스크립트
```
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
```
