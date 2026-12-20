#include "..\base\FrameworkVersion.hpp"

//============================= East briefing (OPFOR) ============================
//------------------------------------ Credits -----------------------------------
player createDiaryRecord ["diary", ["Credits","
<br/>
*** Insert mission credits here. ***<br/>
<br/>
Made with " + FRAMEWORK_NAME_FULL]];

//-------------------------------- Administration --------------------------------
player createDiaryRecord ["diary", ["Administration","
<br/>
*** Insert information on administration and logistics here. ***
"]];

//------------------------------------ Mission -----------------------------------

player createDiaryRecord ["diary", ["Mission","
<br/>
*** Insert the mission here. ***
"]];

//----------------------------------- Situation ----------------------------------

player createDiaryRecord ["diary", ["Situation","
<font size='18'><font color='#FFFF00'>SITUATION</font color></font>
<br/>
*** Insert general information about the situation here.***<br/>
<br/>
<font size='18'><font color='#9400D3'>CIVILIAN CONSIDERATIONS</font color></font>
*** Insert information about civilians here.***<br/>
<br/>
<font size='18'><font color='#800000'>ENEMY FORCES</font color></font>
<br/>
*** Insert information about enemy forces here.***<br/>
<br/>
<font size='18'><font color='#008000'>FRIENDLY FORCES</font color></font>
<br/>
*** Insert information about friendly forces here.***
"]];