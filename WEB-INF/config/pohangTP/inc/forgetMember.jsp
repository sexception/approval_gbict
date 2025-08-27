<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!doctype html>
<html lang="ko">
<head>
<meta charset="UTF-8">
<meta http-equiv="X-UA-Compatible" content="IE=Edge" />

<title>아이디/비밀번호찾기</title>
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/company/common.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/company/board.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/company/popup.css'/>">
<link rel="stylesheet" type="text/css" href="<c:url value='/css/pohangTp/company/font-awesome.min.css'/>">
<script type="text/javascript" src="<c:url value='/js/jquery-2.0.0.min.js' />"></script>

<script type="text/javascript">
	function checkNull() {
		if ($("#name").val() == '') {
			alert("사용자명을 입력해주세요.");
			$("#name").focus();
			return false;
		} else if ($("#endTelNo").val() == '') {
			alert("휴대폰 번호를 입력해주세요.");
			$("#endTelNo").focus();
			return false;
		} else if ($("#email").val() == '') {
			alert("이메일 주소를 입력해주세요.");
			$("#email").focus();
			return false;
		} else {
			return true;
		}

	}

	function sendMail() {
		if (checkNull()) {
			var formData = $("#subForm").serialize();
			$.ajax({
				url : "<c:url value='/pohangTp/forgetId.do'/>",
				data : formData,
				contentType : 'application/x-www-form-urlencoded; charset=UTF-8',
				dataType : 'json',
				type : 'POST',
				success : function(data) {
					console.log(data.msg + "\n" + data.esntlId);
					alert(data.msg);
					if (data.flag == 0) {
						var inputs = document.getElementsByTagName('input');
						for (var i = 0; i < inputs.length; i++) {
							switch (inputs[i].type) {
							// case 'hidden':
							case 'text':
								inputs[i].value = '';
								break;
							}
						}
					}
				},
				beforeSend : function() {
					$('.wrap-loading').removeClass('display-none');
					$('.wrap-loading').css("z-index", "999999");
				},
				complete : function() {
					$('.wrap-loading').addClass('display-none');

				},
				error : function(request, status, error) {
					//alert("code:" + request.status + "\n" + "message:" + request.responseText + "\n" + "error:" + error);
				}
			});
		}
	}
	function autoHypenPhone(obj){
		var str = obj.value;	
		str = str.replace(/[^0-9]/g, '');
		var tmp = '';
		if( str.length < 4){
			tmp = str;
		}else if(str.length < 7){
			tmp += str.substr(0, 3);
			tmp += '-';
			tmp += str.substr(3);
		}else if(str.length < 11){
			tmp += str.substr(0, 3);
			tmp += '-';
			tmp += str.substr(3, 3);
			tmp += '-';
			tmp += str.substr(6);
		}else{				
			tmp += str.substr(0, 3);
			tmp += '-';
			tmp += str.substr(3, 4);
			tmp += '-';
			tmp += str.substr(7);
		}
		obj.value = tmp;
	}
</script>

</head>


<body>
	<div class="popupwrap">
		<h3 class="subtitle2">
			<i class="fa fa-th-large" aria-hidden="true"></i>아이디 / 비밀번호 찾기
		</h3>
		<div class="popuptxt">가입시 입력한 메일주소를 입력하세요. 해당 메일로 아이디와 임시비밀번호를 발송해 드립니다.</div>
		<div class="space20"></div>
		<div class="wrap-loading display-none">
			<div>
				<img src="<c:url value='/images/pohangTp/company/loading.gif'/> " />
			</div>
		</div>
		<form id="subForm" method="post">
		<input type="hidden" name="userSe" value="USR"/>
			<table class="tablewrite">
				<colgroup>
					<col class="width150">
					<col>
				</colgroup>
				<tbody>
					<tr>
						<th>사용자명<i class="fa fa-check" aria-hidden="true"></i></th>
						<td>
							<input type="text" class="inputText width100p" name="name" id="name">
						</td>
					</tr>
					<tr>
						<th>휴대폰번호<i class="fa fa-check" aria-hidden="true"></i></th>
						<td>
							<input type="text" oninput="autoHypenPhone(this)" class="inputText width100p" name="endTelNo" id="endTelNo">
						</td>
					</tr>
					<tr>
						<th>이메일 주소<i class="fa fa-check" aria-hidden="true"></i></th>
						<td>
							<input type="text" class="inputText width100p" name="email" id="email">
						</td>
					</tr>
				</tbody>
			</table>
		</form>
		<div class="popupbtngroup">
			<div class="fr">
				<button type="button" class="btn" onClick="javascript:sendMail();">발송요청</button>
			</div>
		</div>
	</div>
</body>
</html>