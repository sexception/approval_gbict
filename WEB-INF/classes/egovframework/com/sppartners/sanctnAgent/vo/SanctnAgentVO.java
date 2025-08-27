package egovframework.com.sppartners.sanctnAgent.vo;

import java.io.Serializable;

import egovframework.com.sppartners.efd.service.SanctnAgent;

public class SanctnAgentVO extends SanctnAgent implements Serializable {

	private static final long serialVersionUID = 1L;

	/**
	 * 대결자 고유 아이디
	 */
	private String sanctnAgentId;

	/**
	 * 등록자 ID
	 */
	private String selfId;

	/**
	 * 등록자 이름
	 */
	private String selfNm;

	/**
	 * 대결자 아이디
	 */
	private String agentId;

	/**
	 * 대결시작유무
	 */
	private String agentAt;

	/**
	 * 대결자 이름
	 */
	private String agentNm;

	/**
	 * 팀장 및 상위 부서장 아이디
	 */
	private String departmentHeadId;

	/**
	 * 팀장 및 상위 부서장 이름
	 */
	private String departmentHeadNm;

	/**
	 * 결재상태 1:대결자 승인, 2:결재자(팀장, 부서장) 승인, 3:최종승인.
	 */
	private String status = "0";

	/**
	 * 담당자 결재시점
	 */
	private String chargerPnttm;

	/**
	 * 결재시점
	 */
	private String sanctnPnttm;

	/**
	 * 대결시작일시
	 */
	private String agentSDate;

	/**
	 * 대결종료일시
	 */
	private String agentEDate;

	/**
	 * 등록 일자
	 */
	private String createDate;

	/** 페이징 사용 유무 */
	private String pagingAt = "Y";

	/** 검색조건 */
	private String searchCondition = "";

	/** 검색Keyword */
	private String searchKeyword = "";

	/** 검색 년도 */
	private String searchYear = "0";

	/** 검색 월 */
	private String searchMonth = "0";

	/** 페이지갯수 */
	private int pageUnit = 20;

	/** 페이지사이즈 */
	private int pageSize = 10;

	/** 현재페이지 */
	private int pageIndex = 1;

	/** firstIndex */
	private int firstIndex = 1;

	/** lastIndex */
	private int lastIndex = 1;

	/** recordCountPerPage */
	private int recordCountPerPage = 10;

	public String getSanctnAgentId() {
		return sanctnAgentId;
	}

	public void setSanctnAgentId(String sanctnAgentId) {
		this.sanctnAgentId = sanctnAgentId;
	}

	public String getSelfId() {
		return selfId;
	}

	public void setSelfId(String selfId) {
		this.selfId = selfId;
	}

	public String getSelfNm() {
		return selfNm;
	}

	public void setSelfNm(String selfNm) {
		this.selfNm = selfNm;
	}

	public String getAgentId() {
		return agentId;
	}

	public void setAgentId(String agentId) {
		this.agentId = agentId;
	}

	public String getAgentNm() {
		return agentNm;
	}

	public void setAgentNm(String agentNm) {
		this.agentNm = agentNm;
	}

	public String getAgentSDate() {
		return agentSDate;
	}

	public void setAgentSDate(String agentSDate) {
		this.agentSDate = agentSDate;
	}

	public String getAgentEDate() {
		return agentEDate;
	}

	public void setAgentEDate(String agentEDate) {
		this.agentEDate = agentEDate;
	}

	public String getCreateDate() {
		return createDate;
	}

	public void setCreateDate(String createDate) {
		this.createDate = createDate;
	}

	public String getPagingAt() {
		return pagingAt;
	}

	public void setPagingAt(String pagingAt) {
		this.pagingAt = pagingAt;
	}

	public String getSearchCondition() {
		return searchCondition;
	}

	public void setSearchCondition(String searchCondition) {
		this.searchCondition = searchCondition;
	}

	public String getSearchKeyword() {
		return searchKeyword;
	}

	public void setSearchKeyword(String searchKeyword) {
		this.searchKeyword = searchKeyword;
	}

	public String getSearchYear() {
		return searchYear;
	}

	public void setSearchYear(String searchYear) {
		this.searchYear = searchYear;
	}

	public String getSearchMonth() {
		return searchMonth;
	}

	public void setSearchMonth(String searchMonth) {
		this.searchMonth = searchMonth;
	}

	public int getPageUnit() {
		return pageUnit;
	}

	public void setPageUnit(int pageUnit) {
		this.pageUnit = pageUnit;
	}

	public int getPageSize() {
		return pageSize;
	}

	public void setPageSize(int pageSize) {
		this.pageSize = pageSize;
	}

	public int getPageIndex() {
		return pageIndex;
	}

	public void setPageIndex(int pageIndex) {
		this.pageIndex = pageIndex;
	}

	public int getFirstIndex() {
		return firstIndex;
	}

	public void setFirstIndex(int firstIndex) {
		this.firstIndex = firstIndex;
	}

	public int getLastIndex() {
		return lastIndex;
	}

	public void setLastIndex(int lastIndex) {
		this.lastIndex = lastIndex;
	}

	public int getRecordCountPerPage() {
		return recordCountPerPage;
	}

	public void setRecordCountPerPage(int recordCountPerPage) {
		this.recordCountPerPage = recordCountPerPage;
	}

	public String getStatus() {
		return status;
	}

	public void setStatus(String status) {
		this.status = status;
	}

	public String getChargerPnttm() {
		return chargerPnttm;
	}

	public void setChargerPnttm(String chargerPnttm) {
		this.chargerPnttm = chargerPnttm;
	}

	public String getSanctnPnttm() {
		return sanctnPnttm;
	}

	public void setSanctnPnttm(String sanctnPnttm) {
		this.sanctnPnttm = sanctnPnttm;
	}

	public String getDepartmentHeadId() {
		return departmentHeadId;
	}

	public void setDepartmentHeadId(String departmentHeadId) {
		this.departmentHeadId = departmentHeadId;
	}

	public String getDepartmentHeadNm() {
		return departmentHeadNm;
	}

	public void setDepartmentHeadNm(String departmentHeadNm) {
		this.departmentHeadNm = departmentHeadNm;
	}

	public String getAgentAt() {
		return agentAt;
	}

	public void setAgentAt(String agentAt) {
		this.agentAt = agentAt;
	}

	@Override
	public String toString() {
		StringBuilder builder = new StringBuilder();
		builder.append("SanctnAgentVO [sanctnAgentId=")
				.append(super.toString()).append(", ");
		builder.append("SanctnAgentVO [sanctnAgentId=").append(sanctnAgentId)
				.append(", selfId=").append(selfId).append(", selfNm=")
				.append(selfNm).append(", agentId=").append(agentId)
				.append(", agentNm=").append(agentNm)
				.append(", departmentHeadId=").append(departmentHeadId)
				.append(", departmentHeadNm=").append(departmentHeadNm)
				.append(", status=").append(status).append(", chargerPnttm=")
				.append(chargerPnttm).append(", sanctnPnttm=")
				.append(sanctnPnttm).append(", agentSDate=").append(agentSDate)
				.append(", agentEDate=").append(agentEDate)
				.append(", createDate=").append(createDate)
				.append(", pagingAt=").append(pagingAt)
				.append(", searchCondition=").append(searchCondition)
				.append(", searchKeyword=").append(searchKeyword)
				.append(", searchYear=").append(searchYear)
				.append(", searchMonth=").append(searchMonth)
				.append(", pageUnit=").append(pageUnit).append(", pageSize=")
				.append(pageSize).append(", pageIndex=").append(pageIndex)
				.append(", firstIndex=").append(firstIndex)
				.append(", lastIndex=").append(lastIndex)
				.append(", agentAt=").append(agentAt)
				.append(", recordCountPerPage=").append(recordCountPerPage)
				.append("]");
		return builder.toString();
	}

}
