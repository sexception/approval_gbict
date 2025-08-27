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

<script type="text/javaScript">
	/* ********************************************************
	 * 초기화
	 ******************************************************** */
	var db_param = "";		// 액션이 있는 파라메터 생성 시 필요한 input name
	var hwp_param = "";		// 액션이 있는 파라메터 생성 시 필요한 hwp 필드 명
	var fnctValue = "";		// 액션이 있는 파라메터 생성 시 필요한 선택된 값
	jQuery(function() {
	   	// 한글Api 초기화
	   	//InitHwpApi(document.cnsulVO);

	  	// 편집 불가 상태로 파일 로드
		var importFormPage = "${importFormPage}";
		if( importFormPage == "" ) {
			fncHwpFileOpenReadOnly("${sanctnHist.HWP_FILE_ID}", "${sanctnHist.HWP_FILE_SN}");
		} else {
			fncHwpFileOpenReadOnlyForm("${sanctnHist.HWP_FILE_ID}", "${sanctnHist.HWP_FILE_SN}");
		}

		// 근거문서 뷰
		fncPopBasisDocListView();
	});
	/* ********************************************************
	 * 파일 로드 콜백 함수 처리
	 ******************************************************** */
	function callBackHwpFileOpen() {

	}
	/* ********************************************************
	 * 목록 처리
	 ******************************************************** */
	function fncList(){
		document.frmList.action = "<c:url value='/efd/document/DocumentMasterList.do'/>";
		document.frmList.docFormId.value = '';
		document.frmList.submit();
	}
	/* ********************************************************
	* 결재이력 모달 팝업창
	******************************************************** */
	function fncPopApprovalHistory(cnsulId) {
		var pUrl = "<c:url value='/popup/popApprovalHistory.do'/>";
		pUrl += "?cnsulId=" + cnsulId;
		window.open(pUrl, '', 'scrollbars=yes,menubar=no,left=200,top=200,width=700,height=380, resizable=no,toolbar=no,location=no,status=no');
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
	function fncHwpMofi(obj) {
		vHwpCtrl.EditMode = 1;
		jQuery(obj).attr('onclick', 'fncHwpMofiSave()');
		jQuery(obj).html('수정저장');

		alert("최종 결재 완료된 문서만 수정이 가능합니다.");
		alert("결재일자는 한글 문서도 동일하게 수정해야 적용됩니다.\n참고바랍니다.");
		//첨부파일 수정 가능 모드 변경
		$('#fileTbody').empty();

		var modifyDom = '';
		modifyDom += '<tr>';
		modifyDom += '	<td colspan="2">';
		modifyDom += '		<form name="cnsulFileVO" method="post" enctype="multipart/form-data">';
		modifyDom += '			<input type="hidden" name="returnUrl" value="/efd/document/DocumentMasterView.do"/>';
		modifyDom += '			<input type="hidden" name="cnsulId" value="${result.cnsulId }"/>';
		modifyDom += '			<input type="hidden" name="cnsulSj" value=""/>';
		modifyDom += '			<div class="inline egovComFileList_file_title">';
		modifyDom += '				<input name="" id="egovComFileUploader" class="inputFile width250 atchFile" type="file">';
		modifyDom += '			</div>';
		if("${result.atchFileId}" == ""){
			modifyDom += '		<input type="hidden" name="atchFileAt" value="N">';
		}else {
			modifyDom += '		<input type="hidden" name="atchFileAt" value="Y">';
		}
		modifyDom += '			<div id="egovComFileList" class="egovComFileList_file_area"></div>';
		modifyDom += '		</form>';
		modifyDom += '	</td>';
		modifyDom += '</tr>';

		$('#fileTbody').append(modifyDom);

		var param = {
			"param_atchFileId" : "${result.atchFileId}",
			"param_sp" : "Y"
		};

		// 결재 일자 input으로 수정
		$('#sanctnHistTable').find('tbody tr').each(function(index, obj) {
			var $tr = $(obj);
			var $td = $tr.find('td').eq(3);
			var sanctnDt = $td.text().trim();
			$td.empty();

			var dateDom = '';
			dateDom += '<a href="#">';
			dateDom += '<input class="inputText width100 datepic" type="text" name="sanctnDt" value="' + sanctnDt + '" readonly="">';
			dateDom += '<i class="fa fa-calendar-o calendar" aria-hidden="true"></i>';
			dateDom += '</a>';

			$td.append(dateDom);

			$(".datepic").datepicker({
				changeMonth: true, // 월을 바꿀수 있는 셀렉트 박스를 표시한다.
				changeYear: true, // 년을 바꿀 수 있는 셀렉트 박스를 표시한다.
				nextText: '다음 달', // next 아이콘의 툴팁.
				prevText: '이전 달', // prev 아이콘의 툴팁.
				numberOfMonths: [1,1], // 한번에 얼마나 많은 월을 표시할것인가.
				yearRange: '-20:+10', // 년도  셀렉트박스에서 현재년도에서 이전, 이후로 얼마의 범위를 표시
				defaultDate: $(this).val(),
				dateFormat: "y.mm.dd", // 텍스트 필드에 입력되는 날짜 형식.
				showMonthAfterYear: true , // 월, 년순의 셀렉트 박스를 년,월 순으로 바꿔준다.
				showButtonPanel: true,
				closeText: '닫기',
				dayNamesMin: ['일', '월', '화', '수', '목', '금', '토'], // 요일
				monthNames : ['1월', '2월', '3월', '4월', '5월', '6월', '7월', '8월', '9월', '10월', '11월', '12월'],
				monthNamesShort: ['1월','2월','3월','4월','5월','6월','7월','8월','9월','10월','11월','12월']
			});
		});

		// 파일 수정모드
		$('#egovComFileList').load("/pohangTP/inc/selectFileInfsForUpdate.do", param, function(){
			// 첨부파일
			var multi_selector = new MultiSelector(document.getElementById('egovComFileList'), 99);
			multi_selector.addElement(document.getElementById('egovComFileUploader'));
		});
	}
	function fncHwpMofiSave() {
		// 첨부파일 수정
		var hwpData = vHwpCtrl.GetTextFile("HWP", "");
		jQuery('textarea[name="modiData"]').text(hwpData);
		var params = jQuery('form[name="frmModiHwp"]').serialize();

		$.post('<c:url value="/efd/ModiHwp.do" />', params, function(data) {
			if( data ) {
				var cnsulFileForm = $('form[name="cnsulFileVO"]');
				var cnsulForm = $('form[name="cnsulVO"]');

				var inputCnsulSj = cnsulForm.find('input[name="cnsulSj"]').val();

				var cnsulSj = vHwpCtrl.GetFieldText("제목").trim();

				var formSj = "${result.docFormVO.formSj}";

				if(formSj == "국내출장품의서"){
					// 출장 품의서

					// 문서 결재일 수정 일 경우
					// ########################### 결재일 변경 시작 #####################################
// 					var sanctnCnt = "${fn:length(result.historyList)}";
// 					if(sanctnCnt > 0){
// 						//수신자 포함 전체
// 						var sanctnArray = Array();
// 						<c:forEach var="item" items="${result.historyList}" varStatus="status">
// 							sanctnArray.push({
// 								SANCTN_TY_NM 		: '${item.SANCTN_TY_NM }',
// 								SANCTNER_ID 	: '${item.SANCTNER_ID }',
// 								USER_NM 	: '${item.USER_NM }',
// 								SANCTN_ORDR 	: '${item.SANCTN_ORDR }',
// 								SANCTN_DT 	: '${item.SANCTN_DT }'
// 							});
// 						</c:forEach>

// 						var sanctnIndex = 0;
// 						sanctnArray.forEach(function (item, index){
// 							if(item.SANCTN_TY_NM == "기안자"){
// 								cnsulFileForm.append('<input type="hidden" name="sanctnId" value="${result.sanctnId}">');
// 								cnsulFileForm.append('<input type="hidden" name="applcntId" value="${result.applcntId}">');
// 								cnsulFileForm.append('<input type="hidden" name="reqstDt" value="' + vHwpCtrl.GetFieldText("기안자일시") + '">');
// 							}else if (item.SANCTN_TY_NM == "결재자"){
// 								cnsulFileForm.append('<input type="hidden" name="sanctnHistList[' + sanctnIndex + '].sanctnerId" value="' + item.SANCTNER_ID + '">');
// 								cnsulFileForm.append('<input type="hidden" name="sanctnHistList[' + sanctnIndex + '].sanctnDt" value="' + vHwpCtrl.GetFieldText("결재자" + (sanctnIndex+1) + "일시") + '">');
// 								sanctnIndex++;
// 							}
// 						});
// 					}
					// ########################### 결재일 변경 종료 #####################################

					// ########################### 지정된 필드 변경 시작 #####################################
					var budgetTy = vHwpCtrl.GetFieldText("사용예산1");
					cnsulFileForm.append('<input type="hidden" name="dtCnsul.budgetTy" value="' + budgetTy + '">');
					var budgetCn = vHwpCtrl.GetFieldText("사용예산2");
					cnsulFileForm.append('<input type="hidden" name="dtCnsul.budgetCn" value="' + budgetCn + '">');
					var route = vHwpCtrl.GetFieldText("내용");
					cnsulFileForm.append('<input type="hidden" name="dtCnsul.route" value="' + route + '">');
					var reportCn = vHwpCtrl.GetFieldText("산정내역");
					cnsulFileForm.append('<input type="hidden" name="dtCnsul.reportCn" value="' + reportCn + '">');
					var participantCn = vHwpCtrl.GetFieldText("참석자");
					cnsulFileForm.append('<input type="hidden" name="dtCnsul.participantCn" value="' + participantCn + '">');
					var dateCn = vHwpCtrl.GetFieldText("일시");
					cnsulFileForm.append('<input type="hidden" name="dtCnsul.dateCn" value="' + dateCn + '">');
					var locationCn = vHwpCtrl.GetFieldText("장소");
					cnsulFileForm.append('<input type="hidden" name="dtCnsul.locationCn" value="' + locationCn + '">');

					// ########################### 지정된 필드 변경 종료 #####################################

					// ########################### 지급내역 변경 시작 #####################################
					// 해당 표로 이동
					vHwpCtrl.MoveToField('지급내역', true, true, false);

					// 검색 시작
					vHwpCtrl.InitScan(0, 4);
					var TextSet = vHwpCtrl.CreateSet("GetText");
					var ret = vHwpCtrl.GetTextBySet(TextSet);

					// ret = 5 제어문자 끝
					var cycle = 0;
					var i = 0;
					while(ret != 5) {
						var text = TextSet.Item("Text").trim().replace(/(?:\r\n|\r|\n)/g, '');

						switch(cycle) {
							case 0: //이름
								cnsulFileForm.append('<input type="hidden" name="dtCnsul.dtCnsulDetailList['+i+'].userNm" value="' + text + '">');
							break;
							case 1: //교통비
								cnsulFileForm.append('<input type="hidden" name="dtCnsul.dtCnsulDetailList['+i+'].transCost" value="' + text + '">');
							break;
							case 2: //일비
								cnsulFileForm.append('<input type="hidden" name="dtCnsul.dtCnsulDetailList['+i+'].dayCost" value="' + text + '">');
							break;
							case 3: //숙박비
								cnsulFileForm.append('<input type="hidden" name="dtCnsul.dtCnsulDetailList['+i+'].houseCost" value="' + text + '">');
							break;
							case 4: //식비
								cnsulFileForm.append('<input type="hidden" name="dtCnsul.dtCnsulDetailList['+i+'].eatCost" value="' + text + '">');
							break;
							case 5: //계
								cnsulFileForm.append('<input type="hidden" name="dtCnsul.dtCnsulDetailList['+i+'].totalCost" value="' + text + '">');
							break;
							default:
							break;
						}

						ret = vHwpCtrl.GetTextBySet(TextSet);

						if(cycle == 5){
							cycle = 0;
							i++;
						}else {
							cycle++;
						}
					}

					// 검색 위치 초기화
		            vHwpCtrl.ReleaseScan();
					// ########################### 지급내역 변경 종료 #####################################

					// ########################### 교통숙박 변경 시작 #####################################
					// 해당 표로 이동
					vHwpCtrl.MoveToField('교통숙박', true, true, false);

					// 검색 시작
					vHwpCtrl.InitScan(0, 4);
					var TextSet = vHwpCtrl.CreateSet("GetText");
					var ret = vHwpCtrl.GetTextBySet(TextSet);

					// ret = 5 제어문자 끝
					var cycle = 0;
					var i = 0;
					while(ret != 5) {
						var text = TextSet.Item("Text").trim().replace(/(?:\r\n|\r|\n)/g, '');

						if(cycle == 0){
						}else {
							if(text != "" && typeof text != "undefined"){
								if(cycle < 12){
									cnsulFileForm.append('<input type="hidden" name="dtCnsul.dtCnsulDetailList['+i+'].trans" value="' + cycle + '">');
								}else {
									cnsulFileForm.append('<input type="hidden" name="dtCnsul.dtCnsulDetailList['+i+'].dtHouse" value="' + cycle + '">');
								}
							}
						}

						ret = vHwpCtrl.GetTextBySet(TextSet);

						if(cycle == 13){
							cycle = 0;
							i++;
						}else {
							cycle++;
						}
					}

					// 검색 위치 초기화
		            vHwpCtrl.ReleaseScan();
					// ########################### 교통숙박 변경 종료 #####################################

					// ########################### 출장내용 변경 시작 #####################################
					// 해당 표로 이동
					vHwpCtrl.MoveToField('출장내용', true, true, false);

					// 검색 시작
					vHwpCtrl.InitScan(0, 4);
					var TextSet = vHwpCtrl.CreateSet("GetText");
					var ret = vHwpCtrl.GetTextBySet(TextSet);

					// ret = 5 제어문자 끝
					var cycle = 0;
					var i = 0;
					while(ret != 5) {
						var text = TextSet.Item("Text").trim().replace(/(?:\r\n|\r|\n)/g, '');

						switch(cycle) {
							case 0: //이름
							break;
							case 1: //직책
							break;
							case 2: //목적
								cnsulFileForm.append('<input type="hidden" name="dtCnsul.dtCnsulDetailList['+i+'].dtPurpose" value="' + text + '">');
							break;
							case 3: //기간
								if(text.indexOf("~") < 0){ //당일
									cnsulFileForm.append('<input type="hidden" name="dtCnsul.dtCnsulDetailList['+i+'].sDate" value="' + text + '">');
									cnsulFileForm.append('<input type="hidden" name="dtCnsul.dtCnsulDetailList['+i+'].eDate" value="' + text + '">');
								}else { //당일아닐경우
									var sDate = text.split("~")[0];
									var eDate = text.split("~")[1];
									cnsulFileForm.append('<input type="hidden" name="dtCnsul.dtCnsulDetailList['+i+'].sDate" value="' + sDate + '">');
									cnsulFileForm.append('<input type="hidden" name="dtCnsul.dtCnsulDetailList['+i+'].eDate" value="' + eDate + '">');
								}
							break;
							case 4: //출장지
								cnsulFileForm.append('<input type="hidden" name="dtCnsul.dtCnsulDetailList['+i+'].dtLocation" value="' + text + '">');
							break;
							default:
							break;
						}

						ret = vHwpCtrl.GetTextBySet(TextSet);

						if(cycle == 4){
							cycle = 0;
							i++;
						}else {
							cycle++;
						}
					}

					// 검색 위치 초기화
		            vHwpCtrl.ReleaseScan();
		         	// ########################### 출장내용 변경 종료 #####################################

		         	// ########################### 제목 시작 #####################################
		         	// 인원
					var sjArr = inputCnsulSj.split(' ');
					var sjCnt = sjArr[sjArr.length - 1].trim();
					if(sjCnt.indexOf("외") < 0){
						sjCnt = "";
					}

					// 기안자 명 & 출장자 명
					var cnsulName = vHwpCtrl.GetFieldText("출장내용").trim();
		         	// 해당 표로 이동
					vHwpCtrl.MoveToField('출장내용', true, true, false);

		         	// 검색 시작
					vHwpCtrl.InitScan(0, 4);
					var TextSet = vHwpCtrl.CreateSet("GetText");
					var ret = vHwpCtrl.GetTextBySet(TextSet);

					// 성명
					var name = TextSet.Item("Text").trim().replace(/(?:\r\n|\r|\n)/g, '');

					// 출장 목적
					ret = vHwpCtrl.GetTextBySet(TextSet);
					ret = vHwpCtrl.GetTextBySet(TextSet);
					var purpose = TextSet.Item("Text").trim().replace(/(?:\r\n|\r|\n)/g, '');

					// 기간
					ret = vHwpCtrl.GetTextBySet(TextSet);
					var period = TextSet.Item("Text").trim().replace(/(?:\r\n|\r|\n)/g, '');

					// 위치
					ret = vHwpCtrl.GetTextBySet(TextSet);
					var loc = TextSet.Item("Text").trim().replace(/(?:\r\n|\r|\n)/g, '');

					// 검색 위치 초기화
		            vHwpCtrl.ReleaseScan();

		         	// 변경된 제목 최종 반영
		            cnsulSj = cnsulName + " " + period + " " + purpose + " " + loc + " " + sjCnt;
		         	// ########################### 제목 종료 #####################################
				} else if(formSj == "출장복명서"){
					// 출장복명서

					// 문서 결재일 수정 일 경우
					// ########################### 결재일 변경 시작 #####################################
// 					var sanctnCnt = "${fn:length(result.historyList)}";
// 					if(sanctnCnt > 0){
// 						//수신자 포함 전체
// 						var sanctnArray = Array();
// 						<c:forEach var="item" items="${result.historyList}" varStatus="status">
// 							sanctnArray.push({
// 								SANCTN_TY_NM 		: '${item.SANCTN_TY_NM }',
// 								SANCTNER_ID 	: '${item.SANCTNER_ID }',
// 								USER_NM 	: '${item.USER_NM }',
// 								SANCTN_ORDR 	: '${item.SANCTN_ORDR }',
// 								SANCTN_DT 	: '${item.SANCTN_DT }'
// 							});
// 						</c:forEach>

// 						var sanctnIndex = 0;
// 						sanctnArray.forEach(function (item, index){
// 							if(item.SANCTN_TY_NM == "기안자"){
// 								cnsulFileForm.append('<input type="hidden" name="sanctnId" value="${result.sanctnId}">');
// 								cnsulFileForm.append('<input type="hidden" name="applcntId" value="${result.applcntId}">');
// 								cnsulFileForm.append('<input type="hidden" name="reqstDt" value="' + vHwpCtrl.GetFieldText("기안자일시") + '">');
// 							}else if (item.SANCTN_TY_NM == "결재자"){
// 								cnsulFileForm.append('<input type="hidden" name="sanctnHistList[' + sanctnIndex + '].sanctnerId" value="' + item.SANCTNER_ID + '">');
// 								cnsulFileForm.append('<input type="hidden" name="sanctnHistList[' + sanctnIndex + '].sanctnDt" value="' + vHwpCtrl.GetFieldText("결재자" + (sanctnIndex+1) + "일시") + '">');
// 								sanctnIndex++;
// 							}
// 						});
// 					}
					// ########################### 결재일 변경 종료 #####################################
					// ########################### 지정된 필드 변경 시작 #####################################
					var reportCn = vHwpCtrl.GetFieldText("복명사항");
					cnsulFileForm.append('<input type="hidden" name="btResult.reportCn" value="' + reportCn + '">');
					var specialNote = vHwpCtrl.GetFieldText("특기사항");
					cnsulFileForm.append('<input type="hidden" name="btResult.specialNote" value="' + specialNote + '">');
					var btPurpose = vHwpCtrl.GetFieldText("출장목적");
					cnsulFileForm.append('<input type="hidden" name="btResult.btPurpose" value="' + btPurpose + '">');
					var btDate = vHwpCtrl.GetFieldText("출장기간");
					cnsulFileForm.append('<input type="hidden" name="btResult.btDate" value="' + btDate + '">');
					var btLocation = vHwpCtrl.GetFieldText("출장지");
					cnsulFileForm.append('<input type="hidden" name="btResult.btLocation" value="' + btLocation + '">');

					// ########################### 지정된 필드 변경 종료 #####################################

					// ########################### 제목 시작 #####################################
					// 인원
					var sjArr = inputCnsulSj.split(' ');
					var sjCnt = sjArr[sjArr.length - 1].trim();
					if(sjCnt.indexOf("외") < 0){
						sjCnt = "";
					}

					// 해당 표로 이동
					vHwpCtrl.MoveToField('출장자', false, false, false);

					// 오른쪽으로 셀 이동
					vHwpCtrl.Run("TableRightCell");
					vHwpCtrl.Run("TableRightCell");

					// 검색 시작
					vHwpCtrl.InitScan(0, 4);
					var TextSet = vHwpCtrl.CreateSet("GetText");
					var ret = vHwpCtrl.GetTextBySet(TextSet);

					// 출장자
					var name = TextSet.Item("Text").trim().replace(/(?:\r\n|\r|\n)/g, '');

					// 검색 위치 초기화
		            vHwpCtrl.ReleaseScan();

		        	// 해당 표로 이동
					vHwpCtrl.MoveToField('출장목적', false, false, false);

					// 출장 목적
					var purpose = vHwpCtrl.GetFieldText("출장목적").trim();

					// 오른쪽으로 셀 이동
					vHwpCtrl.Run("TableRightCell");
					vHwpCtrl.Run("TableRightCell");

					// 검색 시작
					vHwpCtrl.InitScan(0, 4);
					var TextSet = vHwpCtrl.CreateSet("GetText");
					var ret = vHwpCtrl.GetTextBySet(TextSet);

					// 기간
					var period = TextSet.Item("Text").trim().replace(/(?:\r\n|\r|\n)/g, '');

					// 출장지
					ret = vHwpCtrl.GetTextBySet(TextSet);
					ret = vHwpCtrl.GetTextBySet(TextSet);
					var loc = TextSet.Item("Text").trim().replace(/(?:\r\n|\r|\n)/g, '');

					// 검색 위치 초기화
		            vHwpCtrl.ReleaseScan();

					// 변경된 제목 최종 반영
		            cnsulSj = name + " " + period + " " + purpose + " " + loc + " " + sjCnt;
		         	// ########################### 제목 종료 #####################################
				} else {
					if(inputCnsulSj == "" && cnsulSj == ""){
						cnsulSj = "[${userVO.orgnztNm }] ${result.docFormVO.formSj}";
					}else {
						if(inputCnsulSj != cnsulSj){ // 다를 경우
							if(cnsulSj == ""){ //한글문서 내 제목이 없을 경우
								cnsulSj = inputCnsulSj; //기존 사용 (출장)
							} // 그외 변경된 한글문서 적용
						}
					}
				}

				cnsulFileForm.find('input[name="cnsulSj"]').val(cnsulSj);

				cnsulFileForm.append('<input type="hidden" name="sanctnId" value="${result.sanctnId}">');
				cnsulFileForm.append('<input type="hidden" name="applcntId" value="${result.applcntId}">');

				var sanctnIndex = 0;
				$('#sanctnHistTable').find('tbody tr').each(function(index, obj) {
					var $tr = $(obj);
					var sanctnerId = $tr.find('input[name="sanctnerId"]').val();
					var sanctnDt = $tr.find('input[name="sanctnDt"]').val();

					if(index == 0) { // 기안자
						cnsulFileForm.append('<input type="hidden" name="reqstDt" value="' + sanctnDt + '">');
					} else { // 기안자 외
						cnsulFileForm.append('<input type="hidden" name="sanctnHistList[' + sanctnIndex + '].sanctnerId" value="' + sanctnerId + '">');
						cnsulFileForm.append('<input type="hidden" name="sanctnHistList[' + sanctnIndex + '].sanctnDt" value="' + sanctnDt + '">');
						sanctnIndex++;
					}
				});

				cnsulFileForm.attr('action', "<c:url value='/efd/draft/DraftingFileModify.do'/>");
				cnsulFileForm.submit();
			}
		});
	}
</script>

<form name="frmModiHwp" action="<c:url value='/efd/ModiHwp.do'/>" method="post">
	<textarea name="modiData" style="display:none;"></textarea>
	<input type="hidden" name="fileId" value="${sanctnHist.HWP_FILE_ID}"/>
	<input type="hidden" name="fileSn" value="${sanctnHist.HWP_FILE_SN}"/>
	<input type="hidden" name="orignlFileNm" value="${sanctnHist.ORIGNL_FILE_NM}"/>
</form>


<form name="frmList" action="<c:url value='/efd/document/DocumentMasterList.do'/>" method="get">
	<!-- 목록 파라메터 -->
	<input type="hidden" name="pageUnit" value="${cnsulVO.pageUnit }" />
	<input type="hidden" name="pageIndex" value="${cnsulVO.pageIndex }" />
	<input type="hidden" name="searchCondition" value="${cnsulVO.searchCondition }" />
	<input type="hidden" name="searchKeyword" value="${cnsulVO.searchKeyword }" />
	<input type="hidden" name="docFormId" value="${cnsulVO.docFormId }"/>
	<input type="hidden" name="sanctnerLnVO.sanctnTy" value="${cnsulVO.sanctnerLnVO.sanctnTy }"/>
</form>
<!-- 컨텐츠영역 -->
<form name="cnsulVO" method="post" enctype="multipart/form-data">
	<input type="hidden" name="basisDoc" value="${result.basisDoc }"/>
	<input type="hidden" name="cnsulSj" value="${result.cnsulSj }"/>
	<input type="hidden" name="cnsulId" value="${result.cnsulId }"/>
	<input type="hidden" name="sanctnId" value="${result.sanctnId }"/>
	<input type="hidden" name="applcntId" value="${result.applcntId }"/>
	<input type="hidden" name="docFormId" value="${result.docFormId }"/>
	<input type="hidden" name="knwldgCnrsAt" value="${result.knwldgCnrsAt }"/>
	<input type="hidden" name="sanctnHist.histOrdr" value="1"/>	<!-- 최초등록 시 1, 재기안 시 1씩 증가 -->
	<textarea name="sanctnHist.returnResn" style="display: none;"></textarea>
	<input type="hidden" name="cnsulSttus" />
	<input type="hidden" name="sanctnerLnVO.sanctnTy" value="${cnsulVO.sanctnerLnVO.sanctnTy }"/>
	<!-- 변경 여부 (버전관리용) -->
	<input type="hidden" name="hwpFileName" value="${sanctnHist.ORIGNL_FILE_NM}"/>
	<!-- 결재이력 데이터 -->
	<input type="hidden" name="sanctnHist.sanctnHistId" value="${cnsulVO.sanctnHist.sanctnHistId }"/>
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
			<c:if test="${userVO.author.indexOf('A') > -1}">
					<button type="button" class="btn_search width130 bgcolor13" onClick="fncHwpMofi(this);">수정가능모드변경</button>
			</c:if>
		</div>
	</div>
	<div class="subcontents">
		<!-- 작성문서정보 -->
		<div class="write_Area fr" id="write_Area">
			<!-- <OBJECT id="HwpCtrl" style="LEFT: 0px TOP: 0px" height="1000" width="90%" classid="CLSID:BD9C32DE-3155-4691-8972-097D53B10052">
			</OBJECT> -->
		</div>
		<!-- 작성문서정보 -->
		<!-- 우측 메뉴 -->
		<div class="sidegroup">
			<div class="fileview" >
				<div class="boxtitle" style="border-top:none;">
					<h3>첨부파일</h3>
				</div>
				<div class="fileview_list" id="fileviewList">
					<table class="tablewrite line_border">
						<colgroup>
							<col class="widthauto">
						</colgroup>
						<tbody id="fileTbody">
							<!-- 첨부파일 여러개일 경우 tr태그 반복 -->
							<c:import url="/pohangTP/inc/selectFileInfs.do" charEncoding="utf-8">
								<c:param name="param_atchFileId" value="${result.atchFileId}" />
								<c:param name="param_noTitle" value="Y" />
							</c:import>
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
				<table class="tablelist">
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
					<table class="tablelist" id="sanctnHistTable">
						<colgroup>
							<col width="52px">
							<col width="70px">
							<col width="100px">
							<col>
						</colgroup>
						<tbody>
							<c:forEach var="history" items="${result.historyList }" varStatus="status">
								<tr>
									<td>
										${history.SANCTN_TY_NM }
										<input type="hidden" name="sanctnerId" value="${history.SANCTNER_ID}">
									</td>
									<td>${history.USER_NM }</td>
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
