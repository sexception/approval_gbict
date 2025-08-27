/**
 * 한글ActiveX Control js
 */
/**
 * 한글 Api 설정
 */
var vHwpCtrl;
var MinVersion = 0x0505010B;
var referrer =  document.referrer;

window.onresize = funLoad;

(function(){ // 외부 라이브러리와 충돌을 막고자 모듈화.
    // 브라우저 및 버전을 구하기 위한 변수들.
    'use strict';
    var agent = navigator.userAgent.toLowerCase(),
        name = navigator.appName,
        browser;
    
    // MS 계열 브라우저를 구분하기 위함.
    if(name === 'Microsoft Internet Explorer' || agent.indexOf('trident') > -1 || agent.indexOf('edge/') > -1) {
        browser = 'ie';
        if(name === 'Microsoft Internet Explorer') { // IE old version (IE 10 or Lower)
            agent = /msie ([0-9]{1,}[\.0-9]{0,})/.exec(agent);
            browser += parseInt(agent[1]);
        } else { // IE 11+
            if(agent.indexOf('trident') > -1) { // IE 11 
                browser += 11;
            } else if(agent.indexOf('edge/') > -1) { // Edge
                browser = 'edge';
            }
        }
    } else if(agent.indexOf('safari') > -1) { // Chrome or Safari
        if(agent.indexOf('opr') > -1) { // Opera
            browser = 'opera';
        } else if(agent.indexOf('chrome') > -1) { // Chrome
            browser = 'chrome';
        } else { // Safari
            browser = 'safari';
        }
    } else if(agent.indexOf('firefox') > -1) { // Firefox
        browser = 'firefox';
    }

    // IE: ie7~ie11, Edge: edge, Chrome: chrome, Firefox: firefox, Safari: safari, Opera: opera
    if( browser.indexOf('ie') == -1 ) {
    	alert('Internet Explorer 에서만 사용가능합니다.');
    	//location.href = referrer.split('?')[0];
    	location.href = referrer;
    }
}());

/* ********************************************************
 * 높이 재지정 함수
 ******************************************************** */
function funLoad() {
	var height = jQuery('#write_Area').height();
//	jQuery('#HwpCtrl').attr('height', height);
	if( jQuery('#HwpCtrl').attr('height') > 0 )	{
		jQuery('#HwpCtrl').height(height);
	}
}

/**
 * 한글Api 초기화
 * @function
 * @param {Object} form - 한글API OBJECT의 form 객체
 */
function InitHwpApi(form, isForm) {
	if( isForm ) {
		$('#write_Area').append('<OBJECT id="HwpCtrl" style="LEFT: 0px TOP: 0px" height="0" width="0" classid="CLSID:BD9C32DE-3155-4691-8972-097D53B10052"></OBJECT>');
	} else {
		$('#write_Area').append('<OBJECT id="HwpCtrl" style="LEFT: 0px TOP: 0px" height="1000" width="100%" classid="CLSID:BD9C32DE-3155-4691-8972-097D53B10052"></OBJECT>');
	}
	
	funLoad();
	
	vHwpCtrl = form.HwpCtrl;
	
	//vHwpCtrl.SetClientName("DEBUG");
	//vHwpCtrl.SetClientName("RELEASE");
	
	//툴바 초기화
	InitToolBarJS();
	
	//인증서 등록
	//vHwpCtrl.RegisterModule("FilePathCheckDLL", "FilePathCheckerModule");
	
	//버젼 확인
	CurVersion = vHwpCtrl.Version;
	if(CurVersion < MinVersion)
	{
		alert("HwpCtrl의 버젼이 낮아서 정상적으로 동작하지 않을 수 있습니다.\n"+
			"최신 버젼으로 업데이트하기를 권장합니다.\n\n"+
			"현재 버젼:" + CurVersion + "\n"+
			"권장 버젼:" + MinVersion + " 이상"			
			);
	}
	
	// 화면 확대 100%로 변경(기본은 폭맞춤)
	var dact = vHwpCtrl.CreateAction("ViewZoomNormal");
	var dset = dact.CreateSet();
	dact.Execute(dset);
	
	vHwpCtrl.EditMode = 0;
}
 
/**
 * 툴바 customize
 */
/*function InitToolBarJS() {
	vHwpCtrl.SetToolBar(0, "FilePreview, Print, Separator, Undo, Redo, Separator, Cut, Copy, Paste,"
	+"Separator, ParaNumberBullet, MultiColumn, SpellingCheck, HwpDic, Separator, PictureInsertDialog, MacroPlay1");
 
	vHwpCtrl.SetToolBar(1, "DrawObjCreatorLine, DrawObjCreatorRectangle, DrawObjCreatorEllipse,"
	+"DrawObjCreatorArc, DrawObjCreatorPolygon, DrawObjCreatorCurve, DrawObjTemplateLoad,"
	+"Separator, ShapeObjSelect, ShapeObjGroup, ShapeObjUngroup, Separator, ShapeObjBringToFront,"
	+"ShapeObjSendToBack, ShapeObjDialog, ShapeObjAttrDialog");
 
	vHwpCtrl.SetToolBar(2, "StyleCombo, CharShapeLanguage, CharShapeTypeFace, CharShapeHeight,"
	+"CharShapeBold, CharShapeItalic, CharShapeUnderline, ParagraphShapeAlignJustify, ParagraphShapeAlignLeft,"
	+"ParagraphShapeAlignCenter, ParagraphShapeAlignRight, Separator, ParaShapeLineSpacing,"
	+"ParagraphShapeDecreaseLeftMargin, ParagraphShapeIncreaseLeftMargin, ViewProperties");
	vHwpCtrl.ShowToolBar(true);
 
}*/

 
// 정의된툴바사용
function InitToolBarJS() {
		vHwpCtrl.SetToolBar(-1, "TOOLBAR_MENU");
		vHwpCtrl.SetToolBar(-1, "TOOLBAR_STANDARD");
		vHwpCtrl.SetToolBar(-1, "TOOLBAR_FORMAT");
		//vHwpCtrl.SetToolBar(-1, "TOOLBAR_DRAW");
		//vHwpCtrl.SetToolBar(-1, "TOOLBAR_TABLE");
		//vHwpCtrl.SetToolBar(-1, "TOOLBAR_IMAGE");
		//vHwpCtrl.SetToolBar(-1, "TOOLBAR_NUMBERBULLET");
		vHwpCtrl.ShowToolBar(true);
}


/**
 * 한글 파일 열기
 * @function
 * @param {String} atchFileId - 파일정보ID
 * @param {Integer} fileSn - 파일순번
 */
function fncHwpFileOpen(atchFileId, fileSn) {
	var pUrl = ctx+'/efd/HwpFileLoad.do?atchFileId='+atchFileId;
	if( fileSn != null ) {
		pUrl += '&fileSn='+fileSn;
	}
	jQuery.ajax({
		url: pUrl 
		, type: 'get'
	})
	.done(function(data) {
		if( data == "fail" ) {
			alert("문서를 가져오는 중 오류가 발생했습니다.\n관리자에게 문의바랍니다.");
		} else {
			InitHwpApi(document.cnsulVO, false);
			document.HwpCtrl.Clear(1);               //문서 내용 지움
			vHwpCtrl.SetTextFile(data, "HWP", "");
			vHwpCtrl.EditMode = 2;
		}
		callBackHwpFileOpen();
	})
	.fail(function(obj, status, errorMsg) {
		alert('정보를 가져오는 중 오류가 발생했습니다.\n관리자에게 문의바랍니다.');
	});
}

/**
 * 한글 파일 열기(폼양식용)
 * @function
 * @param {String} atchFileId - 파일정보ID
 * @param {Integer} fileSn - 파일순번
 */
function fncHwpFileOpenForm(atchFileId, fileSn) {
	var pUrl = ctx+'/efd/HwpFileLoad.do?atchFileId='+atchFileId;
	if( fileSn != null ) {
		pUrl += '&fileSn='+fileSn;
	}
	jQuery.ajax({
		url: pUrl 
		, type: 'get'
	})
	.done(function(data) {
		if( data == "fail" ) {
			alert("문서를 가져오는 중 오류가 발생했습니다.\n관리자에게 문의바랍니다.");
		} else {
			InitHwpApi(document.cnsulVO, true);
			document.HwpCtrl.Clear(1);               //문서 내용 지움
			vHwpCtrl.SetTextFile(data, "HWP", "");
			vHwpCtrl.EditMode = 2;
		}
		callBackHwpFileOpen();
	})
	.fail(function(obj, status, errorMsg) {
		alert('정보를 가져오는 중 오류가 발생했습니다.\n관리자에게 문의바랍니다.');
	});
}

/**
 * 기존 한글 파일에 위에 다른 파일을 추가시킴
 * @function
 * @param {String} atchFileId - 파일정보ID
 * @param {Integer} fileSn - 파일순번
 */
function fncHwpFileMergeUpper(atchFileId, fileSn) {
	vHwpCtrl.EditMode = 1;
	vHwpCtrl.MovePos(2);	//문서를 맨 처음으로 이동
	
	var pUrl = ctx+'/efd/HwpFileLoad.do?atchFileId='+atchFileId;
	if( fileSn != null ) {
		pUrl += '&fileSn='+fileSn;
	}
	jQuery.ajax({
		url: pUrl 
		, type: 'get'
	})
	.done(function(data) {
		if( data == "fail" ) {
			alert("문서를 가져오는 중 오류가 발생했습니다.\n관리자에게 문의바랍니다.");
		} else {
			//InitHwpApi(document.cnsulVO, false);
			vHwpCtrl.SetTextFile(data, "HWP", "insertfile");
			vHwpCtrl.EditMode = 2;
		}
		callBackHwpFileMergeUpper();
	})
	.fail(function(obj, status, errorMsg) {
		alert('정보를 가져오는 중 오류가 발생했습니다.\n관리자에게 문의바랍니다.');
	});
}


/**
 * 한글 파일 열기(읽기 전용)
 * @function
 * @param {String} atchFileId - 파일정보ID
 */
function fncHwpFileOpenReadOnly(atchFileId, fileSn) {
	var pUrl = ctx+'/efd/HwpFileLoad.do?atchFileId='+atchFileId;
	if( fileSn != null ) {
		pUrl += '&fileSn='+fileSn;
	}
	jQuery.ajax({
		url: pUrl 
		, type: 'get'
	})
	.done(function(data) {
		if( data == "fail" ) {
			alert("문서를 가져오는 중 오류가 발생했습니다.\n관리자에게 문의바랍니다.");
		} else {
			InitHwpApi(document.cnsulVO, false);
			document.HwpCtrl.Clear(1);               //문서 내용 지움
			vHwpCtrl.SetTextFile(data, "HWP", "");
			vHwpCtrl.EditMode = 0;
		} 
	})
	.fail(function(obj, status, errorMsg) {
		alert('정보를 가져오는 중 오류가 발생했습니다.\n관리자에게 문의바랍니다.');
	});
}

/**
 * 한글 파일 열기(읽기 전용)(폼양식용)
 * @function
 * @param {String} atchFileId - 파일정보ID
 */
function fncHwpFileOpenReadOnlyForm(atchFileId, fileSn) {
	var pUrl = ctx+'/efd/HwpFileLoad.do?atchFileId='+atchFileId;
	if( fileSn != null ) {
		pUrl += '&fileSn='+fileSn;
	}
	jQuery.ajax({
		url: pUrl 
		, type: 'get'
	})
	.done(function(data) {
		if( data == "fail" ) {
			alert("문서를 가져오는 중 오류가 발생했습니다.\n관리자에게 문의바랍니다.");
		} else {
			InitHwpApi(document.cnsulVO, true);
			document.HwpCtrl.Clear(1);               //문서 내용 지움
			vHwpCtrl.SetTextFile(data, "HWP", "");
			vHwpCtrl.EditMode = 0;
		} 
	})
	.fail(function(obj, status, errorMsg) {
		alert('정보를 가져오는 중 오류가 발생했습니다.\n관리자에게 문의바랍니다.');
	});
}

/**
 * 결재라인 초기화
 * @function
 */
function fncInitSanctnerLn() {
	// 결재라인 초기화 결재라인이 옆(가로)으로 일때
	vHwpCtrl.EditMode = 1;
	// 해당 필드명으로 커서 이동
	vHwpCtrl.MoveToField("결재", false, false, false);
	// 셀 내용만 지우기
	fncTableTextCell("결재", 10);
	
	/*// 결재라인 초기화 새로용
	vHwpCtrl.MoveToField("결재", false, false, false);
	// 오른쪽으로 셀 이동
	vHwpCtrl.Run("TableRightCell");
	fncTableTextCell("결재", 7);
	vHwpCtrl.MoveToField("결재", false, false, false);
	// 오른쪽으로 셀 이동
	vHwpCtrl.Run("TableRightCell");
	// 아래쪽으로 셀 이동
	vHwpCtrl.Run("TableLowerCell");
	fncTableTextCell("결재", 7);*/
	
	// 협조라인 초기화
	vHwpCtrl.MoveToField("협조", false, false, false);
	// 오른쪽으로 셀 이동
	vHwpCtrl.Run("TableRightCell");
	fncTableTextCell("협조", 7);
	vHwpCtrl.MoveToField("협조", false, false, false);
	// 오른쪽으로 셀 이동
	vHwpCtrl.Run("TableRightCell");
	// 아래쪽으로 셀 이동
	vHwpCtrl.Run("TableLowerCell");
	fncTableTextCell("협조", 7);
	
	// 참조라인 초기화
	vHwpCtrl.MoveToField("참조", false, false, false);
	// 오른쪽으로 셀 이동
	vHwpCtrl.Run("TableRightCell");
	fncTableTextCell("참조", 7);
	vHwpCtrl.MoveToField("참조", false, false, false);
	// 오른쪽으로 셀 이동
	vHwpCtrl.Run("TableRightCell");
	// 아래쪽으로 셀 이동
	vHwpCtrl.Run("TableLowerCell");
	fncTableTextCell("참조", 7);
	
	vHwpCtrl.EditMode = 2;
}


/**
 * 결재라인 설정
 * @function
 * @param {String} FirstCellName - 셀의 필드이름
 */
function fncSetApprover(FirstCellName, data) {
	
	vHwpCtrl.EditMode = 1;
	vHwpCtrl.MoveToField(FirstCellName, false, false, false);
	
	if (vHwpCtrl.ParentCtrl.CtrlID == "tbl") // 테이블 내에 커서가 있는가?
	{
		var size;
		var dact = vHwpCtrl.CreateAction("InsertText");
		var dset = dact.CreateSet();
		size = data.length;
		for( var i = 0; i < size; i++) {
			// 내용 삽입
			dset.SetItem("Text", data[i].loginVO.rspofcNm);
			dact.Execute(dset);
			
			// 오른쪽으로 셀 이동
			vHwpCtrl.Run("TableRightCell");
			
			// 내용 삽입(성명이 들어가며 결재시 사인이 들어감)
			dset.SetItem("Text", data[i].loginVO.name);
			dact.Execute(dset);
			
			// 필드이름 설정
			vHwpCtrl.SetCurFieldName(data[i].sanctnOrdr + data[i].sanctnerId, 1, 0, 0);
			
			// 오른족으로 셀 이동
			vHwpCtrl.Run("TableRightCell");
		}
		//vHwpCtrl.MovePos(3);	//문서 끝으로 캐럿이동
		vHwpCtrl.EditMode = 2;
		return true;
	}
	else
	{
		if (_DEBUG)
			alert("현재 커서의 위치가 표의 내부가 아님.");
		vHwpCtrl.EditMode = 2;
		return false;
	}
}

/**
 * 결재라인 설정(협조, 참조)
 * @function
 * @param {String} FirstCellName - 셀의 필드이름
 */
function fncSetApproverOther(FirstCellName, data) {
	
	vHwpCtrl.EditMode = 1;
	vHwpCtrl.MoveToField(FirstCellName, false, false, false);
	// 오른쪽으로 셀 이동
	vHwpCtrl.Run("TableRightCell");
	
	if (vHwpCtrl.ParentCtrl.CtrlID == "tbl") // 테이블 내에 커서가 있는가?
	{
		var size;
		var dact = vHwpCtrl.CreateAction("InsertText");
		var dset = dact.CreateSet();
		size = data.length;
		for( var i = 0; i < size; i++) {
			// 내용 삽입
			dset.SetItem("Text", data[i].loginVO.rspofcNm);
			dact.Execute(dset);
			
			// 아래쪽으로 셀 이동
			vHwpCtrl.Run("TableLowerCell");
			
			// 내용 삽입(성명이 들어가며 결재시 사인이 들어감)
			dset.SetItem("Text", data[i].loginVO.name);
			dact.Execute(dset);
			
			// 필드이름 설정
			vHwpCtrl.SetCurFieldName(data[i].sanctnOrdr + data[i].sanctnerId, 1, 0, 0);
			
			// 오른족으로 셀 이동
			vHwpCtrl.Run("TableRightCell");
			// 위족으로 셀 이동
			vHwpCtrl.Run("TableUpperCell");
		}
		//vHwpCtrl.MovePos(3);	//문서 끝으로 캐럿이동
		vHwpCtrl.EditMode = 2;
		return true;
	}
	else
	{
		if (_DEBUG)
			alert("현재 커서의 위치가 표의 내부가 아님.");
		vHwpCtrl.EditMode = 2;
		return false;
	}
}

/**
 * 셀 내용만 지우기
 * @function
 * @param {String} FirstCellName - 셀의 필드이름, SplitSize - 나눌 갯수
 */
function fncTableTextCell(FirstCellName, SplitSize) {
	for( var i = 1; i < SplitSize; i++) {
		vHwpCtrl.Run("SelectAll");			// 셀 선택
		vHwpCtrl.Run("Delete");				// 셀 내용 삭제
		// 오른쪽으로 셀 이동
		vHwpCtrl.Run("TableRightCell");
	}
}

/**
 * 셀 나누기
 * @function
 * @param {String} FirstCellName - 셀의 필드이름, SplitSize - 나눌 갯수
 */
function fncTableSpliteCell(FirstCellName, SplitSize) {
	if (vHwpCtrl.MoveToField(FirstCellName, false, false, false))
	{
		vHwpCtrl.Run("TableCellBlockRow");	// 줄 전체 블록 지정
		vHwpCtrl.Run("TableMergeCell");		// 셀 합치기
		vHwpCtrl.Run("SelectAll");			// 셀 선택
		vHwpCtrl.Run("Delete");				// 셀 내용 삭제
		var dact = vHwpCtrl.CreateAction("TableSplitCell");	// 셀 나누기
		var dset = dact.CreateSet();
		dset.SetItem("Cols", SplitSize);
		dact.Execute(dset);
		
		vHwpCtrl.MoveToField(FirstCellName, false, false, false);
		
		return true;
	}
	else
	{
		if (_DEBUG)
			alert("셀필드(" + FirstCellName +")가 존재하지 않습니다.");
		return false;
	}
}

/**
 * 해당 셀에 이미지를 삽입한다.
 * @param field 셀의 필드 이름
 * @param path 이미지 경로
 */
function fncInsertPicture(field, path) {
	// 셀에 그림을 넣기 전에, 셀의 내용을 전부 지운다.
	vHwpCtrl.MoveToField(FirstCellName, false, true, false);
	vHwpCtrl.Run("SelectAll");
	vHwpCtrl.Run("Delete");
	vHwpCtrl.InsertPicture(path, true, 1, false, false, 0, 10, 10);
	//vHwpCtrl.MovePos(3);	//문서 끝으로 캐럿이동
}

/**
 * 기안한다. 아직 수정 필요
 * @param FirstCellName
 * @returns {Boolean}
 */
function PutApprove(FirstCellName, imagePath, text, otherImages) {
	if (vHwpCtrl.MoveToField(FirstCellName, false, false, false))
	{
		vHwpCtrl.EditMode = 1;
		// 셀에 그림을 넣기 전에, 셀의 내용을 전부 지운다.
		vHwpCtrl.MoveToField(FirstCellName, false, true, false);
		vHwpCtrl.Run("SelectAll");
		vHwpCtrl.Run("Delete");
		
		if( text != "" ) {
			vHwpCtrl.PutFieldText(FirstCellName, text);	// 대결 후열 텍스트 삽입용
		}
		
		vHwpCtrl.MoveToField(FirstCellName, false, true, false);
		vHwpCtrl.Run("MoveListBegin");
		if( otherImages != "" ) {	// 대결 후열 이미지 삽입
			vHwpCtrl.InsertPicture(otherImages, true, 1, false, false, 0, 4, 5);
		}
		
		vHwpCtrl.Run("MoveListEnd");
		vHwpCtrl.InsertPicture(imagePath, true, 3, false, false, 0, 15, 15);
		vHwpCtrl.EditMode = 2;
		return true;
	}
	/*else
	{
		if (_DEBUG)
			alert("셀필드(" + FirstCellName +")가 존재하지 않습니다.");
		return false;
	}*/
}

/*  해당 테이블의 마지막 행에 이어서 행을 추가한다.*/
/*  FirstCellName : 표의 첫번째 행, 첫번째 열의 셀필드 명.*/
function TableAppendRow(FirstCellName)
{
	if (vHwpCtrl.MoveToField(FirstCellName, false, false, false))
	{
		vHwpCtrl.EditMode = 1;
		vHwpCtrl.Run("TableCellBlock");
		vHwpCtrl.Run("TableColPageDown");
		vHwpCtrl.Run("Cancel");
		vHwpCtrl.Run("TableAppendRow");
		vHwpCtrl.EditMode = 2;
		return true;
	}
	else
	{
		if (_DEBUG)
			alert("셀필드(" + FirstCellName +")가 존재하지 않습니다.");
		return false;
	}
}

/*  해당 테이블의 마지막 행에 행을 삭제한다.*/
/*  FirstCellName : 표의 첫번째 행, 첫번째 열의 셀필드 명.*/
function TableDeleteRow(FirstCellName)
{
	if (vHwpCtrl.MoveToField(FirstCellName, false, false, false))
	{
		vHwpCtrl.EditMode = 1;
		vHwpCtrl.Run("TableCellBlock");
		vHwpCtrl.Run("TableColPageDown");
		vHwpCtrl.Run("Cancel");
		vHwpCtrl.Run("TableDeleteRow");
		vHwpCtrl.EditMode = 2;
		return true;
	}
	else
	{
		if (_DEBUG)
			alert("셀필드(" + FirstCellName +")가 존재하지 않습니다.");
		return false;
	}
}
 
/*  현재 커서위치부터 행의 마지막까지 text를 추가한다.*/
/*  ColumnArray : 삽입할 text배열*/
function TableColumnContents(ColumnArray)
{
	if (vHwpCtrl.ParentCtrl.CtrlID == "tbl") /*  테이블 내에 커서가 있는가?*/
	{
		vHwpCtrl.EditMode = 1;
		var i;
		var size;
		var dact = vHwpCtrl.CreateAction("InsertText");
		var dset = dact.CreateSet();
		size = ColumnArray.length;
		for (i = 0;i < size; i++)
		{
			vHwpCtrl.Run("SelectAll");			// 셀 선택
			vHwpCtrl.Run("Delete");				// 셀 내용 삭제
			
			dset.SetItem("Text", ColumnArray[i]);
			dact.Execute(dset);
			vHwpCtrl.Run("TableRightCell");
		}
		vHwpCtrl.EditMode = 2;
		return true;
	}
	else
	{
		if (_DEBUG)
			alert("현재 커서의 위치가 표의 내부가 아님.");
		return false;
	}
}
 
/*  표에 마지막 행을 추가하고, 내용을 채운다.*/
function TableAppendRowContents(FirstCellName, ColumnArray)
{
	if(TableAppendRow(FirstCellName))
		TableColumnContents(ColumnArray);
}

//콤마찍기
function comma(str) {
	if( str == '' ) {
		return 0;
	}
    str = String(str);
    return str.replace(/(\d)(?=(?:\d{3})+(?!\d))/g, '$1,');
}
//콤마풀기
function uncomma(str) {
    str = String(str);
    return parseInt(str.replace(/[^\d]+/g, ''));
}
function inputNumberFormat(obj) {
	if( obj.value == '' ) {
		return obj.value = 0;
	}
    obj.value = comma(uncomma(obj.value));
}
// 달력 반복일때 가능하게 수정
function fncCalendarMulti(obj, form) {
	fn_egov_NormalCalendar(form, jQuery(obj).prev().get(0), jQuery(obj).prev().get(0));
}
// 금액 한글변환
function viewKorean(num) {	
    var hanA = new Array("","일","이","삼","사","오","육","칠","팔","구","십");
    var danA = new Array("","십","백","천","","십","백","천","","십","백","천","","십","백","천");
    var result = "";
	for(i=0; i<num.length; i++) {		
		str = "";
		han = hanA[num.charAt(num.length-(i+1))];
		if(han != "")
			str += han+danA[i];
		if(i == 4) str += "만";
		if(i == 8) str += "억";
		if(i == 12) str += "조";
		result = str + result;
	}
	if(num != 0)
		result = result + "원";
    return "금" + result + "정";
}

/**
 * 한글 파일 열기(읽기 전용)(인쇄용)
 * @function
 * @param {String} cnsulId - 품의정보ID
 */
function fncHwpFileOpenPrint(cnsulId) {
	var pUrl = ctx+'/efd/HwpFileLoadWithCnsul.do?cnsulId='+cnsulId;
	jQuery.ajax({
		url: pUrl 
		, type: 'get'
	})
	.done(function(data) {
		if( data == "fail" ) {
			alert("문서를 가져오는 중 오류가 발생했습니다.\n관리자에게 문의바랍니다.");
		} else {
			InitHwpApi(document.cnsulVO, true);
			document.HwpCtrl.Clear(1);               //문서 내용 지움
			vHwpCtrl.SetTextFile(data, "HWP", "");
			vHwpCtrl.EditMode = 0;
		} 
		callBackHwpFileOpen();
	})
	.fail(function(obj, status, errorMsg) {
		alert('정보를 가져오는 중 오류가 발생했습니다.\n관리자에게 문의바랍니다.');
	});
}