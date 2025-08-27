
	
	/********************************************start of career**************************************************/
	//경력 등록/수정 팝업
	function fn_evlMfcmmPopupCareerWrite(i) {

		if(i == 2){
      	 	if($(":checkbox[name='CareerCheck']:checked").length==0){
    	   	    alert("수정할 항목을 하나이상 체크해주세요.");
       	    return;
       	  }
      	 	if($(":checkbox[name='CareerCheck']:checked").length > 1 ){
    	   	    alert("수정할 항목을 하나만 체크해주세요.");
       	    return;
       	  }
      	
        $(":checkbox[name='CareerCheck']:checked").each(function(pi,po){
  		  document.subForm.careerSeq.value = po.value;
  		  console.log(document.subForm.careerSeq.value);
  		 });
        }

    	var pop_title = "경력 등록" ;
		var status = "height=550,width=850,left=200,top=100,resizable=no,scrollbars=yes,toolbar=no,menubar=no,location=no,directories=no, status=no";
        window.open("", pop_title,status);
        
        var frmData = document.subForm;
        frmData.target = pop_title;
        frmData.action = "<c:url value='/pohangTp/TbSpmg/evlMfcmm/evlMfcmmPopupCareerWrite.do'/>";
         
        frmData.submit() ;
	}
	
	//경력 상세보기 팝업
	function fn_CareerDetailView(i){
		var url = "<c:url value='/pohangTp/TbSpmg/evlMfcmm/evlMfcmmPopupCareerView.do'/>?acdmcrSeq=" + i;
		window.open(url , 'popup',
		'height=465,width=850,left=200,top=100,resizable=no,scrollbars=yes,toolbar=no,menubar=no,location=no,directories=no, status=no');
	}
	//경력 선택 값 삭제
	function fn_evlMfcmmPopupCareerDelete(){
	if( $(":checkbox[name='CareerCheck']:checked").length==0 ){
	    alert("삭제할 항목을 하나이상 체크해주세요.");
	    return;
	  }
	if(confirm("삭제하시겠습니까?"))
		{
		  $(":checkbox[name='CareerCheck']:checked").each(function(pi,po){
			  document.subForm.careerSeq.value = po.value;
			  console.log(document.subForm.careerSeq.value);
			  document.subForm.action = "<c:url value='/pohangTp/TbSpmg/evlMfcmm/evlMfcmmPopupCareerDelete.do'/>";
//			  document.subForm.submit() ;
			 });
		}
	}
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	
	/********************************************end of career**************************************************/
	
	
	
	
	
	
	
	
	
	
	
	
	
	/********************************************start of Acdmcr**************************************************/

	//학력 등록/수정 팝업
	function fn_evlMfcmmPopupAcdmcrWrite(i) {

		if(i == 2){
      	 	if($(":checkbox[name='AcdmcrCheck']:checked").length==0){
    	   	    alert("수정할 항목을 하나이상 체크해주세요.");
       	    return;
       	  }
      	 	if($(":checkbox[name='AcdmcrCheck']:checked").length > 1 ){
    	   	    alert("수정할 항목을 하나만 체크해주세요.");
       	    return;
       	  }
      	
        $(":checkbox[name='AcdmcrCheck']:checked").each(function(pi,po){
  		  document.subForm.acdmcrSeq.value = po.value;
  		  console.log(document.subForm.acdmcrSeq.value);
  		 });
        }

    	var pop_title = "학력 등록" ;
		var status = "height=550,width=850,left=200,top=100,resizable=no,scrollbars=yes,toolbar=no,menubar=no,location=no,directories=no, status=no";
        window.open("", pop_title,status);
        
        var frmData = document.subForm;
        frmData.target = pop_title;
        frmData.action = "<c:url value='/pohangTp/TbSpmg/evlMfcmm/evlMfcmmPopupAcdmcrWrite.do'/>";
         
        frmData.submit() ;
	}
	
	//학력 상세보기 팝업
	function fn_AcdmcrDetailView(i){
		var url = "<c:url value='/pohangTp/TbSpmg/evlMfcmm/evlMfcmmPopupAcdmcrView.do'/>?acdmcrSeq=" + i;
		window.open(url , 'popup',
		'height=465,width=850,left=200,top=100,resizable=no,scrollbars=yes,toolbar=no,menubar=no,location=no,directories=no, status=no');
	}
	//학력 선택 값 삭제
	function fn_evlMfcmmPopupAcdmcrDelete(){
	if( $(":checkbox[name='AcdmcrCheck']:checked").length==0 ){
	    alert("삭제할 항목을 하나이상 체크해주세요.");
	    return;
	  }
	  $(":checkbox[name='AcdmcrCheck']:checked").each(function(pi,po){
		  document.subForm.acdmcrSeq.value = po.value;
		  console.log(document.subForm.acdmcrSeq.value);
		  document.subForm.action = "<c:url value='/pohangTp/TbSpmg/evlMfcmm/evlMfcmmPopupAcdmcrDelete.do'/>";
		  document.subForm.submit() ;
		 });
	}
	/********************************************end of Acdmcr**************************************************/
