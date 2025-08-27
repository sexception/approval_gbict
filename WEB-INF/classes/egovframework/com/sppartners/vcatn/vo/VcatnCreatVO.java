package egovframework.com.sppartners.vcatn.vo;

public class VcatnCreatVO extends VcatnCreat {

	private static final long serialVersionUID = 1L;

	/** 페이징 사용 유무 */
	private String pagingAt = "Y";

	/**
	 * list 번호
	 */
	private int rowCount;

	/** 검색 년도 */
	private String searchYear = "0";

	/** 검색 월 */
	private String searchMonth = "0";

	/** 검색 휴가 구분 */
	private String searchCode = "0";

	/** 권한 */
	private String author;

	/** 기타휴가 */
	private String etc;

	/** 정기생성휴가 */
	private String regular;

	/** 대체생성휴가 */
	private String special;

	/** 이월생성휴가 */
	private String yearbefore;

	/** searchVcatnCreatSe */
	private String searchVcatnCreatSe = "";

	/** 휴가 사용 취소 구분 */
	private String cancelGb = "";

	/** 부서장 */
	private String teamLeaderId;

	/** 부서장 */
	private String teamLeaderNm;

	/** 대결자 */
	private String challengerId;

	/** 대결자 */
	private String challengerNm;

	/** 부서명 */
	private String orgnztNm;

	public String getPagingAt() {
		return pagingAt;
	}

	public void setPagingAt(String pagingAt) {
		this.pagingAt = pagingAt;
	}

	public int getRowCount() {
		return rowCount;
	}

	public void setRowCount(int rowCount) {
		this.rowCount = rowCount;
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

	public String getSearchCode() {
		return searchCode;
	}

	public void setSearchCode(String searchCode) {
		this.searchCode = searchCode;
	}

	public String getAuthor() {
		return author;
	}

	public void setAuthor(String author) {
		this.author = author;
	}

	public String getEtc() {
		return etc;
	}

	public void setEtc(String etc) {
		this.etc = etc;
	}

	public String getRegular() {
		return regular;
	}

	public void setRegular(String regular) {
		this.regular = regular;
	}

	public String getSpecial() {
		return special;
	}

	public void setSpecial(String special) {
		this.special = special;
	}

	public String getYearbefore() {
		return yearbefore;
	}

	public void setYearbefore(String yearbefore) {
		this.yearbefore = yearbefore;
	}

	public String getSearchVcatnCreatSe() {
		return searchVcatnCreatSe;
	}

	public void setSearchVcatnCreatSe(String searchVcatnCreatSe) {
		this.searchVcatnCreatSe = searchVcatnCreatSe;
	}

	public String getCancelGb() {
		return cancelGb;
	}

	public void setCancelGb(String cancelGb) {
		this.cancelGb = cancelGb;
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

	public String getOrgnztNm() {
		return orgnztNm;
	}

	public void setOrgnztNm(String orgnztNm) {
		this.orgnztNm = orgnztNm;
	}

	@Override
	public String toString() {
		StringBuilder builder = new StringBuilder();
		builder.append("VcatnCreatVO [pagingAt=");
		builder.append(pagingAt);
		builder.append(", rowCount=");
		builder.append(rowCount);
		builder.append(", searchYear=");
		builder.append(searchYear);
		builder.append(", searchMonth=");
		builder.append(searchMonth);
		builder.append(", searchCode=");
		builder.append(searchCode);
		builder.append(", author=");
		builder.append(author);
		builder.append(", etc=");
		builder.append(etc);
		builder.append(", regular=");
		builder.append(regular);
		builder.append(", special=");
		builder.append(special);
		builder.append(", yearbefore=");
		builder.append(yearbefore);
		builder.append(", searchVcatnCreatSe=");
		builder.append(searchVcatnCreatSe);
		builder.append(", cancelGb=");
		builder.append(cancelGb);
		builder.append(", teamLeaderId=");
		builder.append(teamLeaderId);
		builder.append(", teamLeaderNm=");
		builder.append(teamLeaderNm);
		builder.append(", challengerId=");
		builder.append(challengerId);
		builder.append(", challengerNm=");
		builder.append(challengerNm);
		builder.append(", orgnztNm=");
		builder.append(orgnztNm);
		builder.append("]");
		return builder.toString();
	}

}