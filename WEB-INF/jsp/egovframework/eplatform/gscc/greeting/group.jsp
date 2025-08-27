<%@ page language="java" contentType="text/html; charset=utf-8"
	pageEncoding="utf-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<c:import
	url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/gscc/inc/gsccHeader" />

<body>
	<div class="location_wrap">
		<div class="location">
			<span class="home"><img
				src="<c:url value='/images/gscc/homebtn01.png'/>" alt="홈"></span>&nbsp;&nbsp;&nbsp;&gt;&nbsp;&nbsp;&nbsp;<span>센터소개</span>&nbsp;&nbsp;&nbsp;&gt;&nbsp;&nbsp;&nbsp;<strong>조직도</strong>
		</div>
	</div>
	<div id="contents_wrap">
		<div id="contents">
			<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/gscc/inc/leftmenu01" />

			<div class="right_wrap">
				<div class="right_top01">
					<h3 class="rtop_title">조직도</h3>
					<p class="rtop_subtxt">
						<strong>경북SW융합센터</strong>의 홈페이지에 방문해주신 여러분을 진심으로 환영합니다.
					</p>
				</div>
				<div class="subcontents">
					<img src="<c:url value='/images/gscc/group.png'/>" alt="조직도">
					<div class="space60"></div>
					<table class="tablelist nohover">
						<colgroup>
							<col class="width300">
							<col class="width120">
							<col class="width120">
							<col class="width300">
						</colgroup>
						<thead>
							<tr>
								<th>직급</th>
								<th>이름</th>
								<th>연락처</th>
								<th>담당 업무</th>
							</tr>
						</thead>
						<tbody>
							<!--<tr>
								<td>센터장</td>
								<td>이무순</td>
								<td>223-2231</td>
								<td>경북SW융합센터 업무 총괄</td>
							</tr>-->
							<tr>
								<td>클러스터사업팀장</td>
								<td>박수영</td>
								<td>223-2181</td>
								<td>클러스터사업팀 업무 총괄</td>
							</tr>
							<tr>
								<td rowspan="6">
								<td>박대규</td>
								<td>223-2182</td>
								<td>경북SW융합클러스터사업 총괄</td>
							</tr>
							<tr>
								<td>김효진</td>
								<td>223-2183</td>
								<td>경북SW융합클러스터사업 담당</td>
							</tr>
							<tr>
								<td>하주형</td>
								<td>223-2184</td>
								<td>SW융합기술고도화 기술개발사업 담당</td>
							</tr>
							<tr>
								<td>최석신</td>
								<td>223-2186</td>
								<td>경북SW융합클러스터사업 담당</td>
							</tr>
							<tr>
								<td>하정욱</td>
								<td>223-2187</td>
								<td>경북SW융합클러스터사업 담당</td>
							</tr>
							<tr>
								<td>신세미</td>
								<td>223-2188</td>
								<td>경북SW융합클러스터사업 담당</td>
							</tr>
							<!--<tr>
								<td>박은성</td>
								<td>223-2296</td>
								<td>지역SW성장지원사업 담당</td>
							</tr>
							<tr>
								<td>박종근</td>
								<td>223-2297</td>
								<td>경북SW융합클러스터사업 담당</td>
							</tr>-->
							<tr>
								<td>SW산업진흥팀장</td>
								<td>박진석</td>
								<td>223-2171</td>
								<td>SW산업진흥팀 업무 총괄</td>
							</tr>
							<tr>
								<td rowspan="6"></td>
								<td>오은진</td>
								<td>223-2172</td>
								<td>지역SW융합제품상용화지원사업, 지역SW성장사업 담당</td>
							</tr>
							<tr>
								<td>김현숙</td>
								<td>223-2173</td>
								<td>포항 SW지원센터 운영, 사업정산 담당</td>
							</tr>
							<tr>
								<td>김보미</td>
								<td>223-2174</td>
								<td>경북SW융합센터 회계 및 예산 담당</td>
							</tr>
							<tr>
								<td>김영환</td>
								<td>223-2175</td>
								<td>지역SW성장사업 담당</td>
							</tr>
							<tr>
								<td>현용환</td>
								<td>223-2176</td>
								<td>SW융합기술고도화 기술개발사업 담당</td>
							</tr>
						</tbody>
					</table>
				</div>
			</div>
		</div>
	</div>
</body>
<c:import url="/sec/rnc/EgovPageLink.do?link=egovframework/eplatform/gscc/inc/gsccFooter" />
