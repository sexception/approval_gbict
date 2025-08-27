<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu02" />

<link rel="stylesheet" type="text/css" href="<c:url value='/css/edocument_new.css'/>">
<script type="text/javascript" src="<c:url value='/js/hwpApi.js'/>"></script>
<script type="text/javascript" src="<c:url value='/js/jquery.blockUI.js'/>"></script>


<script type="text/javaScript">
	/* ********************************************************
	 * 초기화
	 ******************************************************** */
	var db_param = "";		// 액션이 있는 파라메터 생성 시 필요한 input name
	var hwp_param = "";		// 액션이 있는 파라메터 생성 시 필요한 hwp 필드 명
	var fnctValue = "";		// 액션이 있는 파라메터 생성 시 필요한 선택된 값
	jQuery(function() {

		// 첨부파일
		var multi_selector = new MultiSelector(document.getElementById('egovComFileList'), 99);
		multi_selector.addElement(document.getElementById('egovComFileUploader'));

	   	// 한글Api 초기화
	   	//InitHwpApi(document.cnsulVO);

	  	//파일 로드
		var importFormPage = "${importFormPage}";
		if( importFormPage == "" ) {
			fncHwpFileOpen("${sanctnHist.HWP_FILE_ID}", "${sanctnHist.HWP_FILE_SN}");
		} else {
			fncHwpFileOpenForm("${sanctnHist.HWP_FILE_ID}", "${sanctnHist.HWP_FILE_SN}");
		}

		// 근거문서 뷰
		fncPopBasisDocListView();
	});
	/* ********************************************************
	 * 높이 재지정 함수
	 ******************************************************** */
	function funLoad() {
		var height = jQuery('#write_Area').height();
		jQuery('#HwpCtrl').height(height);
	}
	/* ********************************************************
	 * 파일 로드 콜백 함수 처리
	 ******************************************************** */
	function callBackHwpFileOpen() {
	}
	/* ********************************************************
	* 결재처리 (결재,반려)
	******************************************************** */
	function fncRegistCnsul(cnsulSttus, url) {
		var form = jQuery('form[name="cnsulVO"]');
		form.attr('action', url);

		var fieldList = vHwpCtrl.GetFieldList();					// 한글문서에 있는 필드리스트 가져온다. 필드명 사이에 unicode number 2가 구분자
		var fields  = fieldList.split(String.fromCharCode(2));		// 필드리스트를 배열로 변환한다.

		for( var i=0; i < fields.length; i++ ) {
			var filedValue = vHwpCtrl.GetFieldText(fields[i]);		// 필드의 값을 가져온다.

			// DB저장을 위한 파라메터 생성
			// 특별한 액션이 있을 경우(fnct의 값이 있을 경우)는 showModalDialogCallback 함수에서 생성해 준다.
			<c:forEach var="item" items="${docFormParamVO }">
				if( "${item.hwpParam }" == fields[i] && "${item.fnct}" == "" ) {

					var obj = form.find('input[name="${item.dbParam }"]');
					if( obj.length == 0 ) {	// 객체가 없을 시 생성
						form.append('<input type="hidden" name="${item.dbParam }" value="'+filedValue+'"/>');
					} else {
						obj.val(filedValue);
					}

				}
			</c:forEach>

		}

		// 한글 문서 Validate
		var msg = "";
		/* <c:forEach var="item" items="${docFormParamVO }">
			var obj = form.find('input[name="${item.dbParam }"]');
			if( "${item.hwpParam }" != "공고내용" && (obj.val() == null || obj.val() == "") ) {
				msg += "${item.hwpParam}"+"이(가) 작성되지 않았습니다.\n";
			}
		</c:forEach> */

		if( msg != "" ) {
			alert(msg);
		} else {
			// 폼양식 한글문서에 반영
			var importFormPage = "${importFormPage}";
			if( importFormPage != "" ) {
				if( fncFormSave() ) {
					// 한글문서 정보 값 셋팅
					var hwpData = vHwpCtrl.GetTextFile("HWP", "");
					jQuery('textarea[name="hwpData"]').text(hwpData);

					form.find('input[name="cnsulSttus"]').val(cnsulSttus);

					var cnsulSj = vHwpCtrl.GetFieldText("제목");
					/* if( cnsulSj == "" ) {
						cnsulSj = "[${result.loginVO.name}] ${result.docFormVO.formSj }";
					} */
					if( cnsulSj != '' ) {
						form.find('input[name="cnsulSj"]').val(cnsulSj);
					}
					reNameAtchFile();
					form.submit();
				};
			} else {
				// 한글문서 정보 값 셋팅
				var hwpData = vHwpCtrl.GetTextFile("HWP", "");
				jQuery('textarea[name="hwpData"]').text(hwpData);

				form.find('input[name="cnsulSttus"]').val(cnsulSttus);

				var cnsulSj = vHwpCtrl.GetFieldText("제목");
				/* if( cnsulSj == "" ) {
					cnsulSj = "[${result.loginVO.name}] ${result.docFormVO.formSj }";
				} */
				if( cnsulSj != '' ) {
					form.find('input[name="cnsulSj"]').val(cnsulSj);
				}
				reNameAtchFile();
				form.submit();
			}
		}
	}
	/* ********************************************************
	* 결재승인 모달 팝업창
	******************************************************** */
	function fncPopApprovalProcessView() {
		var cmd = "${cnsulVO.cmd}";
		var pUrl = "<c:url value='/popup/popApprovalProcessView.do'/>";
		if( cmd == 'P' ) {
			pUrl += '?cmd='+cmd;
		}
		// window.open 함수 시
		//window.open(pUrl, '', 'scrollbars=yes,menubar=no,left=200,top=200,width=550,height=380, resizable=no,toolbar=no,location=no,status=no');
		var retVal;
		var openParam = 'scroll:yes; dialogLeft:200px; dialogTop:200px; dialogWidth:550px; dialogHeight:380px; resizable:no; status:no';
		retVal = window.showModalDialog(pUrl, window, openParam);
		if( retVal != null ) {
			fncPopApprovalProcessViewCallback(retVal);
		}
	}
	/* ********************************************************
	* 결재승인 모달 콜백 함수
	******************************************************** */
	function fncPopApprovalProcessViewCallback(retVal) {
		$.blockUI();

		var form = jQuery('form[name="cnsulVO"]');
		var result = jQuery.parseJSON(retVal);

		// 의견입력 값 설정
		form.find('textarea[name="sanctnHist.returnResn"]').text(result.retrunResn);

		// 문서변경 체크
		if( vHwpCtrl.IsModified() == 1 ) {
			var fileName = form.find('input[name="hwpFileName"]').val();
			var arr = fileName.split(".");
			fileName = arr[0] + "." + (parseInt(arr[1]) + 1) + ".hwp";
			form.find('input[name="hwpFileName"]').val(fileName);
		}

		// 대결자 판단
		var sanctnerId = form.find('input[name="sanctnHist.sanctnerId"]').val();
		// 겸직 판단
		var cts = false;
		<c:forEach var="item" items="${userVO.adbCtsList }">
			if( "${item.ctsEsntlId}" == sanctnerId ) {
				cts = true;
			}
		</c:forEach>

		if( cts ) {
			form.find('input[name="sanctnHist.agentId"]').val(sanctnerId);
		}
		var agentId = form.find('input[name="sanctnHist.agentId"]').val();
		var sanctnOrdr = form.find('input[name="sanctnHist.sanctnOrdr"]').val();
		var offcsText = "";
		var offcsImg = location.protocol + "//" + location.host + '/imageview.do?fileId=${userVO.offcsId}';
		var otherImg = "";
		var cmd = "${cnsulVO.cmd}";
		var approvalNo = "";

		if( sanctnerId == agentId ) {
			form.find('input[name="sanctnHist.confmTy"]').val('A');
		} else {
			if( cmd == "P" ) {
				form.find('input[name="sanctnHist.confmTy"]').val('P');	// 후열
				otherImg = location.protocol + "//" + location.host + ctx + "/images/pohangTp/approval/p.png";
				offcsText = result.PResn;
			} else {
				form.find('input[name="sanctnHist.confmTy"]').val('S');	// 대결
				//offcsText = "[대결]";
				otherImg = location.protocol + "//" + location.host + ctx + "/images/pohangTp/approval/s.png";
			}
		}

		// 서명에 필요한 hwp필드명 검색
		<c:forEach var="item" items="${result.sanctnVO.sanctnerLnList }">
			if( sanctnerId == "${item.sanctnerId}" && sanctnOrdr == "${item.sanctnOrdr}" ) {
				approvalNo = "${item.approvalNo}";
			}
		</c:forEach>

		// 서명
		var tmpFormTyNm = "${result.docFormVO.formSj}";

		if ( tmpFormTyNm == "전표관리") {
			for (var k = 0; k < 10; k++) {
				PutApprove(approvalNo + k, offcsImg, offcsText, otherImg);
			}
		} else if( tmpFormTyNm != "공문발송기안문" ) {
			PutApprove(approvalNo, offcsImg, offcsText, otherImg);
		}
		// 결재일시 삽입
		var now = new Date();
		var nowFormat = now.getFullYear() + "." + ("0" + (now.getMonth() + 1)).slice(-2) + "." + ("0" + now.getDate()).slice(-2);
		vHwpCtrl.PutFieldText(approvalNo + "일시", nowFormat);

		var rcverCnsulId = form.find('input[name="rcverCnsulId"]').val();
		if( rcverCnsulId != "" ) {	// 접수 일때 문서번호 접수 기안 시 접수번호 생성으로 변경

			//var params = form.serialize();
			var params = { cnsulId : rcverCnsulId };
			jQuery.post("<c:url value='/efd/CreateDocNo.do'/>", params, function(data) {
				if( data != "" ) {
					// 문서번호 삽입
					form.find('input[name="docNo"]').val(data.docNo);
					form.find('input[name="docNoYear"]').val(data.docNoYear);
					form.find('input[name="docNoSeq"]').val(data.docNoSeq);
					vHwpCtrl.PutFieldText("문서번호", data.docNo);

					// 결재일시 삽입
					var now = new Date();
					var nowFormat =  now.getFullYear() + "." + ("0" + (now.getMonth() + 1)).slice(-2) + "." + ("0" + now.getDate()).slice(-2);
					vHwpCtrl.PutFieldText("결재일시", nowFormat);

					// 직인 삽입
					if (vHwpCtrl.MoveToField("직인", false, true, false)) {
						var stamp = location.protocol + "//" + location.host + ctx + "/images/pohangTp/approval/gbict_stamp.png";
						vHwpCtrl.InsertPicture(stamp, true, 3, false, false, 0, 15, 15);
						vHwpCtrl.MovePos(3);
					}

					fncRegistCnsul('04', "<c:url value='/efd/approval/ApprovalRegist.do'/>");
				} else {
					fncRegistCnsul('02', "<c:url value='/efd/approval/ApprovalRegist.do'/>");
				}
			});

			/* form.find('input[name="docNo"]').val('접수');
			// 완료 후 처리 함수
			var params = form.serialize();
			jQuery.post("<c:url value='/efd/CreateDocNoNaming.do'/>", params, function(data) {
				if( data != "" ) {
					// 문서번호 삽입
					form.find('input[name="docNo"]').val(data.docNo);
					form.find('input[name="docNoYear"]').val(data.docNoYear);
					form.find('input[name="docNoSeq"]').val(data.docNoSeq);
					vHwpCtrl.PutFieldText("접수번호", data.docNo);

					// 결재일시 삽입
					var now = new Date();
					var nowFormat = "(" + now.getFullYear() + "." + parseInt(now.getMonth()+1) + "." + now.getDate() + ")";
					vHwpCtrl.PutFieldText("결재일시", nowFormat);

					// 직인 삽입
					if (vHwpCtrl.MoveToField("직인", false, true, false)) {
						var stamp = location.protocol + "//" + location.host + "/images/pohangTp/approval/gbict_stamp.png";
						vHwpCtrl.InsertPicture(stamp, true, 1, false, false, 0, 15, 15);
						vHwpCtrl.MovePos(3);
					}

					fncRegistCnsul('04', "<c:url value='/efd/approval/ApprovalRegist.do'/>");
				} else {
					fncRegistCnsul('02', "<c:url value='/efd/approval/ApprovalRegist.do'/>");
				}
			}); */
		} else {
			// 완료 후 처리 함수
			var params = form.serialize();
			jQuery.post("<c:url value='/efd/CreateDocNo.do'/>", params, function(data) {
				if( data != "" ) {
					var IsReceive = true;
					<c:forEach var="history" items="${result.historyList }">
						if( "${history.SANCTN_TY_NM}" == '수신자' ) {
							IsReceive = false;
						}
 					</c:forEach>

 					if( IsReceive ) {
						// 문서번호 삽입
						form.find('input[name="docNo"]').val(data.docNo);
						form.find('input[name="docNoYear"]').val(data.docNoYear);
						form.find('input[name="docNoSeq"]').val(data.docNoSeq);
						vHwpCtrl.PutFieldText("문서번호", data.docNo);
 					}

					// 결재일시 삽입
					var now = new Date();
					var nowFormat = now.getFullYear() + "." + ("0" + (now.getMonth() + 1)).slice(-2) + "." + ("0" + now.getDate()).slice(-2);
					vHwpCtrl.PutFieldText("결재일시", nowFormat);

					// 증명서에 사용하는 년도, 월, 일
					vHwpCtrl.PutFieldText("년도", now.getFullYear());
					vHwpCtrl.PutFieldText("월", ("0" + (now.getMonth() + 1)).slice(-2));
					vHwpCtrl.PutFieldText("일", ("0" + now.getDate()).slice(-2));

					// 전결일시 삽입
					var nowFormat2 = ("0" + (now.getMonth() + 1)).slice(-2) + "/" + ("0" + now.getDate()).slice(-2) + ' (전결)';
					vHwpCtrl.PutFieldText(approvalNo + "전결", nowFormat2);

					// 직인 삽입
					if (vHwpCtrl.MoveToField("직인", false, true, false)) {
						var stamp = location.protocol + "//" + location.host + ctx + "/images/pohangTp/approval/gbict_stamp.png";
						vHwpCtrl.InsertPicture(stamp, true, 3, false, false, 0, 15, 15);
						vHwpCtrl.MovePos(3);
					}

					fncRegistCnsul('04', "<c:url value='/efd/approval/ApprovalRegist.do'/>");
				} else {
					fncRegistCnsul('02', "<c:url value='/efd/approval/ApprovalRegist.do'/>");
				}
			});
		}

	}

	/* ********************************************************
	* 결재반려 모달 팝업창
	******************************************************** */
	function fncPopRejectProcessView() {
		// window.open 함수 시
		//window.open("<c:url value='/popup/popRejectProcessView.do'/>", '', 'scrollbars=yes,menubar=no,left=200,top=200,width=550,height=380, resizable=no,toolbar=no,location=no,status=no');
		var retVal;
		var openParam = 'scroll:yes; dialogLeft:200px; dialogTop:200px; dialogWidth:550px; dialogHeight:380px; resizable:no; status:no';
		retVal = window.showModalDialog("<c:url value='/popup/popRejectProcessView.do'/>", window, openParam);
		if( retVal != null ) {
			fncPopRejectProcessViewCallback(retVal);
		}
	}
	/* ********************************************************
	* 결재반려 모달 콜백 함수
	******************************************************** */
	function fncPopRejectProcessViewCallback(retVal) {
		var form = jQuery('form[name="cnsulVO"]');
		var result = jQuery.parseJSON(retVal);

		// 의견입력 값 설정
		form.find('textarea[name="sanctnHist.returnResn"]').text(result.retrunResn);

		// 문서변경 체크
		if( vHwpCtrl.IsModified() == 1 ) {
			var fileName = form.find('input[name="hwpFileName"]').val();
			var arr = fileName.split(".");
			fileName = arr[0] + "." + (parseInt(arr[1]) + 1)
			form.find('input[name="hwpFileName"]').val(fileName);
		}

		form.find('input[name="sanctnHist.confmTy"]').val('R');

		// 대결자 판단
		var sanctnerId = form.find('input[name="sanctnHist.sanctnerId"]').val();
		// 겸직 판단
		var cts = false;
		<c:forEach var="item" items="${userVO.adbCtsList }">
			if( "${item.ctsEsntlId}" == sanctnerId ) {
				cts = true;
			}
		</c:forEach>

		if( cts ) {
			form.find('input[name="sanctnHist.agentId"]').val(sanctnerId);
		}
		var sanctnOrdr = form.find('input[name="sanctnHist.sanctnOrdr"]').val();
		var offcsText = "";
		var offcsImg = location.protocol + "//" + location.host + '/imageview.do?fileId=${userVO.offcsId}';
		var otherImg = "";
		var cmd = "${cnsulVO.cmd}";

		// 서명
		//PutApprove(sanctnOrdr + sanctnerId, offcsImg, offcsText, otherImg);

		fncRegistCnsul('03', "<c:url value='/efd/approval/ApprovalRegist.do'/>");
	}
	/* ********************************************************
	 * 목록 처리
	 ******************************************************** */
	function fncList(){
		document.frmList.action = "<c:url value='/efd/approval/WaitingList.do'/>";
		document.frmList.docFormId.value = '';
	   	document.frmList.submit();
	}
	/* ********************************************************
	* 결재이력 모달 팝업창
	******************************************************** */
	function fncPopApprovalHistory(cnsulId) {
		var pUrl = "<c:url value='/popup/popApprovalHistory.do'/>";
		pUrl += "?cnsulId=" + cnsulId ;
		window.open(pUrl, '', 'scrollbars=yes,menubar=no,left=200,top=200,width=700,height=380, resizable=no,toolbar=no,location=no,status=no');
	}
	/* ********************************************************
	 * 근거문서 처리
	 ******************************************************** */
	function fncPopBasisDocList() {
		var frm = jQuery('form[name="cnsulVO"]');
		var basisDoc = frm.find('input[name="basisDoc"]').val();
		var applcntId = frm.find('input[name="applcntId"]').val();
		var pUrl = "?applcntId=" + applcntId;
		if( basisDoc != "" ) {
			pUrl += '&basisDoc='+basisDoc;
		}
		// window.open 함수 시
		//window.open("<c:url value='/popup/popBasisDocList.do'/>" + pUrl, 'basisDocList', ' scrollbars=yes,menubar=no,left=200,top=200,width=800,height=600, resizable=no,toolbar=no,location=no,status=no');
		var retVal;
		var openParam = 'scroll:yes; dialogLeft:200px; dialogTop:200px; dialogWidth:800px; dialogHeight:600px; resizable:no; status:no';
		retVal = window.showModalDialog("<c:url value='/popup/popBasisDocList.do'/>" + pUrl, window, openParam);
		if( retVal != null ) {
			fncPopBasisDocListCallback(retVal);
		}
	}
	/* ********************************************************
	 * 근거문서 콜백 함수
	 ******************************************************** */
	function fncPopBasisDocListCallback(retVal) {
		var frm = jQuery('form[name="cnsulVO"]');
		var result = jQuery.parseJSON(retVal);
		var basisDoc = result.returnBasisDoc;
		frm.find('input[name="basisDoc"]').val(basisDoc);

		fncPopBasisDocListView();
	}
	/* ********************************************************
	 * 근거문서 뷰 함수
	 ******************************************************** */
	 function fncPopBasisDocListView() {
		var frm = jQuery('form[name="cnsulVO"]');
		var basisDoc = frm.find('input[name="basisDoc"]').val();
		if( basisDoc != '' ) {
			jQuery('#TdBasisDoc').empty();

			var pUrl = "<c:url value='/efd/draft/SelectBasisDocAndPreList.do'/>";
			var param = frm.serialize();
			jQuery.post(pUrl, param, function(data){
				for( var i = 0; i < data.length; i++ ) {
					var gubun = data[i].cnsulId.substring(0, 1);
					if( gubun == 'C' ) {
						var dom = '<tr><td><a href="#" onclick="fncOpDetail(\'' + data[i].cnsulId + '\')">' + data[i].docNo + '(' + data[i].docNoYear + ')'
								+ '</a></td></tr>';
					} else {
						var dom = '<tr><td><a href="#" onclick="fncPreDetail(\'' + data[i].cnsulId + '\')" >' + data[i].docNo + '(' + data[i].docNoYear + ')'
								+ '</a></td></tr>';
					}
					jQuery('#TdBasisDoc').append(dom);
				}
			});
		}
	}
	/* ********************************************************
	 * 근거문서 이전데이터 뷰 처리(팝업)
	 ******************************************************** */
	function fncPreDetail(id){
		var pUrl = "<c:url value='/efd/pre/PreApprovalView.do'/>";
		if (id != null) {
			pUrl += '?documentId=' + id;
		}
		window.open(pUrl, '', 'scrollbars=yes,menubar=no,left=200,top=200,width=800,height=800, resizable=no,toolbar=no,location=no,status=no');
	}
	/* ********************************************************
	 * 근거문서 OP 뷰 처리(팝업)
	 ******************************************************** */
	function fncOpDetail(id){
		var pUrl = "<c:url value='/popup/popDocumentView.do'/>";
		if (id != null) {
			pUrl += '?cnsulId=' + id;
		}
		window.open(pUrl, '', 'scrollbars=yes,menubar=no,left=200,top=200,width=1000,height=800, resizable=no,toolbar=no,location=no,status=no');
	}
	/* ********************************************************
	 * 첨부파일 추가
	 ******************************************************** */
	function addAtchFile() {
		var template = "<tr>";
		template += "<th>첨부파일</th>";
		template += "		<td>";
		template += "	<div class=\"inline\">";
		template += "			<input name=\"\" class=\"inputFile width300 atchFile\" type=\"file\">";
		template += "			<button type=\"button\" class=\"btn fileplus\" onclick=\"deleteAtchFile(this)\">삭제</button>";
		template += "	</div>";
		template += "		</td>";
		template += "</tr>";
		$("#atchFile").after(template);
	}
</script>

<!-- 필드 컨트롤이 눌렸을 때 필드의 영역을 화면 좌표계로 알려준다. -->
<script language="JScript" for="HwpCtrl" event="NotifyMessage(msg, wparam, lparam)" >
	if( msg == "FieldClickHereClicked" ) {
		var fieldNm = GetCurFieldName();		//커서가 있는 위치의 필드명을 가져온다.
		// 필드별 이벤트 설정
		<c:forEach var="item" items="${docFormParamVO }">
			if( "${item.fnct}" != "" && "${item.hwpParam }" == fieldNm ) {		// 함수명이 있고 한글 필드값과 한글파라메티값이 같은 경우
				db_param = "${item.dbParam}";
				hwp_param = "${item.hwpParam}";
				fnctValue = jQuery('input[name="${item.dbParam}"]').val();
				if( ${fn:contains(item.fnct, "?")} ) {
					window.showModalDialog("${item.fnct}&v="+fnctValue, window, "dialogWidth:275px; dialogHeight:192px; dialogTop=200px; dialogLeft:200px;");
				} else {
					window.showModalDialog("${item.fnct}?v="+fnctValue, window, "dialogWidth:275px; dialogHeight:192px; dialogTop=200px; dialogLeft:200px;");
				}
			}
		</c:forEach>
	}
</script>
<script type="text/javaScript">
	/* ********************************************************
	* 한글 컨트롤의 모달 콜백 함수
	******************************************************** */
	function showModalDialogCallback(retVal) {
		var form = jQuery('form[name="cnsulVO"]');
		var result = jQuery.parseJSON(retVal);
		var dbValue = "";
		var hwpValue = "";
		for( i=0; i < result.length; i++ ) {
			dbValue += result[i].dbValue;
			hwpValue += result[i].hwpValue;
			if( result.length > i+1 ) {
				dbValue += ",";
				hwpValue += ",";
			}
		}

		var obj = form.find('input[name="'+db_param+'"]');
		if( obj.length == 0 ) {	// 객체가 없을 시 생성
			form.append('<input type="hidden" name="'+db_param+'" value="'+dbValue+'" />');
		} else {
			obj.val(dbValue);
		}

		// 한글 문서에 내용 삽입
		vHwpCtrl.PutFieldText(hwp_param, hwpValue);
	}
</script>
<form name="frmList" action="<c:url value='/efd/approval/WaitingList.do'/>" method="get">
	<!-- 목록 파라메터 -->
	<input type="hidden" name="pageUnit" value="${cnsulVO.pageUnit }" />
	<input type="hidden" name="pageIndex" value="${cnsulVO.pageIndex }" />
	<input type="hidden" name="searchCondition" value="${cnsulVO.searchCondition }" />
	<input type="hidden" name="searchKeyword" value="${cnsulVO.searchKeyword }" />
	<input type="hidden" name="docFormId" value="${cnsulVO.docFormId }"/>
	<input type="hidden" name="cnsulSttus" value="${cnsulVO.cnsulSttus }"/>
	<input type="hidden" name="sanctnerLnVO.sanctnTy" value="${cnsulVO.sanctnerLnVO.sanctnTy }"/>
</form>
<!-- 컨텐츠영역 -->
<form name="cnsulVO" method="post" enctype="multipart/form-data">
	<input type="hidden" name="docNoSeq"/>
	<input type="hidden" name="docNoYear"/>
	<input type="hidden" name="docNo"/>
	<input type="hidden" name="basisDoc" value="${result.basisDoc }"/>
	<input type="hidden" name="cnsulSj" value="${result.cnsulSj }"/>
	<input type="hidden" name="cnsulId" value="${result.cnsulId }"/>
	<input type="hidden" name="rcverCnsulId" value="${result.rcverCnsulId }"/>
	<input type="hidden" name="sanctnId" value="${result.sanctnId }"/>
	<input type="hidden" name="applcntId" value="${result.applcntId }"/>
	<input type="hidden" name="docFormId" value="${result.docFormId }"/>
	<input type="hidden" name="knwldgCnrsAt" value="${result.knwldgCnrsAt }"/>
	<input type="hidden" name="localfundVO.approKey" value="${approKey}"/>
	<input type="hidden" name="sanctnHist.histOrdr" value="1"/>	<!-- 최초등록 시 1, 재기안 시 1씩 증가 -->
	<textarea name="sanctnHist.returnResn" style="display: none;"></textarea>
	<input type="hidden" name="cnsulSttus" />
	<input type="hidden" name="sanctnerLnVO.sanctnTy" value="${cnsulVO.sanctnerLnVO.sanctnTy }"/>
	<!-- 변경 여부 (버전관리용) -->
	<input type="hidden" name="hwpFileName" value="${sanctnHist.ORIGNL_FILE_NM}"/>
	<!-- 결재이력 데이터 -->
	<input type="hidden" name="sanctnHist.sanctnHistId" value="${cnsulVO.sanctnHist.sanctnHistId }"/>
	<input type="hidden" name="sanctnHist.sanctnerId" value="${cnsulVO.sanctnHist.sanctnerId }"/>
	<input type="hidden" name="sanctnHist.sanctnOrdr" value="${cnsulVO.sanctnHist.sanctnOrdr }"/>
	<input type="hidden" name="sanctnHist.agentId" value="${userVO.uniqId }"/>
	<input type="hidden" name="sanctnHist.confmTy" />
	<input type="hidden" name="sanctnHist.hwpFileId" value="${sanctnHist.HWP_FILE_ID}"/>
	<input type="hidden" name="sanctnHist.hwpFileSn" value="${sanctnHist.HWP_FILE_SN}"/>
	<textarea name="hwpData" style="display: none;"></textarea>
	<!-- 결재이력 상세 데이터 -->
	<c:forEach var="hist" items="${sanctnHist }">
		<c:forEach var="item" items="${docFormParamVO }">
			<c:if test="${hist.key eq item.dbParam }">
				<input type="hidden" name="${hist.key}" value="${hist.value}" />
			</c:if>
		</c:forEach>
	</c:forEach>

<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>${result.cnsulSttusNm }(${result.docFormVO.formSj })</h2>
		<div class="rbtn "></div>
	</div>
	<div class="topbtngroup">
		<div class="fl">
			<button type="button" class="btn_search width50 bgcolor13" onClick="fncList();">목록</button>
			<button type="button" class="btn_search width80 bgcolor13" onClick="fncPopApprovalHistory('${result.cnsulId}');">결재이력</button>
		</div>
		<div class="fr">
			<button type="button" class="btn_search width50 bgcolor13" onClick="fncPopApprovalProcessView();">승인</button>
			<button type="button" class="btn_search width50 bgcolor13" onClick="fncPopRejectProcessView();">반려</button>
		</div>
	</div>
	<div class="subcontents">
		<!-- 작성문서정보 -->
		<div class="write_Area fr" id="write_Area">
			<c:if test="${empty importFormPage }">
				<!-- <OBJECT id="HwpCtrl" style="LEFT: 0px TOP: 0px" height="1000" width="90%" classid="CLSID:BD9C32DE-3155-4691-8972-097D53B10052">
				</OBJECT> -->
			</c:if>
			<c:if test="${not empty importFormPage }">
				<c:import url="/sec/rnc/EgovPageLink.do?link=${importFormPage }" />
				<!-- <OBJECT id="HwpCtrl" style="LEFT: 0px TOP: 0px" height="0" width="0" classid="CLSID:BD9C32DE-3155-4691-8972-097D53B10052">
				</OBJECT> -->
			</c:if>
		</div>
		<!-- 작성문서정보 -->
		<!-- 우측 메뉴 -->
		<div class="sidegroup">
			<div class="fileview" >
				<div class="boxtitle" style="border-top:none;">
					<h3>첨부파일</h3>
				</div>
				<div class="fileview_list">
					<table class="tablewrite line_border">
						<colgroup>
							<col class="widthauto">
						</colgroup>
						<tbody>
							<tr>
								<td style="line-height:30px;">
									<input name="" id="egovComFileUploader" class="inputFile width250 atchFile" type="file">
									<div id="egovComFileList"></div>
								</td>
							</tr>
							<!-- 첨부파일 여러개일 경우 tr태그 반복 -->
							<c:import url="/pohangTP/inc/selectFileInfsForUpdate.do" charEncoding="utf-8">
								<c:param name="param_atchFileId" value="${result.atchFileId}" />
								<c:param name="param_noTitle" value="Y" />
							</c:import>
							<c:if test="${empty result.atchFileId}">
						  		<input name="atchFileAt" type="hidden" value="N">
						  	</c:if>

						  	<c:if test="${not empty result.atchFileId}">
						  		<input name="atchFileAt" type="hidden" value="Y">
						  	</c:if>
						  	<input type="hidden" name="returnUrl" value="<c:url value='/efd/approval/WaitingView.do?cmd=${cnsulVO.cmd}&cnsulId=${result.cnsulId }&sanctnHist.sanctnHistId=${cnsulVO.sanctnHist.sanctnHistId }&sanctnHist.sanctnerId=${cnsulVO.sanctnHist.sanctnerId }&sanctnHist.sanctnOrdr=${cnsulVO.sanctnHist.sanctnOrdr }'/>" >
						</tbody>
					</table>
				</div>
			</div>
			<div class="selectdocument">
			<div class="boxtitle" >
				<h3>근거문서</h3>
			</div>
				<div class="selectdocument_list">
				<table class="tablewrite" style="border-top:none; border-bottom:none; ">
					<colgroup>
						<col class="widthauto">
					</colgroup>
					<tbody id="TdBasisDoc">
					</tbody>
				</table>
				</div>
			</div>
			<!-- 결재이력 -->
			<div class="signlist">
				<div class="boxtitle" style="border-top:1px solid #ccc;">
					<h3>결재이력</h3>
				</div>
				<table class="tablelist" >
					<colgroup>
						<col width="52px">
						<col width="70px">
						<col width="100px">
						<col>
					</colgroup>
					<thead>
						<tr>
							<th style="border-top:none;border-bottom:1px solid #ccc;">구분</th>
							<th style="border-top:none;border-bottom:1px solid #ccc;">성명</th>
							<th style="border-top:none;border-bottom:1px solid #ccc;" class="alignC">상태</th>
							<th style="border-top:none;border-bottom:1px solid #ccc;">결재일</th>
						</tr>
					</thead>
				</table>
				<div class="signlistgroup">
					<table class="tablelist" >
						<colgroup>
							<col width="52px">
							<col width="70px">
							<col width="100px">
							<col>
						</colgroup>
						<tbody>
							<c:forEach var="history" items="${result.historyList }">
								<tr>
									<td>${history.SANCTN_TY_NM }</td>
									<td>${history.USER_NM }</td>
<%-- 									/${history.ORGNZT_NM } --%>
									<td>
										${history.CONFM_TY_NM }
										<c:if test="${history.CONFM_TY_NM eq '대결' or history.CONFM_TY_NM eq '후열' }">
											${history.AGENT_USER_NM }
										</c:if>
									</td>
									<td>
										<c:if test="${not empty history.CONFM_TY_NM }">
											<fmt:parseDate var="dateString" value="${history.SANCTN_DT }" pattern="yyyy-MM-dd HH:mm:ss.0"/>
											<fmt:formatDate value="${dateString }" pattern="yy.MM.dd"/>
										</c:if>
									</td>
								</tr>
							</c:forEach>
						</tbody>
					</table>
				</div>
			</div>
		</div>
		<!-- 우측 메뉴 -->
	</div>
</div>
</form>
<!-- //컨텐츠영역 -->

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />
