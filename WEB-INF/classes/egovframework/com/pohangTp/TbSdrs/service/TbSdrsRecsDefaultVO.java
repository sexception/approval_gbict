package egovframework.com.pohangTp.TbSdrs.service;

import java.io.Serializable;

import org.apache.commons.lang3.builder.ToStringBuilder;

public class TbSdrsRecsDefaultVO implements Serializable {

	/**
	 * 
	 */
	private static final long serialVersionUID = -6022062108004869488L;

	/** 검색조건 */
	private String searchConditionC = "";

	/** 검색Keyword */
	private String searchKeywordC = "";

	/** 검색사용여부 */
	private String searchUseYnC = "";

	/** 현재페이지 */
	private int pageIndexC = 1;

	/** 페이지갯수 */
	private int pageUnitC = 20;

	/** 페이지사이즈 */
	private int pageSizeC = 20;

	/** firstIndex */
	private int firstIndexC = 1;

	/** lastIndex */
	private int lastIndexC = 1;

	/** recordCountPerPage */
	private int recordCountPerPageC = 20;

	/** UniqId */
	private String UniqIdC;

	public String getSearchConditionC() {
		return searchConditionC;
	}

	public void setSearchConditionC(String searchConditionC) {
		this.searchConditionC = searchConditionC;
	}

	public String getSearchKeywordC() {
		return searchKeywordC;
	}

	public void setSearchKeywordC(String searchKeywordC) {
		this.searchKeywordC = searchKeywordC;
	}

	public String getSearchUseYnC() {
		return searchUseYnC;
	}

	public void setSearchUseYnC(String searchUseYnC) {
		this.searchUseYnC = searchUseYnC;
	}

	public int getPageIndexC() {
		return pageIndexC;
	}

	public void setPageIndexC(int pageIndexC) {
		this.pageIndexC = pageIndexC;
	}

	public int getPageUnitC() {
		return pageUnitC;
	}

	public void setPageUnitC(int pageUnitC) {
		this.pageUnitC = pageUnitC;
	}

	public int getPageSizeC() {
		return pageSizeC;
	}

	public void setPageSizeC(int pageSizeC) {
		this.pageSizeC = pageSizeC;
	}

	public int getFirstIndexC() {
		return firstIndexC;
	}

	public void setFirstIndexC(int firstIndexC) {
		this.firstIndexC = firstIndexC;
	}

	public int getLastIndexC() {
		return lastIndexC;
	}

	public void setLastIndexC(int lastIndexC) {
		this.lastIndexC = lastIndexC;
	}

	public int getRecordCountPerPageC() {
		return recordCountPerPageC;
	}

	public void setRecordCountPerPageC(int recordCountPerPageC) {
		this.recordCountPerPageC = recordCountPerPageC;
	}

	public String getUniqIdC() {
		return UniqIdC;
	}

	public void setUniqIdC(String uniqIdC) {
		UniqIdC = uniqIdC;
	}

	public static long getSerialversionuid() {
		return serialVersionUID;
	}

}
