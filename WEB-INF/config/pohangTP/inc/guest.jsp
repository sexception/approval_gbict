<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>    
	var tmp = "${guestmenu}";
	if ( tmp  == 'hidden'){ 
		var topmenu = $('#topmenuhiddenmenu');
		topmenu.css("display", "none");
		
		var A = $('#communitymenu');
	    	
		var hdn = A.find("li.community");
		hdn.each(function (index){
			if (index != 0) 
				$(this).css("display", "none");
		});	
	}		
