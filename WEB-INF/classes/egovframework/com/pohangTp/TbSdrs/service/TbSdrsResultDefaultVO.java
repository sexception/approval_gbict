package egovframework.com.pohangTp.TbSdrs.service;

import java.io.Serializable;

import org.apache.commons.lang3.builder.ToStringBuilder;

public class TbSdrsResultDefaultVO implements Serializable {

	/**
	 * 
	 */
	private static final long serialVersionUID = -6022062108004869488L;

	/** 검색조건 */
	private String searchConditionR = "";

	/** 검색Keyword */
	private String searchKeywordR = "";

	/** 검색사용여부 */
	private String searchUseYnR = "";

	/** 현재페이지 */
	private int pageIndexR = 1;

	/** 페이지갯수 */
	private int pageUnitR = 20;

	/** 페이지사이즈 */
	private int pageSizeR = 20;

	/** firstIndex */
	private int firstIndexR = 1;

	/** lastIndex */
	private int lastIndexR = 1;

	/** recordCountPerPage */
	private int recordCountPerPageR = 20;

	/** UniqId */
	private String UniqIdR;

	public String getSearchConditionR() {
		return searchConditionR;
	}

	public void setSearchConditionR(String searchConditionR) {
		this.searchConditionR = searchConditionR;
	}

	public String getSearchKeywordR() {
		return searchKeywordR;
	}

	public void setSearchKeywordR(String searchKeywordR) {
		this.searchKeywordR = searchKeywordR;
	}

	public String getSearchUseYnR() {
		return searchUseYnR;
	}

	public void setSearchUseYnR(String searchUseYnR) {
		this.searchUseYnR = searchUseYnR;
	}

	public int getPageIndexR() {
		return pageIndexR;
	}

	public void setPageIndexR(int pageIndexR) {
		this.pageIndexR = pageIndexR;
	}

	public int getPageUnitR() {
		return pageUnitR;
	}

	public void setPageUnitR(int pageUnitR) {
		this.pageUnitR = pageUnitR;
	}

	public int getPageSizeR() {
		return pageSizeR;
	}

	public void setPageSizeR(int pageSizeR) {
		this.pageSizeR = pageSizeR;
	}

	public int getFirstIndexR() {
		return firstIndexR;
	}

	public void setFirstIndexR(int firstIndexR) {
		this.firstIndexR = firstIndexR;
	}

	public int getLastIndexR() {
		return lastIndexR;
	}

	public void setLastIndexR(int lastIndexR) {
		this.lastIndexR = lastIndexR;
	}

	public int getRecordCountPerPageR() {
		return recordCountPerPageR;
	}

	public void setRecordCountPerPageR(int recordCountPerPageR) {
		this.recordCountPerPageR = recordCountPerPageR;
	}

	public String getUniqIdR() {
		return UniqIdR;
	}

	public void setUniqIdR(String uniqIdR) {
		UniqIdR = uniqIdR;
	}

	public static long getSerialversionuid() {
		return serialVersionUID;
	}

	
	

}
