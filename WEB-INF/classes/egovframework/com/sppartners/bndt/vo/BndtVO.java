package egovframework.com.sppartners.bndt.vo;

public class BndtVO extends Bndt {

	private static final long serialVersionUID = 1L;

	/**
	 * 담당자명
	 */
	private String chargerNm;

	/**
	 * 담당자 부서명
	 */
	private String chargerDeptNm;

	/**
	 * 명령받은 직원명
	 */
	private String dtycmmndUserNm;

	/**
	 * 명령받은 직원 부서명
	 */
	private String dtycmmndUserDeptNm;

	/**
	 * 수행한 직원명
	 */
	private String excUserNm;

	/**
	 * 수행한 직원 부서명
	 */
	private String excUserDeptNm;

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

	/** 부서장 */
	private String teamLeaderId;

	/** 부서장 */
	private String teamLeaderNm;

	/** 대결자 */
	private String challengerId;

	/** 대결자 */
	private String challengerNm;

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

	public String getChargerNm() {
		return chargerNm;
	}

	public void setChargerNm(String chargerNm) {
		this.chargerNm = chargerNm;
	}

	public String getChargerDeptNm() {
		return chargerDeptNm;
	}

	public void setChargerDeptNm(String chargerDeptNm) {
		this.chargerDeptNm = chargerDeptNm;
	}

	public String getDtycmmndUserNm() {
		return dtycmmndUserNm;
	}

	public void setDtycmmndUserNm(String dtycmmndUserNm) {
		this.dtycmmndUserNm = dtycmmndUserNm;
	}

	public String getDtycmmndUserDeptNm() {
		return dtycmmndUserDeptNm;
	}

	public void setDtycmmndUserDeptNm(String dtycmmndUserDeptNm) {
		this.dtycmmndUserDeptNm = dtycmmndUserDeptNm;
	}

	public String getExcUserNm() {
		return excUserNm;
	}

	public void setExcUserNm(String excUserNm) {
		this.excUserNm = excUserNm;
	}

	public String getExcUserDeptNm() {
		return excUserDeptNm;
	}

	public void setExcUserDeptNm(String excUserDeptNm) {
		this.excUserDeptNm = excUserDeptNm;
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

	public String getTeamLeaderId() {
		return teamLeaderId;
	}

	public void setTeamLeaderId(String teamLeaderId) {
		this.teamLeaderId = teamLeaderId;
	}

	public String getTeamLeaderNm() {
		return teamLeaderNm;
	}

	public void setTeamLeaderNm(String teamLeaderNm) {
		this.teamLeaderNm = teamLeaderNm;
	}

	public String getChallengerId() {
		return challengerId;
	}

	public void setChallengerId(String challengerId) {
		this.challengerId = challengerId;
	}

	public String getChallengerNm() {
		return challengerNm;
	}

	public void setChallengerNm(String challengerNm) {
		this.challengerNm = challengerNm;
	}

}
