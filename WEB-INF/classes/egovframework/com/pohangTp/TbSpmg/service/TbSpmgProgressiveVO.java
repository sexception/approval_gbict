package egovframework.com.pohangTp.TbSpmg.service;

import java.sql.Timestamp;

/**
 * @FileName : TbSpmgProgressiveVO.java
 * @Project : gbict
 * @최초작성일 : 20160907
 * @작성자 : 전한석"
 * @변경이력 :
 * @프로그램 설명: 사업진행관리 리스트 VO
 */
public class TbSpmgProgressiveVO extends BsnspblancDefaultVO {

	/**
	 * 
	 */
	private static final long serialVersionUID = 1L;

	/** 사업공고 seq */
	private java.math.BigDecimal bsnsPblanc;

	/** 연구과제seq */
	private java.math.BigDecimal taskReqstSeq;
	
	/** 사업년도 */
	private String bsnsNum;

	/** 지원사업명 */
	private String bsnsName;

	/** 사업기간 시작 */
	private String bsnsSdate;

	/** 사업기간 끝 */
	private String bsnsEdate;

	int bsnsNumber = 0;

	int recsNum = 0;

	public java.math.BigDecimal getBsnsPblanc() {
		return bsnsPblanc;
	}

	public void setBsnsPblanc(java.math.BigDecimal bsnsPblanc) {
		this.bsnsPblanc = bsnsPblanc;
	}
	
	public java.math.BigDecimal getTaskReqstSeq() {
		return taskReqstSeq;
	}

	public void setTaskReqstSeq(java.math.BigDecimal taskReqstSeq) {
		this.taskReqstSeq = taskReqstSeq;
	}


	public String getBsnsNum() {
		return bsnsNum;
	}

	public void setBsnsNum(String bsnsNum) {
		this.bsnsNum = bsnsNum;
	}

	public String getBsnsName() {
		return bsnsName;
	}

	public void setBsnsName(String bsnsName) {
		this.bsnsName = bsnsName;
	}

	public String getBsnsSdate() {
		return bsnsSdate;
	}

	public void setBsnsSdate(String bsnsSdate) {
		this.bsnsSdate = bsnsSdate;
	}

	public String getBsnsEdate() {
		return bsnsEdate;
	}

	public void setBsnsEdate(String bsnsEdate) {
		this.bsnsEdate = bsnsEdate;
	}

	public int getBsnsNumber() {
		return bsnsNumber;
	}

	public void setBsnsNumber(int bsnsNumber) {
		this.bsnsNumber = bsnsNumber;
	}

	public int getRecsNum() {
		return recsNum;
	}

	public void setRecsNum(int recsNum) {
		this.recsNum = recsNum;
	}

}
