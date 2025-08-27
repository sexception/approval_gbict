<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu09" />

<c:import url="/pohangTp/community/comBbs${actTp}.do"></c:import>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />


<script type="text/javascript">
	$(document).ready(function(){
		var portalBbsTitle = ""; 
		switch("${searchVO.bbsId}")
		{
			case "BBSMSTR_000000000120" : portalBbsTitle = "공지사항"; 	 break;
			case "BBSMSTR_000000000121" : portalBbsTitle = "업무보고"; 	 break;
			case "BBSMSTR_000000000122" : portalBbsTitle = "노사협의회"; 	 break;
			case "BBSMSTR_000000000123" : portalBbsTitle = "자유게시판"; 	 break;
			case "BBSMSTR_000000000124" : portalBbsTitle = "자료실"; 		 break;
			case "BBSMSTR_000000000125" : portalBbsTitle = "시스템 사용문의"; break;
			case "BBSMSTR_000000000126" : portalBbsTitle = "버그게시판"; break;
			case "BBSMSTR_000000000127" : portalBbsTitle = "요청게시판"; break;
			default : portalBbsTitle = "제목";
		}
		$("#portalBbsTitle").text(portalBbsTitle);
	});
</script>





