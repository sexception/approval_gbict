package egovframework.com.cop.bbs.service;

import java.math.BigDecimal;
import java.util.List;

public class MileageVO {
	
	/**
	 * 게시판 코드
	 */
	private String bbsCode;
	
	/**
	 * 글작성 마일리지
	 */
	private BigDecimal mgBbsWrite;
	
	/**
	 * 댓글작성 마일리지
	 */
	private BigDecimal mgComment;
	
	/**
	 * 즐겨찾기 마일리지
	 */
	private BigDecimal mgFavorites;
	
	/**
	 * 추천 마일리지
	 */
	private BigDecimal mgRecommend;
	
	private String esntlId;
	
	private int mileage;
	
	private List<MileageVO> mileageVO;
	
	

	public String getBbsCode() {
		return bbsCode;
	}

	public void setBbsCode(String bbsCode) {
		this.bbsCode = bbsCode;
	}

	public BigDecimal getMgBbsWrite() {
		return mgBbsWrite;
	}

	public void setMgBbsWrite(BigDecimal mgBbsWrite) {
		this.mgBbsWrite = mgBbsWrite;
	}



	public BigDecimal getMgComment() {
		return mgComment;
	}

	public void setMgComment(BigDecimal mgComment) {
		this.mgComment = mgComment;
	}

	public BigDecimal getMgFavorites() {
		return mgFavorites;
	}

	public void setMgFavorites(BigDecimal mgFavorites) {
		this.mgFavorites = mgFavorites;
	}

	public BigDecimal getMgRecommend() {
		return mgRecommend;
	}

	public void setMgRecommend(BigDecimal mgRecommend) {
		this.mgRecommend = mgRecommend;
	}


	public List<MileageVO> getMileageVO() {
		return mileageVO;
	}

	public void setMileageVO(List<MileageVO> mileageVO) {
		this.mileageVO = mileageVO;
	}

	public String getEsntlId() {
		return esntlId;
	}

	public void setEsntlId(String esntlId) {
		this.esntlId = esntlId;
	}

	public int getMileage() {
		return mileage;
	}

	public void setMileage(int mileage) {
		this.mileage = mileage;
	}
	
	
	
	
}
