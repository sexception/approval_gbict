var tapGroup1 = new Array(3);
tapGroup1[0] = 'sub01';
tapGroup1[1] = 'sub02';
tapGroup1[2] = 'sub03';


function CloseTapDetail(tapArray)
{
for (var i = 0; i < tapArray.length; i++)
{
document.getElementById(tapArray[i] + 'Tap').className = 'tapOff';
document.getElementById(tapArray[i] + 'Detail').style.display = 'none';
document.getElementById(tapArray[i] + 'More').style.display = 'none';
}
}

function OpenTapDetail(tapArray, tabIndex)
{
CloseTapDetail(tapArray);
document.getElementById(tapArray[tabIndex] + 'Tap').className = 'tapOn';
document.getElementById(tapArray[tabIndex] + 'Detail').style.display = 'block';
document.getElementById(tapArray[tabIndex] + 'More').style.display = 'block';
}

/*function checkBizID(bizID)  //사업자등록번호 체크 
{ 
    // bizID는 숫자만 10자리로 해서 문자열로 넘긴다. 
    var checkID = new Array(1, 3, 7, 1, 3, 7, 1, 3, 5, 1); 
    var tmpBizID, i, chkSum=0, c2, remander; 
     bizID = bizID.replace(/-/gi,''); 

     for (i=0; i<=7; i++) chkSum += checkID[i] * bizID.charAt(i); 
     c2 = "0" + (checkID[8] * bizID.charAt(8)); 
     c2 = c2.substring(c2.length - 2, c2.length); 
     chkSum += Math.floor(c2.charAt(0)) + Math.floor(c2.charAt(1)); 
     remander = (10 - (chkSum % 10)) % 10 ; 

    if (Math.floor(bizID.charAt(9)) == remander) return true ; // OK! 
      return false; 
} */


 $(document).ready(function() {
    $('#content-slider').lightSlider({
        item:1,
		auto:false,
        loop:true,
        slideMove:1,
        easing: 'cubic-bezier(0.25, 0, 0.25, 1)',
        speed:1000,
		autowidth:true
        
    });  
	$('#content-slider2').lightSlider({
        item:1,
		auto:true,
        loop:true,
        slideMove:1,
        easing: 'cubic-bezier(0.25, 0, 0.25, 1)',
        speed:1800,
		pauseOnHover:true
        
    });
	$('#content-slider3').lightSlider({
        item:1,
		auto:true,
        loop:true,
        slideMove:1,
        easing: 'cubic-bezier(0.25, 0, 0.25, 1)',
        speed:1400,
		pauseOnHover:true
        
    });    
  });
