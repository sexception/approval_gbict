package egovframework.com.sppartners.efd.service;

import java.io.Serializable;
import java.util.List;

import egovframework.com.cmm.LoginVO;

/**
 * 이전데이터 결재문서 대한 model 클래스를 정의한다.
 * 
 * @author 임종호
 * @since 2016. 10. 11.
 * @version 1.0
 * @see
 * <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 * 2016. 10. 11.  임종호          최초 생성
 *
 * </pre>
 */
@SuppressWarnings("serial")
public class PreApprovalVO implements Serializable {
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
	
	/** 문서아이디 */
	private String documentId;
	
	/** 문서번호 */
	private String docNumber;
	
	/** 문서양식명 */
	private String number3;
	
	/** 문서양식번호 */
	private String formId;
	
	/** 사용자ID */
	private String accountUserId;
	
	/** 사용자성명 */
	private String accountUserName;
	
	/** 사용자 직책 */
	private String accountTitleName;
	
	/** 사용자부서명 */
	private String accountDeptName;
	
	/** 전자결재상태 */
	private String approvalState;
	
	/** 제목 */
	private String subject;
	
	/** 등록일시 */
	private String writeTime;
	
	/** 완료일시 */
	private String completeDate;
	
	/** HTML 내용 */
	private String contentHTML;
	
	private List<PreAttachFileVO> attachfileList;
	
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

	public String getDocumentId() {
		return documentId;
	}

	public void setDocumentId(String documentId) {
		this.documentId = documentId;
	}

	public String getDocNumber() {
		return docNumber;
	}

	public void setDocNumber(String docNumber) {
		this.docNumber = docNumber;
	}

	public String getNumber3() {
		return number3;
	}

	public void setNumber3(String number3) {
		this.number3 = number3;
	}

	public String getAccountUserId() {
		return accountUserId;
	}

	public void setAccountUserId(String accountUserId) {
		this.accountUserId = accountUserId;
	}

	public String getAccountUserName() {
		return accountUserName;
	}

	public void setAccountUserName(String accountUserName) {
		this.accountUserName = accountUserName;
	}

	public String getAccountTitleName() {
		return accountTitleName;
	}

	public void setAccountTitleName(String accountTitleName) {
		this.accountTitleName = accountTitleName;
	}

	public String getAccountDeptName() {
		return accountDeptName;
	}

	public void setAccountDeptName(String accountDeptName) {
		this.accountDeptName = accountDeptName;
	}

	public String getApprovalState() {
		return approvalState;
	}

	public void setApprovalState(String approvalState) {
		this.approvalState = approvalState;
	}

	public String getSubject() {
		return subject;
	}

	public void setSubject(String subject) {
		this.subject = subject;
	}

	public String getWriteTime() {
		return writeTime;
	}

	public void setWriteTime(String writeTime) {
		this.writeTime = writeTime;
	}

	public String getCompleteDate() {
		return completeDate;
	}

	public void setCompleteDate(String completeDate) {
		this.completeDate = completeDate;
	}

	public String getFormId() {
		return formId;
	}

	public void setFormId(String formId) {
		this.formId = formId;
	}

	public String getContentHTML() {
		return contentHTML;
	}

	public void setContentHTML(String contentHTML) {
		this.contentHTML = contentHTML;
	}

	public List<PreAttachFileVO> getAttachfileList() {
		return attachfileList;
	}

	public void setAttachfileList(List<PreAttachFileVO> attachfileList) {
		this.attachfileList = attachfileList;
	}
}
