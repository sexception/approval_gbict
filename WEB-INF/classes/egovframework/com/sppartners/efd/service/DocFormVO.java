package egovframework.com.sppartners.efd.service;

import java.util.List;

/**
 * 문서양식관리에 대한 VO 클래스를 정의한다.
 * 
 * @author 임종호
 * @since 2016. 7. 5.
 * @version 1.0
 * @see
 * <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 * 2016. 7. 5.  임종호         최초 생성
 *
 * </pre>
 */
@SuppressWarnings("serial")
public class DocFormVO extends DocForm {
	
	/** 페이징 사용 유무 */
	private String pagingAt = "Y";
	
	/** 양식유형명 */
	private String formTyNm;
	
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
	
	/** 문서양식변수 */
	private List<DocFormParamVO> docFormParamList;
	
	/** 문서양식결재선 */
	private List<DocFormSanctnLn> docFormsanctnLnList;
	
	public String getPagingAt() {
		return pagingAt;
	}

	public void setPagingAt(String pagingAt) {
		this.pagingAt = pagingAt;
	}

	public String getFormTyNm() {
		return formTyNm;
	}

	public void setFormTyNm(String formTyNm) {
		this.formTyNm = formTyNm;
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

	public List<DocFormParamVO> getDocFormParamList() {
		return docFormParamList;
	}

	public void setDocFormParamList(List<DocFormParamVO> docFormParamList) {
		this.docFormParamList = docFormParamList;
	}

	public List<DocFormSanctnLn> getDocFormsanctnLnList() {
		return docFormsanctnLnList;
	}

	public void setDocFormsanctnLnList(List<DocFormSanctnLn> docFormsanctnLnList) {
		this.docFormsanctnLnList = docFormsanctnLnList;
	}
}
