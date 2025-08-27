<%@page import="egovframework.com.pohangTp.fund.service.FundDetailVO"%>
<%@page import="java.util.ArrayList"%>
<%@page import="java.text.SimpleDateFormat"%>
<%@page import="java.util.Date"%>
<%@page import="java.util.Map"%>
<%@page import="java.util.List"%>
<%@page import="egovframework.com.pohangTp.fund.service.FundVO"%>
<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt"%>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions"%>
<%@ taglib prefix="spring" uri="http://www.springframework.org/tags"%>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form"%>

<%
	Map<String, Object> resultMap = (Map<String, Object>) request.getAttribute("resultFundDetail");

	if (resultMap != null) {
		String fundHtml = "";
		int m = 0;
		int n = 0;
		double dr=0.0;
		double cr=0.0;


		for (String key : resultMap.keySet()) {
			List<FundDetailVO> list = (List<FundDetailVO>) resultMap.get(key);
			fundHtml += "<div id='fund" + m + "'>";

			for (FundDetailVO vo : list) {
				if (!"null".equals(vo.getDrAm()) || vo.getDrAm() != null) {
					System.out.print("vo.getDrAm() ::: " + n + " / :::" + vo.getDrAm());
				}

				fundHtml += "<input type='hidden' name='acctCd" + n + "' value='" + vo.getAcctCd() + "'>";		//계정과목코드
				fundHtml += "<input type='hidden' name='acctNm" + n + "' value='" + vo.getAcctNm() + "'>";		//계정과목명
				fundHtml += "<input type='hidden' name='trNm" + n + "' value='" + vo.getTrNm() + "'>";			//거래처명

				fundHtml += "<input type='hidden' name='isuDt" + n + "' value='" + vo.getIsuDt() + "'>";		//결의일자
				fundHtml += "<input type='hidden' name='deptNm" + n + "' value='" + vo.getDeptNm() + "'>";		//결의부서
				fundHtml += "<input type='hidden' name='korNm" + n + "' value='" + vo.getKorNm() + "'>";		//결의 담당자

				if ("C1".equals(vo.getDeptcdTy())) {
					fundHtml += "<input type='hidden' name='deptcdTy" + n + "' value='" + vo.getDeptcdTy() + "'>";	//부서 프로젝트 관리번호 조건 처리용
					fundHtml += "<input type='hidden' name='deptNm" + n + "' value='" + vo.getDeptNm() + "'>";	//결의부서명
				} else if ("D1".equals(vo.getPjtcdTy())) {
					fundHtml += "<input type='hidden' name='pjtcdTy" + n + "' value='" + vo.getPjtcdTy() + "'>";	//부서 프로젝트 관리번호 조건 처리용
					fundHtml += "<input type='hidden' name='pjtNm" + n + "' value='" + vo.getPjtNm() + "'>";		//D관리항목명
				} else if ("EA".equals(vo.getCtnbTy())) {
					fundHtml += "<input type='hidden' name='ctnbTy" + n + "' value='" + vo.getCtnbTy() + "'>";	//부서 프로젝트 관리번호 조건 처리용
					fundHtml += "<input type='hidden' name='ctNb" + n + "' value='" + vo.getCtNb() + "'>";		//E관리항목값
				}

				if ("K1".equals(vo.getDealTy())) {
					fundHtml += "<input type='hidden' name='dealNm" + n + "' value='" + vo.getDealNm() + "'>";	//K관리항목명
				} else {
					fundHtml += "<input type='hidden' name='dealNm" + n + "' value='" + null + "'>";	//K관리항목명
				}
				fundHtml += "<input type='hidden' name='drAm" + n + "' value='" + vo.getDrAm() + "'>";			//차변금액
				fundHtml += "<input type='hidden' name='crAm" + n + "' value='" + vo.getCrAm() + "'>";			//대변금액
				fundHtml += "<input type='hidden' name='rmkDc" + n + "' value='" + vo.getRmkDc() + "'>";			//계정과목

				fundHtml += "<input type='hidden' name='divNm" + n + "' value='" + vo.getDivNm() + "'>";		//전표입력사업장명
				if(vo.getDrAm() != null){
					dr=dr+vo.getDrAm();
				}
				if(vo.getCrAm() != null){
					cr=cr+vo.getCrAm();
				}
				n += 1;
			}
			fundHtml += "<input type='hidden' name='dr" + m + "' value='" + Math.floor(dr) + "'>";			//차변합계
			fundHtml += "<input type='hidden' name='cr" + m + "' value='" + Math.floor(cr) + "'>";			//대변합계
			fundHtml += "<input type='text' name='key" + m + "' value='" + key + "'>";		//키값
			fundHtml +="</div>";
			dr=0.0;
			cr=0.0;
			n = 0;
			m += 1;

		}

		pageContext.setAttribute("fundHtml", fundHtml);
		pageContext.setAttribute("fundListCount",resultMap.size());
	}

%>

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/Header" />

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/subMenu02" />

<link rel="stylesheet" type="text/css" href="<c:url value='/css/edocument.css'/>">
<script type="text/javascript" src="<c:url value='/js/hwpApi.js'/>"></script>

<script type="text/javaScript">

	/* ********************************************************
	 * 초기화
	 ******************************************************** */
	var db_param = ""; // 액션이 있는 파라메터 생성 시 필요한 input name
	var hwp_param = ""; // 액션이 있는 파라메터 생성 시 필요한 hwp 필드 명
	var fnctValue = ""; // 액션이 있는 파라메터 생성 시 필요한 선택된 값
	jQuery(function() {

		// 전표데이터 초기화.
		$('form[name=fundFrom]').append("${fundHtml}");


		// 첨부파일
		var multi_selector = new MultiSelector(document.getElementById('egovComFileList'), 99);
		multi_selector.addElement(document.getElementById('egovComFileUploader'));

		// 한글Api 초기화
		//InitHwpApi(document.cnsulVO);

		//파일 로드
		var importFormPage = "${importFormPage}";
		if( importFormPage == "" ) {
			fncHwpFileOpen("${docFormVO.atchFileId}");
		} else {
			fncHwpFileOpenForm("${docFormVO.atchFileId}");
		}

		// 문서양식 트리 초기화
		$('#jstree').jstree({
			core : {
				check_callback : true
			},
			types : {
				"default" : {
					"icon" : "jstree-default-small jstree-folder"
				},
				"file" : {
					"icon" : "jstree-default-small jstree-file"
				}
			},
			plugins : [ "types" ]

		}).on('select_node.jstree', function(e, data) {
			// 노드 선택
			var frm = jQuery('form[name="cnsulVO"]');
			var loadFrm = jQuery('form[name="frmList"]');
			var docFormId = frm.find('input[name="docFormId"]').val();
			var node = data.node;
			var nodeId = node.id;
			if ('default' == data.node.type) {return false;}

			// 결재자 아이디 셋팅
			loadFrm.find('input[name="applcntId"]').val(frm.find('select[name="applcntId"]').val());

			loadFrm.find('input[name="docFormId"]').val(nodeId);
			if( docFormId == "" ) {
				loadFrm.attr('action', "<c:url value='/efd/draft/DraftingRegistView.do'/>");
				loadFrm.submit();
			} else if( nodeId != docFormId ) {
				if( confirm("문서양식을 변경하시면 작성된 내용이 초기화됩니다.\n그래도 변경하시겠습니까?") ) {
					loadFrm.attr('action', "<c:url value='/efd/draft/DraftingRegistView.do'/>");
					loadFrm.submit();
				}
			}

		});
		var $tree = $('#jstree').jstree(true);
		// 펼침
		$tree.open_all();
	});
	/* ********************************************************
	 * 파일 로드 콜백 함수 처리
	 ******************************************************** */
	function callBackHwpFileOpen() {
		// 자동결재선 처리
		var sanctnId = "${autoSanctnId}";
		if( sanctnId != "" ) {
			fncPopChooseSanctnLineCallback(sanctnId);
		}

		var fxnum = "${userVO.fxnum}";
		var offmTelno = "${userVO.offmTelno}";

		/* 전화번호 포맷 변경. */
		offmTelno = phoneFomatter(offmTelno);
		fxnum = phoneFomatter(fxnum);

		if( fxnum != '' ) {
			var tmpFxnum = fxnum.split('-');
			fxnum = tmpFxnum[0] + ')' + tmpFxnum[1] + '-' + tmpFxnum[2];
		}
		if( offmTelno != '' ) {
			var tmpOffmTelno = offmTelno.split('-');
			offmTelno = tmpOffmTelno[0] + ')' + tmpOffmTelno[1] + '-' + tmpOffmTelno[2];
		}

		// 사용자 정보 셋팅
		vHwpCtrl.PutFieldText("전화번호", offmTelno);
		vHwpCtrl.PutFieldText("FAX", fxnum);
		vHwpCtrl.PutFieldText("이메일", "${userVO.systemMail}");
		vHwpCtrl.PutFieldText("담당자", "${userVO.name}");
		vHwpCtrl.PutFieldText("담당자부서", "${userVO.orgnztNm}");

		var tmpFormTyNm = "${docFormVO.formTyNm}";
		if( tmpFormTyNm == "전표관리양식") {

			for (var k = 0; k < 10; k++) {
				vHwpCtrl.PutFieldText("기안자" + k, "${userVO.name}"); // 기안자
			}

			var createDate = '${createDate}'.split(',');

			function Map() {
				this.elements = {};
				this.length = 0;
			}

			Map.prototype.put = function(key,value) {
				this.length++;
				this.elements[key] = value;
			}

			Map.prototype.get = function(key) {
				return this.elements[key];
			}

			function returnValueMap(id) {
				var $html = $('#' + id + '');
				var fund = {};
				var map = new Map();
				$.each($('input', $html), function(i, val) {
					if (val.value == null || val.value == 'null') {
						val.value = '';
					}
					map.put(val.name, val.value);
				});
				return map;
			}

			// 원단위 절삭
			function priceCutting(aprice, stype, n) { // 금액, 타입, 절삭금액 단위
				// 원단위처리(R:반올림, C:올림, F:버림)
				var remove_price = 0;
				stype = stype ? stype : "F";
				remove_price = aprice / n;

				if(stype == "F") {
					remove_price = Math.floor(remove_price);
				} else if (stype == "R") {
					remove_price = Math.round(remove_price);
				} else if (stype == "C") {
					remove_price = Math.ceil(remove_price);
				}

				remove_price = remove_price * n;
				return remove_price;
			}

			setTimeout(function() {
				var m = 0;
				for (var j = 0, k = "${fundListCount}"; j < k; j++) {
					var fund = returnValueMap('fund' + j);
					var isuDt = fund.get('key' + j).split('_');

					for (var i = 0, n = 6; i < n; i++) {
						vHwpCtrl.PutFieldText("계정과목코드" + m , fund.get('acctCd' + i));
						vHwpCtrl.PutFieldText("계정과목명" + m , fund.get('acctNm' + i));
						vHwpCtrl.PutFieldText("거래처" + m , fund.get('trNm' + i));

						if (fund.get('deptcdTy' + i) == "C1") {
							vHwpCtrl.PutFieldText("부서프로젝트관리번호" + m , fund.get('deptNm' + i));
						} else if (fund.get('pjtcdTy' + i) == "D1") {
							vHwpCtrl.PutFieldText("부서프로젝트관리번호" + m , fund.get('pjtNm' + i));
						} else if (fund.get('ctnbTy' + i) == "EA") {
							vHwpCtrl.PutFieldText("부서프로젝트관리번호" + m , fund.get('ctNb' + i));
						}

						vHwpCtrl.PutFieldText("처리구분" + m , fund.get('dealNm' + i));
						vHwpCtrl.PutFieldText("적요" + m , fund.get('rmkDc' + i));

						if (typeof fund.get('drAm' + i) !== 'undefined' && fund.get('drAm' + i) != '') {
							vHwpCtrl.PutFieldText("차변" + m , priceCutting(fund.get('drAm' + i),'F',10));
						} else {
							vHwpCtrl.PutFieldText("차변" + m , fund.get('drAm' + i));
						}

						if (typeof fund.get('crAm' + i) !== 'undefined' && fund.get('crAm' + i) != '') {
							vHwpCtrl.PutFieldText("대변" + m , priceCutting(fund.get('crAm' + i),'F',10));
						} else {
							vHwpCtrl.PutFieldText("대변" + m , fund.get('crAm' + i));
						}
						m ++;
					}

					if (typeof fund.get('dr' + j) !== 'undefined' && fund.get('dr' + i) != '') {
						vHwpCtrl.PutFieldText("차변합계" + j , priceCutting(fund.get('dr' + j),'F',10));
					} else {
						vHwpCtrl.PutFieldText("차변합계" + m , fund.get('dr' + i));
					}

					if (typeof fund.get('cr' + j) !== 'undefined' && fund.get('cr' + i) != '') {
						vHwpCtrl.PutFieldText("대변합계" + j , priceCutting(fund.get('cr' + j),'F',10));
					} else {
						vHwpCtrl.PutFieldText("대변합계" + m , fund.get('cr' + i));
					}

					vHwpCtrl.PutFieldText("담당자" + j, fund.get('korNm' + j));
					vHwpCtrl.PutFieldText("결의부서" + j, fund.get('deptNm' + j));
					vHwpCtrl.PutFieldText("결의일자" + j, fund.get('isuDt' + j) + "-" + isuDt[5]);
					vHwpCtrl.PutFieldText("전표입력사업장명" + j, fund.get('divNm' + j));

				}

			}, 500);

		}

		var form = jQuery('form[name="cnsulVO"]');
		<c:forEach var="item" items="${docFormParamVO}">

			//var tmp = form.find('textarea[name="'+"${item.dbParam }"+'"]').text();
			var tmp = jQuery('#'+'${item.dbParam }').html();
			if( tmp.indexOf('br') > -1 || tmp.indexOf('div') > -1 ) { // html 포항여부 판단
				if( vHwpCtrl.MoveToField("${item.hwpParam}", true, true, false) ){
					//vHwpCtrl.SetTextFile(tmp.replace('src="', 'src="' + location.protocol + "//" + location.host + ctx), "HTML", "insertfile");
					//var obj2 = jQuery('#'+'${item.dbParam }').html();
					vHwpCtrl.SetTextFile(tmp.replace('src="/', 'src="' + location.protocol + "//" + location.host + ctx + '/'), "HTML", "insertfile");
				};
			} else {
				if( tmp != null ) {
					tmp = tmp.replace("<br>", "\n");
					tmp = tmp.replace("&gt;", ">");
					tmp = tmp.replace("&lt;", "<");
					tmp = tmp.replace("&quot;", "\"");
					tmp = tmp.replace("&nbsp;", " ");
					tmp = tmp.replace("&amp;", "&");
					// tmp = tmp.replace("\"", "&#34;");
					// tmp = tmp.replaceAll("&#34;", "\"");
					vHwpCtrl.PutFieldText("${item.hwpParam}", tmp.replace(/\n/g, '\r\n'));
				}
			}

		</c:forEach>
	};
	/* ********************************************************
	 * 전화번호 포맷.
	 ******************************************************** */
	function phoneFomatter(num,type){
		var formatNum = '';
		if (num.length==11) {
			if (type == 0) {
				formatNum = num.replace(/(\d{3})(\d{4})(\d{4})/, '$1-****-$3');
			} else {
				formatNum = num.replace(/(\d{3})(\d{4})(\d{4})/, '$1-$2-$3');
			}
		} else if (num.length == 8){
			formatNum = num.replace(/(\d{4})(\d{4})/, '$1-$2');
		} else {
			if (num.indexOf('02') == 0) {
				if (type == 0){
					formatNum = num.replace(/(\d{2})(\d{4})(\d{4})/, '$1-****-$3');
				} else {
					formatNum = num.replace(/(\d{2})(\d{4})(\d{4})/, '$1-$2-$3');
				}
			} else {
				if ( type == 0) {
					formatNum = num.replace(/(\d{3})(\d{3})(\d{4})/, '$1-***-$3');
				} else {
					formatNum = num.replace(/(\d{3})(\d{3})(\d{4})/, '$1-$2-$3');
				}
			}
		}
		return formatNum;
	}
	/* ********************************************************
	 * 결재선지정 모달 팝업창
	 ******************************************************** */
	function fncRegistSanctn() {
		var sanctnId = jQuery('input[name="sanctnId"]').val();
		var pUrl = "<c:url value='/popup/popChooseSanctnLine.do'/>";
		var uniqId = jQuery('form[name="cnsulVO"]').find('select[name="applcntId"]').val();
		pUrl += '?uniqId=' + uniqId;
		if (sanctnId != null) {
			pUrl += '&sanctnId=' + sanctnId;
		}
		var tmpFormTyNm = "${docFormVO.formSj}";
		if( tmpFormTyNm == '전표관리') {
			pUrl += '&deleteAt=Z';
		}
		// window.open 함수 시
// 		window.open(pUrl, '', 'scrollbars=yes,menubar=no,left=200,top=200,width=670,height=700, resizable=no,toolbar=no,location=no,status=no');
		var retVal;
		var openParam = 'scroll:no; dialogLeft:200px; dialogTop:200px; dialogWidth:800px; dialogHeight:670px; resizable:no; status:no';
		retVal = window.showModalDialog(pUrl, window, openParam);
		if( retVal != null ) {
			fncPopChooseSanctnLineCallback(retVal);
		}
	}
	/* ********************************************************
	 * 결재선지정 콜백 함수
	 ******************************************************** */
	function fncPopChooseSanctnLineCallback(retVal) {
		var sanctnId = retVal;
		jQuery.ajax({
			url : '<c:url value="/efd/SelectSanctnerLnList.do"/>',
			data : {
				sanctnId : sanctnId
			},
			type : 'post',
			dataType : 'json'
		}).done(function(data) {
			vHwpCtrl.EditMode = 1;
			var tmpFormTyNm = "${docFormVO.formTyNm}";
			// 기존 결재자 삭제
			if( tmpFormTyNm == "전표관리양식") {
				for (var i = 1; i < 10; i++) {
					for (var k = 0; k < 10; k++) {
						vHwpCtrl.PutFieldText("결재자" + i + k, " ");
					}
				}
			} else {
				for (var i = 1; i < 10; i++) {
					vHwpCtrl.PutFieldText("결재직책" + i, " ");
					vHwpCtrl.PutFieldText("결재자" + i, " ");
					vHwpCtrl.PutFieldText("협조직책" + i, " ");
					vHwpCtrl.PutFieldText("협조자" + i, " ");
					vHwpCtrl.PutFieldText("참조직책" + i, " ");
					vHwpCtrl.PutFieldText("참조자" + i, " ");
					vHwpCtrl.PutFieldText("수신직책" + i, " ");
					vHwpCtrl.PutFieldText("수신자" + i, " ");
				}
			}

			// 기존 결재자 화면에서 삭제
			jQuery('#SANCTNER').empty();
			jQuery('#SPPRTR').empty();
			jQuery('#CC').empty();
			jQuery('#RCVER').empty();

			var writer = {
				loginVO : {
					name : '${userVO.name}',
					rspofcNm : '기안자'
				},
				sanctnerId : '${param.applcntId}',
				sanctnOrdr : '0'
			};

			// 명텍스트 삽입
			vHwpCtrl.PutFieldText("기안자", writer.loginVO.name);

			var rspofc = "";
			var name = "";
			var CntSanctner = 1;
			var CntSpptr = 1;
			var CntCc = 1;
			var CntRcver = 1;
			for (var i = 0; i < data.length; i++) {
				if (data[i].sanctnTy == "SANCTNER") {
					fncSanctnLineView(data[i], CntSanctner);

					rspofc = "결재직책" + CntSanctner;
					name = "결재자" + CntSanctner;
					CntSanctner++;
				}
				if (data[i].sanctnTy == "SPPRTR") {
					fncSanctnLineView(data[i], CntSpptr);

					rspofc = "협조직책" + CntSpptr;
					name = "협조자" + CntSpptr;
					CntSpptr++;
				}
				if (data[i].sanctnTy == "CC") {
					fncSanctnLineView(data[i], CntCc);

					rspofc = "참조직책" + CntCc;
					name = "참조자" + CntCc;
					CntCc++;
				}
				if (data[i].sanctnTy == "RCVER") {
					fncSanctnLineView(data[i], CntRcver);

					rspofc = "수신직책" + CntRcver;
					name = "수신자" + CntRcver;
					CntRcver++;
				}
				// 직책텍스트 삽입(변경됨 161108)
				// 부서명 + 장
				// 지원사업공고양식, 수요조사양식, 자금결재양식
// 				if( tmpFormTyNm == "지원사업공고양식" || tmpFormTyNm == "수요조사양식" || tmpFormTyNm == "자금결재양식" ) {
// 					var tmpRspofc = data[i].loginVO.rspofcNm;
// 					if( tmpRspofc.indexOf('장') > -1 ) {
// 						tmpRspofc = data[i].loginVO.orgnztNm + '장';
// 						data[i].loginVO.rspofcNm = tmpRspofc;
// 					} else if( tmpRspofc.indexOf('대표이사') > -1 ) {
// 						data[i].loginVO.rspofcNm = '대표이사';
// 					} else {
// 						data[i].loginVO.rspofcNm = data[i].loginVO.orgnztNm;
// 					}
// 				}
				// 직책텍스트 삽입
				vHwpCtrl.PutFieldText(rspofc, data[i].loginVO.rspofcNm);
				// 공석개념
				if( data[i].loginVO.name == '공석' ) {
					data[i].loginVO.name = '/';
				}

				// 명텍스트 삽입
				if( tmpFormTyNm == "전표관리양식") {
					for (var k = 0; k < 10; k++) {
						vHwpCtrl.PutFieldText(name + k, data[i].loginVO.name);
					}
				} else {
					vHwpCtrl.PutFieldText(name, data[i].loginVO.name);
				}
			}
			vHwpCtrl.EditMode = 2;

			var frm = jQuery('form[name="cnsulVO"]');
			// 결재선 ID값 셋팅
			frm.find('input[name="sanctnId"]').val(sanctnId);

		}).fail(function(obj, status, errorMsg) {
			alert('정보를 가져오는 중 오류가 발생했습니다.\n관리자에게 문의바랍니다.');
		});
	}
	/* ********************************************************
	 * 결재선 정보 화면 표시
	 ******************************************************** */
	function fncSanctnLineView(data, cnt) {
		if( cnt == 1 ) {
			jQuery('#'+data.sanctnTy).append(data.loginVO.name);
		} else {
			jQuery('#'+data.sanctnTy).append(' - ' + data.loginVO.name);
		}
	}
	/* ********************************************************
	 * 저장처리 (임시저장)
	 ******************************************************** */
	function fncTmpRegistCnsul() {
		if (confirm("저장하시겠습니까?")) {
			fncRegistCnsul("01");
		}
	}
	/* ********************************************************
	 * 저장처리 (결재요청)
	 ******************************************************** */
	function fncRegistCnsul(cnsulSttus) {
		var form = jQuery('form[name="cnsulVO"]');
		form.attr('action', "<c:url value='/efd/draft/DraftingRegist.do'/>");

		var fieldList = vHwpCtrl.GetFieldList(); // 한글문서에 있는 필드리스트 가져온다. 필드명 사이에 unicode number 2가 구분자
		var fields = fieldList.split(String.fromCharCode(2)); // 필드리스트를 배열로 변환한다.

		for (var i = 0; i < fields.length; i++) {
			var filedValue = vHwpCtrl.GetFieldText(fields[i]); // 필드의 값을 가져온다.

			// DB저장을 위한 파라메터 생성
			// 특별한 액션이 있을 경우(fnct의 값이 있을 경우)는 showModalDialogCallback 함수에서 생성해 준다.
			<c:forEach var="item" items="${docFormParamVO }">
			if ("${item.hwpParam }" == fields[i] && "${item.fnct}" == "") {

				var obj = form.find('textarea[name="${item.dbParam }"]');
				if (obj.length == 0) { // 객체가 없을 시 생성
					form.append('<textarea name="${item.dbParam }" style="display:none;">'+filedValue+'</textarea>');
				} else {
					obj.text(filedValue);
				}

			}
			</c:forEach>

		}

		// 한글 문서 빈값 Validate
		var msg = "";
		/* <c:forEach var="item" items="${docFormParamVO }">
			var obj = jQuery('#'+'${item.dbParam }').html();
			if ("${item.hwpParam }" != "공고내용" && (obj == null || obj == "")) {
				msg += "${item.hwpParam}" + "이(가) 작성되지 않았습니다.\n";
			}
		</c:forEach> */

		if (msg != "") {
			alert(msg);
		} else {
			// 한글문서 정보 값 셋팅
			var hwpData = vHwpCtrl.GetTextFile("HWP", "");
			jQuery('textarea[name="hwpData"]').text(hwpData);

			form.find('input[name="cnsulSttus"]').val(cnsulSttus);

			var cnsulSj = vHwpCtrl.GetFieldText("제목");
			if( cnsulSj.trim() == "" ) {
				var tmpFormTyNm = "${docFormVO.formTyNm}";
				if( tmpFormTyNm == "재직증명서양식" || tmpFormTyNm == "경력증명서양식" ) {
					cnsulSj = "["+jQuery('#CFC_NAME').html()+"] ${docFormVO.formSj}";
				} else {
					cnsulSj = "[${userVO.orgnztNm }] ${docFormVO.formSj}";
				}
				vHwpCtrl.PutFieldText("제목", cnsulSj);
			}
			form.find('input[name="cnsulSj"]').val(cnsulSj);
			reNameAtchFile();
			form.submit();
		}

	}
	/* ********************************************************
	 * 결재요청 모달 팝업창
	 ******************************************************** */
	function fncPopApprovalRegistView() {
		var sanctnId = jQuery('form[name="cnsulVO"]').find('input[name="sanctnId"]').val();
		if( sanctnId == "" ) {
			alert('먼저 결재자를 지정해 주세요.');
		} else {
			// window.open 함수 시
// 			window.open("<c:url value='/popup/popApprovalRegistView.do'/>", '', 'scrollbars=yes,menubar=no,left=200,top=200,width=550,height=380, resizable=no,toolbar=no,location=no,status=no');
			var retVal;
			var openParam = 'scroll:yes; dialogLeft:200px; dialogTop:200px; dialogWidth:550px; dialogHeight:380px; resizable:no; status:no';
			retVal = window.showModalDialog("<c:url value='/popup/popApprovalRegistView.do'/>", window, openParam);
			if( retVal != null ) {
				fncPopApprovalRegistViewCallback(retVal);
			}
		}
	}
	/* ********************************************************
	 * 결재요청 모달 콜백 함수
	 ******************************************************** */
	function fncPopApprovalRegistViewCallback(retVal) {
		var form = jQuery('form[name="cnsulVO"]');
		var result = jQuery.parseJSON(retVal);

		// 지식공유여부 값 설정
		form.find('input[name="knwldgCnrsAt"]').val(result.knwldgCnrsAt);

		// 보안문서여부 값 설정
		form.find('input[name="privateAt"]').val(result.privateAt);
		if( result.privateAt == 'Y' ) {
			vHwpCtrl.PutFieldText("공개", "비공개");
		} else {
			vHwpCtrl.PutFieldText("공개", "공개");
		}

		// 의견입력 값 설정
		form.find('textarea[name="sanctnHist.returnResn"]').text(result.retrunResn);

		// 기안자 서명
		var offcsText = "";
		var offcsImg = location.protocol + "//" + location.host + '/imageview.do?fileId=${userVO.offcsId}';
		var otherImg = "";
		//PutApprove("0" + "${param.applcntId }", offcsImg, offcsText, otherImg);	// 기안자 sanctnOrdr 0
		PutApprove("기안자", offcsImg, offcsText, otherImg); // 기안자

		var tmpFormTyNm = "${docFormVO.formTyNm}";
		if( tmpFormTyNm == "전표관리양식") {
			for (var k = 0; k < 10; k++) {
				PutApprove("기안자" + k, offcsImg, offcsText, otherImg); // 기안자
			}
		}

		// 결재일시 삽입
		var now = new Date();
		var nowFormat = now.getFullYear() + "." + ("0" + (now.getMonth() + 1)).slice(-2) + "." + ("0" + now.getDate()).slice(-2);
		vHwpCtrl.PutFieldText("기안자일시", nowFormat);

		fncRegistCnsul('02');
	}
	/* ********************************************************
	 * 작성취소 처리
	 ******************************************************** */
	function fncList() {
		document.frmList.action = "<c:url value='/efd/draft/DraftingList.do'/>";
		document.frmList.pageUnit.value = 20;
		document.frmList.pageIndex.value = 1;
		document.frmList.docFormId.value = '';
		document.frmList.submit();
	}
	/* ********************************************************
	 * 겸직부서 변경 처리
	 ******************************************************** */
	function fncChangeApplcntId(obj) {
		var frm = jQuery('form[name="frmList"]');
		var applcntId = jQuery(obj).val();
		frm.attr('action', '<c:url value="/efd/draft/DraftingRegistView.do"/>');
		frm.find('input[name="docFormId"]').val('${docFormVO.docFormId}');
		frm.find('input[name="applcntId"]').val(applcntId);
		frm.submit();
	}
	/* ********************************************************
	 * 근거문서 처리
	 ******************************************************** */
	function fncPopBasisDocList() {
		var frm = jQuery('form[name="cnsulVO"]');
		var basisDoc = frm.find('input[name="basisDoc"]').val();
		var applcntId = frm.find('select[name="applcntId"]').val();
		var pUrl = "?applcntId=" + applcntId;
		if (basisDoc != "") {
			pUrl += '&basisDoc=' + basisDoc;
		}
		// window.open 함수 시
// 		window.open("<c:url value='/popup/popBasisDocList.do'/>" + pUrl, 'basisDocList', ' scrollbars=yes,menubar=no,left=200,top=200,width=600,height=400, resizable=no,toolbar=no,location=no,status=no');
		var retVal;
		var openParam = 'scroll:no; dialogLeft:200px; dialogTop:200px; dialogWidth:920px; dialogHeight:700px; resizable:no; status:no';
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
			jQuery('#TdBasisDoc').children().not('button').remove();

			var pUrl = "<c:url value='/efd/draft/SelectBasisDocAndPreList.do'/>";
			var param = frm.serialize();
			jQuery.post(pUrl, param, function(data){
				for( var i = 0; i < data.length; i++ ) {
					var gubun = data[i].cnsulId.substring(0, 1);
					if( gubun == 'C' ) {
						var dom = '<span><a href="#" onclick="fncOpDetail(\'' + data[i].cnsulId + '\')">' + data[i].docNo + '(' + data[i].docNoYear + ')'
								+ '</a>&nbsp;&nbsp;</span>';
					} else {
						var dom = '<span><a href="#" onclick="fncPreDetail(\'' + data[i].cnsulId + '\')" >' + data[i].docNo + '(' + data[i].docNoYear + ')'
								+ '</a>&nbsp;&nbsp;</span>';
					}
					jQuery('#TdBasisDoc').prepend(dom);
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
		// window.open 함수 시
		window.open(pUrl, '', 'scrollbars=yes,menubar=no,left=200,top=200,width=800,height=800, resizable=no,toolbar=no,location=no,status=no');
//	 		var retVal;
//	 		var openParam = 'scroll:yes; dialogLeft:200px; dialogTop:200px; dialogWidth:800px; dialogHeight:800px; resizable:no; status:no';
//	 		retVal = window.showModalDialog(pUrl, window, openParam);
	}
	/* ********************************************************
	 * 근거문서 OP 뷰 처리(팝업)
	 ******************************************************** */
	function fncOpDetail(id){
		var pUrl = "<c:url value='/popup/popDocumentView.do'/>";
		if (id != null) {
			pUrl += '?cnsulId=' + id;
		}
		// window.open 함수 시
		window.open(pUrl, '', 'scrollbars=yes,menubar=no,left=200,top=200,width=1000,height=800, resizable=no,toolbar=no,location=no,status=no');
//	 		var retVal;
//	 		var openParam = 'scroll:yes; dialogLeft:200px; dialogTop:200px; dialogWidth:1000px; dialogHeight:800px; resizable:no; status:no';
//	 		retVal = window.showModalDialog(pUrl, window, openParam);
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
	/* ********************************************************
	 * 해당 테이블의 마지막 행에 이어서 행을 추가한다.
	 FirstCellName : 표의 첫번째 행, 첫번째 열의 셀필드 명.
	 ******************************************************** */
	function AppendRow() {
		TableAppendRow("Table1");
	 }
	/* ********************************************************
	 * 해당 테이블의 마지막 행에 이어서 행을 추가한다.
	 FirstCellName : 표의 첫번째 행, 첫번째 열의 셀필드 명.
	 ******************************************************** */
	/* function TableAppendFundRow(FirstCellName, index, cnt) {
		 //alert(FirstCellName + (index-1));
		if (vHwpCtrl.MoveToField(FirstCellName + (index-1), false, false, false)) {
			vHwpCtrl.EditMode = 1;
			//vHwpCtrl.Run("ModifyFillProperty");
			if (cnt == 0) {
				vHwpCtrl.Run("TableCellBlock");
				vHwpCtrl.Run("TableColPageDown");
				vHwpCtrl.Run("Cancel");
				vHwpCtrl.Run("TableAppendRow");
			}
			vHwpCtrl.EditMode = 1;
			return true;
		} else {
			if (_DEBUG)
				alert("셀필드(" + FirstCellName +")가 존재하지 않습니다.");
			return false;
		}
	} */
</script>

<!-- 필드 컨트롤이 눌렸을 때 필드의 영역을 화면 좌표계로 알려준다. -->
<script language="JScript" for="HwpCtrl"
	event="NotifyMessage(msg, wparam, lparam)">


	if( msg == "FieldClickHereClicked" ) {
		var fieldNm = GetCurFieldName();		//커서가 있는 위치의 필드명을 가져온다.
		// 필드별 이벤트 설정
		<c:forEach var="item" items="${docFormParamVO }">
			if( "${item.fnct}" != "" && "${item.hwpParam }" == fieldNm ) {		// 함수명이 있고 한글 필드값과 한글파라메티값이 같은 경우
				db_param = "${item.dbParam}";
				hwp_param = "${item.hwpParam}";
				fnctValue = jQuery('textarea[name="${item.dbParam}"]').text();
				if( ${fn:contains(item.fnct, "?")} ) {
					window.showModalDialog("${item.fnct}&v="+fnctValue, window, "dialogWidth:275px; dialogHeight:192px; dialogTop=200px; dialogLeft:200px;");
				} else {
					window.showModalDialog("${item.fnct}?v="+fnctValue, window, "dialogWidth:275px; dialogHeight:192px; dialogTop=200px; dialogLeft:200px;");
				}
			}
		</c:forEach>
	}


</script>
<script type="text/javascript">
	/* ********************************************************
	 * 한글 컨트롤의 모달 콜백 함수
	 ******************************************************** */
	function showModalDialogCallback(retVal) {
		var form = jQuery('form[name="cnsulVO"]');
		var result = jQuery.parseJSON(retVal);
		var dbValue = "";
		var hwpValue = "";
		for (i = 0; i < result.length; i++) {
			dbValue += result[i].dbValue;
			hwpValue += result[i].hwpValue;
			if (result.length > i + 1) {
				dbValue += ",";
				hwpValue += ",";
			}
		}

		var obj = form.find('textarea[name="' + db_param + '"]');
		if (obj.length == 0) { // 객체가 없을 시 생성
			form.append('<textarea name="'+db_param+'" style="display:none;">'+dbValue+'</textarea>');
		} else {
			obj.text(dbValue);
		}

		// 한글 문서에 내용 삽입
		vHwpCtrl.PutFieldText(hwp_param, hwpValue);
	}
</script>
<form name="fundFrom">
</form>
<form name="frmList" action="<c:url value='/efd/draft/DraftingList.do'/>" method="get">
	<!-- 목록 파라메터 -->
	<input type="hidden" name="pageUnit" value="${param.pageUnit }" />
	<input type="hidden" name="pageIndex" value="${param.pageIndex }" />
	<input type="hidden" name="searchCondition" value="${param.searchCondition }" />
	<input type="hidden" name="searchKeyword" value="${param.searchKeyword }" />
	<input type="hidden" name="applcntId" value="${param.applcntId }" />
	<input type="hidden" name="docFormId" value="${param.docFormId }" />
	<input type="hidden" name="cnsulSttus" value="${param.cnsulSttus }" />
</form>
<!-- 컨텐츠영역 -->
<form name="cnsulVO" method="post" enctype="multipart/form-data">
	<input type="hidden" name="basisDoc" />
	<input type="hidden" name="cnsulSj" />
	<input type="hidden" name="docFormId" value="${docFormVO.docFormId }" />
	<input type="hidden" name="sanctnId" />
	<input type="hidden" name="knwldgCnrsAt" value="N" />
	<input type="hidden" name="privateAt" value="N" />
	<input type="hidden" name="sanctnHist.histOrdr" value="1" />
	<input type="hidden" name="localfundVO.approKey" value="${approKey}"/>
	<!-- 최초등록 시 1, 재기안 시 1씩 증가 -->
	<textarea name="sanctnHist.returnResn" style="display: none;"></textarea>
	<input type="hidden" name="cnsulSttus" />
	<textarea name="hwpData" style="display: none;"></textarea>

<div class="contents_wrap">
	<div class="subtitle">
		<div class="lbtn"></div>
		<h2>기안작성</h2>
		<div class="rbtn "></div>
	</div>
	<div class="topbtngroup">
		<div class="fl">
<!-- 				<button type="button" class="btn" onClick="fncRegistSanctn();">결재선지정</button> -->
			<button type="button" class="btn_search width50 bgcolor13" onClick="fncList();">목록</button>
			<!-- <button type="button" class="btn" onClick="AppendRow()">AppendRow(줄 추가)</button> -->
		</div>
		<div class="fr">
			<button type="button" class="btn_search width80 bgcolor13" onClick="fncTmpRegistCnsul();">임시저장</button>
			<button type="button" class="btn_search width80 bgcolor13" onClick="fncPopApprovalRegistView();">결재요청</button>
		</div>
	</div>
	<div class="subcontents restart_subcontents">
		<div class="sidegroup fl">
			<div class="selectdocument">
				<div class="boxtitle">
					<h3>양식선택</h3>
				</div>
				<div class="jstreeWrap">
					<div id="jstree">
						<ul data-jstree='{"opened":true,"selected":true}'>
							<c:forEach var="formTy" items="${formTy }">
								<li id="${formTy.code }" data-jstree='{"type":"default","disabled":true}'>${formTy.codeNm }
									<ul>
									<c:forEach var="docForm" items="${docFormList }">
										<c:if test="${formTy.code eq docForm.formTy }">
											<c:choose>
												<c:when test="${docFormVO.docFormId eq docForm.docFormId }">
													<li id="${docForm.docFormId }" data-jstree='{"type":"file","selected":true,"disabled":true}'>${docForm.formSj }</li>
												</c:when>
												<c:otherwise>
													<li id="${docForm.docFormId }" data-jstree='{"type":"file","disabled":true}'>${docForm.formSj }</li>
												</c:otherwise>
											</c:choose>
										</c:if>
									</c:forEach>
									</ul>
								</li>
							</c:forEach>
						</ul>
					</div>
				</div>
			</div>
			<div class="signlist">
				<div class="boxtitle">
					<h3>결재선정보</h3>

					<button type="button" class="btn_search width100 bgcolor14 fr" onClick="fncRegistSanctn()">결재선지정</button>
				</div>
				<div class="signlistgroup">
					<table class="tablesignlist">
						<colgroup>
							<col class="width100p">
						</colgroup>
						<tbody>
							<tr>
								<th><i class="fa fa-user" aria-hidden="true"></i>&nbsp;&nbsp;결재자</th>
							</tr>
							<tr>
								<td id="SANCTNER"></td>
							</tr>
							<tr>
								<th><i class="fa fa-user" aria-hidden="true"></i>&nbsp;&nbsp;협조자</th>
							</tr>
							<tr>
								<td id="SPPRTR"></td>
							</tr>
							<tr>
								<th><i class="fa fa-user" aria-hidden="true"></i>&nbsp;&nbsp;참조자</th>
							</tr>
							<tr>
								<td id="CC"></td>
							</tr>
							<tr>
								<th><i class="fa fa-user" aria-hidden="true"></i>&nbsp;&nbsp;수신자</th>
							</tr>
							<tr>
								<td id="RCVER"></td>
							</tr>
						</tbody>
					</table>
				</div>
			</div>
			<div class="department">
				<span>겸직부서가 있을 시 부서를 선택함</span><br/>
				<select name="applcntId" class="selectText width200" onchange="fncChangeApplcntId(this);">
					<option value="${userVO.uniqId }" <c:if test="${userVO.uniqId eq param.applcntId }"> selected</c:if>>${userVO.orgnztNm }</option>
					<c:forEach var="item" items="${userVO.adbCtsList }">
						<option value="${item.ctsEsntlId }" <c:if test="${item.ctsEsntlId eq param.applcntId }"> selected</c:if>>${item.orgnztNm }</option>
					</c:forEach>
				</select>
			</div>
		</div>
		<!-- 작성문서정보 -->
		<div class="write_Area fr" id="write_Area">
			<!-- <OBJECT id="HwpCtrl" style="LEFT: 0px TOP: 0px" height="1000" width="90%" classid="CLSID:BD9C32DE-3155-4691-8972-097D53B10052">
			</OBJECT> -->
		</div>

	<!--하단메뉴1-->
	<div class="bottomspace fr">
		<table class="table_write">
			<colgroup>
				<col class="width200">
				<col class="widthauto">
			</colgroup>
			<tbody>
				<tr id="atchFile">
					<th style="border-top: none; font-size:1.3rem;">첨부파일</th>
					<td style="border-top: none;">
						<div class="inline egovComFileList_file_title">
							<input name="" id="egovComFileUploader" class="inputFile width250 atchFile" type="file">
<!-- 							<button type="button" class="btn fileplus" onclick="addAtchFile()">추가</button> -->
						</div>
						<div id="egovComFileList" class="egovComFileList_file_area">
							<c:forEach var="file" items="${resultData}">
								<c:if test="${file.key eq 'ATCH_FILE_ID' }">
									<c:import url="/pohangTP/inc/selectFileInfs.do" charEncoding="utf-8">
										<c:param name="param_atchFileId" value="${file.value}" />
										<c:param name="param_sp" value="Y" />
									</c:import>
									<c:if test="${empty file.value}">
								  		<input name="atchFileAt" type="hidden" value="N">
								  	</c:if>

								  	<c:if test="${not empty file.value}">
								  		<input name="atchFileAt" type="hidden" value="Y">
								  	</c:if>
								  	<input type="hidden" name="returnUrl" value="<c:url value='/efd/draft/DraftingTargetRegistView.do'/>" >
								</c:if>
							</c:forEach>
						</div>
					</td>
				</tr>
				<tr>
					<th>근거문서</th>
					<td id="TdBasisDoc">
						<button type="button" class="btn_search width50 bgcolor14" onClick="fncPopBasisDocList();">선택</button>
					</td>
				</tr>
			</tbody>
		</table>
	</div>
		</div>
	<!-- 하단메뉴2
 	<div class="bottombtngroup" style="margin-bottom:-83px;">
 		<div class="fl">
 			<button type="button" class="btn_search width50 bgcolor13" onClick="fncList();">목록</button>
 		</div>
 		<div class="fr">
 			<button type="button" class="btn_search width80 bgcolor13" onClick="fncTmpRegistCnsul();">임시저장</button>
 			<button type="button" class="btn_search width80 bgcolor13" onClick="fncPopApprovalRegistView();">결재요청</button>
 		</div>
 	</div>
	하단메뉴 -->
</div>

	<c:forEach var="item" items="${docFormParamVO}">
	<c:forEach var="v" items="${resultData}">
		<c:if test="${item.dbParam eq v.key}">
			<textarea name="${item.dbParam }" style="display:none;" >${v.value}</textarea>
			<div id="${item.dbParam }" style="display:none;">${v.value}</div>
		</c:if>
	</c:forEach>
	</c:forEach>

</form>
<!-- //컨텐츠영역 -->

<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/pohangTP/inc/rightMenu" />
