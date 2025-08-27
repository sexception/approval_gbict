<%@ page language="java" contentType="text/html; charset=utf-8" pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/gscc/inc/gsccHeader" />

<body>
	<div class="location_wrap">
		<div class="location">
			<span class="home"><img src="<c:url value='/images/gscc/homebtn01.png'/>" alt="홈"></span>&nbsp;&nbsp;&nbsp;&gt;&nbsp;&nbsp;&nbsp;<span>센터소개</span>&nbsp;&nbsp;&nbsp;&gt;&nbsp;&nbsp;&nbsp;<strong>찾아오시는
				길</strong>
		</div>
	</div>
	<div id="contents_wrap">
		<div id="contents">
			<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/gscc/inc/leftmenu01" />
			<div class="right_wrap">
				<div class="right_top01">
					<h3 class="rtop_title">찾아오시는 길</h3>
					<p class="rtop_subtxt">
						<strong>경북SW융합센터</strong>의 홈페이지에 방문해주신 여러분을 진심으로 환영합니다.
					</p>
				</div>
				<div class="subcontents">
					<h4>
						<strong>지도</strong>위치 안내
					</h4>
					<div class="space10"></div>
					<ul class="mapinfo">
						<li class="map_icon"><strong>주소</strong>&nbsp;&nbsp;(37668) 경상북도 포항시 남구 지곡로 394 포항테크노파크[제4벤처동]</li>
						<li class="tel_icon"><strong>전화번호</strong>&nbsp;&nbsp;054)233-2171</li>
					</ul>
					<div id="map" style="width: 100%; height: 400px;"></div>
					<script type="text/javascript" src="//apis.daum.net/maps/maps3.js?apikey=63dcfd6ab50520d5f9e0329a599b4916"></script>
					<script>
						var mapContainer = document.getElementById('map'), // 지도를 표시할 div 
						mapOption = {
							center : new daum.maps.LatLng(36.03650, 129.31526), // 지도의 중심좌표
							level : 3, // 지도의 확대 레벨
							mapTypeId : daum.maps.MapTypeId.HYBRID
						// 지도종류
						};

						var map = new daum.maps.Map(mapContainer, mapOption); // 지도를 생성합니다

						var imageSrc = "<c:url value='/images/gscc/mapmarker01.png'/>", // 마커이미지의 주소입니다    
						imggeSrc2 = "<c:url value='/images/gscc/mapmarker02.png'/>", imageSize = new daum.maps.Size(152, 26), // 마커이미지의 크기입니다
						imageSize2 = new daum.maps.Size(123, 25), // 마커이미지의 크기입니다
						imageOption = {
							offset : new daum.maps.Point(27, 69)
						}; // 마커이미지의 옵션입니다. 마커의 좌표와 일치시킬 이미지 안에서의 좌표를 설정합니다.

						// 마커의 이미지정보를 가지고 있는 마커이미지를 생성합니다
						var markerImage = new daum.maps.MarkerImage(imageSrc, imageSize, imageOption), markerImage2 = new daum.maps.MarkerImage(imggeSrc2, imageSize2, imageOption), markerPosition = new daum.maps.LatLng(
								36.03630, 129.31320), // 마커가 표시될 위치입니다
						markerPosition2 = new daum.maps.LatLng(36.03655, 129.31595); // 마커가 표시될 위치입니다

						// 마커를 생성합니다
						var marker = new daum.maps.Marker({
							position : markerPosition,
							image : markerImage
						// 마커이미지 설정 
						});

						var marker2 = new daum.maps.Marker({
							position : markerPosition2,
							image : markerImage2
						// 마커이미지 설정 
						});

						// 마커가 지도 위에 표시되도록 설정합니다
						marker.setMap(map);
						marker2.setMap(map);

						// 지도 타입 변경 컨트롤을 생성한다
						var mapTypeControl = new daum.maps.MapTypeControl();

						// 마우스 휠과 모바일 터치를 이용한 지도 확대, 축소를 막는다
						map.setZoomable(false);

						// 지도의 상단 우측에 지도 타입 변경 컨트롤을 추가한다
						map.addControl(mapTypeControl, daum.maps.ControlPosition.TOPRIGHT);

						// 지도에 확대 축소 컨트롤을 생성한다
						var zoomControl = new daum.maps.ZoomControl();

						// 지도의 우측에 확대 축소 컨트롤을 추가한다
						map.addControl(zoomControl, daum.maps.ControlPosition.RIGHT);
					</script>
					<div class="space60"></div>
					<h4>
						<strong>시외</strong>버스 터미널에서 오는 길
					</h4>
					<div class="space10"></div>
					<ul class="mapinfo2">
						<li>대구, 경북, 강원, 부산, 울산, 경남, 전남, 경기, 충청지역에서 시외버스 이용&nbsp;→&nbsp;포항도착<br>
						<br> <strong class="current">교통편</strong><br> · 버스 이용시 (30분 소요) - 포항시외버스터미널에서 105번(일반)버스 승차&nbsp;→&nbsp;포항공대 동문&nbsp;→&nbsp;효자그린 APT&nbsp;→&nbsp;패밀리마트 앞<br> · 택시 이용시 (8분 소요)
						</li>
					</ul>
					<div class="space60"></div>
					<h4>
						<strong>고속</strong>버스 터미널에서 오는 길
					</h4>
					<div class="space10"></div>
					<ul class="mapinfo2">
						<li>서울, 대전, 마산, 광주방면에서 고속버스 이용&nbsp;→&nbsp;포항도착<br>
						<br> <strong class="current">교통편</strong><br> · 버스이용시(50분 소요) - 고속버스터미널에서 107번(일반)버스 승차&nbsp;→&nbsp;포항시외버스터미널 하차&nbsp;→&nbsp;105번(일반)버스 승차&nbsp;→&nbsp;포항역&nbsp;→&nbsp;포항공대
							동문&nbsp;→&nbsp;효자그린 APT&nbsp;→&nbsp;패밀리마트 앞<br> · 택시 이용시 (20분 소요)
						</li>
					</ul>
					<div class="space60"></div>
					<h4>
						<strong>포항</strong>역에서 오는 길
					</h4>
					<div class="space10"></div>
					<ul class="mapinfo2">
						<li>서울, 대전, 마산, 광주방면에서 고속버스 이용&nbsp;→&nbsp;포항도착<br>
						<br> <strong class="current">교통편</strong><br> · 버스이용시(70분 소요) - 포항역에서 500번(간선)버스 승차&nbsp;→&nbsp;포항시외버스터미널 하차&nbsp;→&nbsp;105번(일반)버스 승차&nbsp;→&nbsp;포항공대동문&nbsp;→&nbsp;효자그린
							APT&nbsp;→&nbsp;패밀리마트 앞<br> · 택시 이용시 (15분 소요)
						</li>
					</ul>

				</div>
			</div>
		</div>
	</div>
</body>
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/gscc/inc/gsccFooter" />