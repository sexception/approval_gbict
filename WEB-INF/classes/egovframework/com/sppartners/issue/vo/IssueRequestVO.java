package egovframework.com.sppartners.issue.vo;

import egovframework.com.cmm.LoginVO;

/**
 * 발급신청정보에 대한 VO 클래스를 정의한다.
 * 
 * @author 임종호
 * @since 2016. 7. 7.
 * @version 1.0
 * @see
 * <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 * 2016. 7. 7.  임종호         최초 생성
 *
 * </pre>
 */
@SuppressWarnings("serial")
public class IssueRequestVO extends IssueRequest {
	/** 페이징 사용 유무 */
	private String pagingAt = "Y";
	
	/** 명령어 */
	private String cmd = "";
	
	/** 검색조건 */
	private String searchCondition = "";
	
	/** 검색Keyword */
	private String searchKeyword = "";
	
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
	
	/** recodeCountPerPage */
	private int recordCountPerPage = 10;
	
	/** 사용자 정보 */
	private LoginVO loginVO;
	
	/** 권한정보 **/
	private String author;
	
	/** 증명서 발급 코드 명 */
	private String IssueNm;
	
	/** 발급총개수 */
	private String issueCnt;
	
	/** 신청자명 */
	private String requesterNm;
	
	/** 승인자명 */
	private String confmerNm;
	
	/** 발급정보 코드 구분(SER: 증명서(인감,등본), SOU: 기념품) */
	private String codeGb;
	
	public String getPagingAt() {
		return pagingAt;
	}

	public void setPagingAt(String pagingAt) {
		this.pagingAt = pagingAt;
	}

	public String getCmd() {
		return cmd;
	}

	public void setCmd(String cmd) {
		this.cmd = cmd;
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

	public LoginVO getLoginVO() {
		return loginVO;
	}

	public void setLoginVO(LoginVO loginVO) {
		this.loginVO = loginVO;
	}

	public String getAuthor() {
		return author;
	}

	public void setAuthor(String author) {
		this.author = author;
	}

	public String getIssueNm() {
		return IssueNm;
	}

	public void setIssueNm(String issueNm) {
		IssueNm = issueNm;
	}

	public String getIssueCnt() {
		return issueCnt;
	}

	public void setIssueCnt(String issueCnt) {
		this.issueCnt = issueCnt;
	}

	public String getRequesterNm() {
		return requesterNm;
	}

	public void setRequesterNm(String requesterNm) {
		this.requesterNm = requesterNm;
	}

	public String getConfmerNm() {
		return confmerNm;
	}

	public void setConfmerNm(String confmerNm) {
		this.confmerNm = confmerNm;
	}

	public String getCodeGb() {
		return codeGb;
	}

	public void setCodeGb(String codeGb) {
		this.codeGb = codeGb;
	}
}
