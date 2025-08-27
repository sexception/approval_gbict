package egovframework.com.sppartners.admin.comcode.vo;

public class ComCodeVO extends ComCode {

	private static final long serialVersionUID = 1L;

	/** 로그인 사용 유무 */
	private String yoil = "";
	private String sHtime = "";
	private String sMtime = "";
	private String eHtime = "";
	private String eMtime = "";
	private String accFlg = "";
	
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

	
	
	public String getYoil() {
		return yoil;
	}

	public void setYoil(String yoil) {
		this.yoil = yoil;
	}

	public String getsHtime() {
		return sHtime;
	}

	public void setsHtime(String sHtime) {
		this.sHtime = sHtime;
	}

	public String getsMtime() {
		return sMtime;
	}

	public void setsMtime(String sMtime) {
		this.sMtime = sMtime;
	}

	public String geteHtime() {
		return eHtime;
	}

	public void seteHtime(String eHtime) {
		this.eHtime = eHtime;
	}

	public String geteMtime() {
		return eMtime;
	}

	public void seteMtime(String eMtime) {
		this.eMtime = eMtime;
	}

	public String getAccFlg() {
		return accFlg;
	}

	public void setAccFlg(String accFlg) {
		this.accFlg = accFlg;
	}

	
}
