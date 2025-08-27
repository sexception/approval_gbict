<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu05" />

<script type="text/javascript">
	function fn_egov_go_Modify() {
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstModify.do'/>"
		document.subForm.submit();
	}

	function fn_egov_go_list() {
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstList.do'/>"
		document.subForm.submit();
	}

	function fn_egov_go_update() {
		document.subForm.action = "<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstUpdate.do'/>"
		document.subForm.submit();
	}
</script>

<!-- 컨텐츠영역 -->
<div class="contents_wrap">
  <div class="subtitle">
    <div class="lbtn"></div>
    <h2>사업계획서 수정</h2>
    <div class="rbtn"></div>
  </div>
  <form name="subForm" method="post"></form>
  <div class="topbtngroup">
    <div class="fl">
      <button type="button" class="btn" onClick="javascript:fn_egov_go_list();">취소</button>
    </div>
    <div class="fr">
      <button type="button" class="btn" onClick="javascript:fn_egov_go_Modify();">이전</button>
      <button type="button" class="btn" onClick="javascript:fn_egov_go_update();">수정</button>
    </div>
  </div>
  <div class="subcontents top110 calc160">
    <ul class="tabmenu">
      <li><a href="<c:url value='/pohangTP/TbSdrs/taskReqst/taskReqstModify.do'/>">과제 정보</a></li>
      <li class="actived"><a href="#">사업계획서</a></li>
    </ul>
    <div class="tabmenuline"></div>
    <div class="space20"></div>
    <table class="tableview">
      <colgroup>
      <col class="width150">
      <col>
      <col class="width150">
      <col>
      </colgroup>
      <tbody>
        <tr>
          <th>연도</th>
          <td>2016년도</td>
          <th>지원기관</th>
          <td>미래부</td>
        </tr>
        <tr>
          <th>사업명</th>
          <td colspan="3">청년 일자리 창출 사업</td>
        </tr>
        <tr>
          <th>과제명</th>
          <td colspan="3">일자리 맞춤형 사업</td>
        </tr>
      </tbody>
    </table>
    <div class="space40"></div>
    <h3 class="subtitle2"><i class="fa fa-th-large" aria-hidden="true"></i>사업목표</h3>
    <table class="tablewrite">
      <colgroup>
      <col>
      </colgroup>
      <tbody>
        <tr>
          <td><textarea class="textArea width100p height100"></textarea></td>
        </tr>
      </tbody>
    </table>
    <div class="space40"></div>
    <h3 class="subtitle2 fl"><i class="fa fa-th-large" aria-hidden="true"></i>비전과 전략</h3>
    <table class="tablewrite">
      <colgroup>
      <col>
      </colgroup>
      <tbody>
        <tr>
          <td><textarea class="textArea width100p height100"></textarea></td>
        </tr>
      </tbody>
    </table>
    <div class="space40"></div>
    <h3 class="subtitle2 fl"><i class="fa fa-th-large" aria-hidden="true"></i>추진 전략</h3>
    <table class="tablewrite">
      <colgroup>
      <col>
      </colgroup>
      <tbody>
        <tr>
          <td><textarea class="textArea width100p height100"></textarea></td>
        </tr>
      </tbody>
    </table>
    <div class="space40"></div>
    <h3 class="subtitle2 fl"><i class="fa fa-th-large" aria-hidden="true"></i>추진 체계</h3>
    <table class="tablewrite">
      <colgroup>
      <col>
      </colgroup>
      <tbody>
        <tr>
          <td><textarea class="textArea width100p height100"></textarea></td>
        </tr>
      </tbody>
    </table>
    <div class="space40"></div>
    <h3 class="subtitle2 fl"><i class="fa fa-th-large" aria-hidden="true"></i>기대효과</h3>
    <table class="tablewrite">
      <colgroup>
      <col>
      </colgroup>
      <tbody>
        <tr>
          <td><textarea class="textArea width100p height100"></textarea></td>
        </tr>
      </tbody>
    </table>
    <div class="space40"></div>
    <h3 class="subtitle2 fl"><i class="fa fa-th-large" aria-hidden="true"></i>사업계획서 관리</h3>
    <div class="fr topbtn">
      <button type="button" onClick="location.href='#'" class="btn">사업계획서 추가</button>
    </div>
    <table class="tablewriteline">
      <colgroup>
      <col class="width80">
      <col class="width300">
      <col class="width300">
      <col class="width200">
      <col class="width80">
      </colgroup>
      <thead>
        <tr>
          <th>버전</th>
          <th>문서제목</th>
          <th>파일첨부</th>
          <th>비고</th>
          <th>삭제</th>
        </tr>
      </thead>
      <tbody>
        <tr>
          <td><input type="text" class="inputText width100p"></td>
          <td><input type="text" class="inputText width100p"></td>
          <td><input class="inputFile width100p" type="file"></td>
          <td><input type="text" class="inputText width100p"></td>
          <td><button type="button" class="btn">삭제</button></td>
        </tr>
      </tbody>
    </table>
  </div>
  <div class="bottombtngroup">
    <div class="fl">
      <button type="button" class="btn" onClick="javascript:fn_egov_go_list();">취소</button>
    </div>
    <div class="fr">
     <button type="button" class="btn" onClick="javascript:fn_egov_go_Modify();">이전</button>
       <button type="button" class="btn" onClick="javascript:fn_egov_go_update();">수정</button>
    </div>
  </div>
</div>
<!-- //컨텐츠영역 -->

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />
