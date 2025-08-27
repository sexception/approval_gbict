// JavaScript Document

//탭메뉴
$(document).ready(function() {
	// Default Action
	$("ul.tabs").each(function() {
		$(this).children("li:first").addClass("active").show(); // Activate first tab
		$(this).children("li.active").closest("article").find(".tab_content").hide(); // Hide all tab content
		var activeTab = $(this).find("a").attr("href");
		$(activeTab).show();
	});
//	$(".tab_container").each(function() {
//		$(this).children(".tab_content:first").show();
//	})

	// On Click Event
	$("ul.tabs li").click(function() {
		$(this).closest("ul.tabs").children("li").removeClass("active");// Remove any "active" class
		$(this).addClass("active"); // Add "active" class to selected tab
		
		$(this).closest("article").find(".tab_content").hide(); // Hide all tab content
		var activeTab = $(this).find("a").attr("href"); // Find the rel
		// attribute value to
		// identify the active
		// tab + content
		$(activeTab).fadeIn(); // Fade in the active content
		return false;
	});
});


//a태그안에 title추가	
$("nav ul li a").each(function(){
	var add_title = $(this).text();
	//console.log(add_title);
	$(this).attr("title", add_title);
	});

//top으로 가기 버튼
$(".skip_top").click(function(){
    $("html,body").stop().animate({"scrollTop":0});
});

//gnbtoggle
$(".gnb li").hover(function(){
	$(this).children("ul").show();
	}, function(){
		$(this).children("ul").hide();
		});
		
//사이트맵toggle
$(".top_op1").click(function(){
	$(".sitemap_wrap").addClass("show");
	});
$(".sitemap_wrap .close").click(function(){
	$(".sitemap_wrap").removeClass("show");
	});	

//sitemap toggle
var acodian = {
  click: function(target) {
    var _self = this,
      $target = $(target);
    $target.on('click', function() {
      var $this = $(this);
      if ($this.children('.depth2').css('display') == 'none') {
        $('.depth2').slideUp();
        _self.onremove($target);

        $this.addClass('on');
        $this.children().slideDown();
      } else {
        $('.depth2').slideUp();
        _self.onremove($target);

      }
    });
  },
  onremove: function($target) {
    $target.removeClass('on');
  }
};
acodian.click('.sitemap .depth1');
	
//indicator toggle
$(".indicator p").click(function(){
	$(this).parent(".depth1").toggleClass("on");
	})		
//option_bar toggle
$(".top_op2").click(function(){
	$(".option_bar").toggleClass("on");
	$(".content").toggleClass("no_bar");
	});		
//option_bar toggle
$(".search_detail").click(function(){
	$(this).toggleClass("on");
	$(".search_box").toggleClass("on");
	$(".content").toggleClass("no_search");
	});		
 	

//결재문서 알림	
$(".approval em").click(function(){
	$(".message").addClass("show");
	});
$(".message p").click(function(){
	$(".message").removeClass("show");
	});	

//팝업 열기	
$(document).ready(function() {
	$(".openpopup").each(function(){
		var popupname = $(this).attr("name");
		$(this).click(function(){
		$("." + popupname).removeClass("close_this").addClass("open");
		});
		//팝업 닫기	
		$(".btn_closePopup, .btn_close").click(function(){
		  $(".popup_wrap").removeClass("open").addClass("close_this");
		  });
	 });
});	

//배경 이미지 넣기
$(".btn_cute, .btn_s").each(function(){
  var btn_cute = $(this).children("img").attr("src");
 $(this).css({backgroundImage: "url(" + btn_cute + ")"});
  });

//input file 설정
$(document).ready(function(){ var fileTarget = $('.filebox .upload-hidden'); fileTarget.on('change', function(){ // 값이 변경되면 
if(window.FileReader){ // modern browser 
var filename = $(this)[0].files[0].name; } else { // old IE 
var filename = $(this).val().split('/').pop().split('\\').pop(); // 파일명만 추출
 } // 추출한 파일명 삽입 
 $(this).siblings('.upload-name').val(filename); }); });


$(document).ready(function() {
	var indicator1 = $(".sub_content_wrap h2").text();
	var indicator2 = $(".sub_content_wrap h3").text();
	$(".indicator .step3 a").text(indicator1)
	$(".indicator .step4 p").text(indicator2);
	//active depth2
	$(".depth3 li.active").parent(".depth3").parent("li").addClass("active");
});

   
//active depth1
$(function(){
	var subPage = new Array;
	subPage[1] = "menu01";
	subPage[2] = "menu02";
	subPage[3] = "menu03";
	subPage[4] = "menu04";
	subPage[5] = "menu05";
	subPage[6] = "menu06";
	subPage[7] = "menu07";
	subPage[8] = "menu08";
	subPage[9] = "menu09";
	var url = location.href;
	var getAr1 = url.indexOf(subPage[1]);
	var getAr2 = url.indexOf(subPage[2]);
	var getAr3 = url.indexOf(subPage[3]);
	var getAr4 = url.indexOf(subPage[4]);
	var getAr5 = url.indexOf(subPage[5]);
	var getAr6 = url.indexOf(subPage[6]);
	var getAr7 = url.indexOf(subPage[7]);
	var getAr8 = url.indexOf(subPage[8]);
	var getAr9 = url.indexOf(subPage[9]);
	if(getAr1 != -1){
		$(".gnb li.depth1:eq(0)").addClass("active")
	};
	if(getAr2 != -1){
		$(".gnb li.depth1:eq(1)").addClass("active")
	};
	if(getAr3 != -1){
		$(".gnb li.depth1:eq(2)").addClass("active")
	};
	if(getAr4 != -1){
		$(".gnb li.depth1:eq(3)").addClass("active")
	};
	if(getAr5 != -1){
		$(".gnb li.depth1:eq(4)").addClass("active")
	};
	if(getAr6 != -1){
		$(".gnb li.depth1:eq(5)").addClass("active")
	};
	if(getAr7 != -1){
		$(".gnb li.depth1:eq(6)").addClass("active")
	};
	if(getAr8 != -1){
		$(".gnb li.depth1:eq(7)").addClass("active")
	};
	if(getAr9 != -1){
		$(".gnb li.depth1:eq(8)").addClass("active")
	};
});