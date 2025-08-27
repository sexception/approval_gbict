package egovframework.com.pohangTp.TbSdrs.service;

import java.io.Serializable;

/**
 * @FileName : TbSdrsTaskReqstDefaultVO
 * @Date : 2016. 8. 8. 
 * @작성자 : "이정우"
 * @프로그램 설명 : 과제신청 기본
 * @변경이력 :
 */

public class TbSdrsTaskReqstDefaultVO implements Serializable {
	
	
	/** 검색조건 */
    private String searchCondition = "";
    
    /** 검색조건 */
    private String searchCondition2 = "";
    
	/** 검색Keyword */
    private String searchKeyword = "";
    
    /** 검색사용여부 */
    private String searchUseYn = "";
    
    /** 현재페이지 */
    private int pageIndex = 1;
    
    /** 페이지갯수 */
    private int pageUnit = 20;
    
    /** 페이지사이즈 */
    private int pageSize = 20;

    /** firstIndex */
    private int firstIndex = 1;

    /** lastIndex */
    private int lastIndex = 1;
    
    /**진행, 완료, 중단 여부**/
    private String pageTp = "";
    
    /** UniqId */
	private String UniqId;

    /** recordCountPerPage */
    private int recordCountPerPage = 20;
    
    
	public String getSearchCondition() {
		return searchCondition;
	}

	public void setSearchCondition(String searchCondition) {
		this.searchCondition = searchCondition;
	}

	public String getSearchCondition2() {
		return searchCondition2;
	}

	public void setSearchCondition2(String searchCondition2) {
		this.searchCondition2 = searchCondition2;
	}

	public String getSearchKeyword() {
		return searchKeyword;
	}

	public void setSearchKeyword(String searchKeyword) {
		this.searchKeyword = searchKeyword;
	}

	public String getSearchUseYn() {
		return searchUseYn;
	}

	public void setSearchUseYn(String searchUseYn) {
		this.searchUseYn = searchUseYn;
	}

	public int getPageIndex() {
		return pageIndex;
	}

	public void setPageIndex(int pageIndex) {
		this.pageIndex = pageIndex;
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

	public String getPageTp() {
		return pageTp;
	}

	public void setPageTp(String pageTp) {
		this.pageTp = pageTp;
	}

	public String getUniqId() {
		return UniqId;
	}

	public void setUniqId(String uniqId) {
		UniqId = uniqId;
	}
	
}
