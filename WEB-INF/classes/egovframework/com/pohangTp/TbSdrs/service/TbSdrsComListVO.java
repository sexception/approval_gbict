package egovframework.com.pohangTp.TbSdrs.service;

import java.math.BigDecimal;
import java.util.Date;

/**
 * @FileName : TbSdrsComListVO
 * @Date : 2016. 8. 8. 
 * @작성자 : "이정우"
 * @프로그램 설명 : 연구성과관리 공통 View
 * @변경이력 :
 */

public class TbSdrsComListVO extends TbSdrsTaskReqstDefaultVO {
	
	/**공고정보SEQ*/
	private BigDecimal pblancSeq;
	
	/**과제신청SEQ*/
	private BigDecimal taskReqstSeq;
	
	/**사업연도*/
	private String bsnsNum;
	
	/**지원기관*/
	private String spnt;
	
	/**사업명*/
	private String bsnsName;
	
	/**과제명_한글*/
	private String taskNameKo;
	
	/**당해연도 사업기간_시작*/
	private String bsnsSdate;
	
	/**당해연도 사업기간_끝*/
	private String bsnsEdate;
	
	/**주관기간_총괄책임자 성명*/
	private String insttRspnberNm;
	
	/**진행상태*/
	private String progrsSttus;
	
	/**진행상태명*/
	private String progrsSttusNm;
	
	/**등록일*/
	private Date cdate;
	
	/**등록자*/
	private String cname;
	
	/**등록자 소속*/
	private String corgnztId;

	public BigDecimal getPblancSeq() {
		return pblancSeq;
	}

	public void setPblancSeq(BigDecimal pblancSeq) {
		this.pblancSeq = pblancSeq;
	}

	public BigDecimal getTaskReqstSeq() {
		return taskReqstSeq;
	}

	public void setTaskReqstSeq(BigDecimal taskReqstSeq) {
		this.taskReqstSeq = taskReqstSeq;
	}

	public String getBsnsNum() {
		return bsnsNum;
	}

	public void setBsnsNum(String bsnsNum) {
		this.bsnsNum = bsnsNum;
	}

	public String getSpnt() {
		return spnt;
	}

	public void setSpnt(String spnt) {
		this.spnt = spnt;
	}

	public String getBsnsName() {
		return bsnsName;
	}

	public void setBsnsName(String bsnsName) {
		this.bsnsName = bsnsName;
	}

	public String getTaskNameKo() {
		return taskNameKo;
	}

	public void setTaskNameKo(String taskNameKo) {
		this.taskNameKo = taskNameKo;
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

	public String getInsttRspnberNm() {
		return insttRspnberNm;
	}

	public void setInsttRspnberNm(String insttRspnberNm) {
		this.insttRspnberNm = insttRspnberNm;
	}

	public String getProgrsSttus() {
		return progrsSttus;
	}

	public void setProgrsSttus(String progrsSttus) {
		this.progrsSttus = progrsSttus;
	}
	
	public String getProgrsSttusNm() {
		return progrsSttusNm;
	}

	public void setProgrsSttusNm(String progrsSttusNm) {
		this.progrsSttusNm = progrsSttusNm;
	}

	public Date getCdate() {
		return cdate;
	}

	public void setCdate(Date cdate) {
		this.cdate = cdate;
	}

	public String getCname() {
		return cname;
	}

	public void setCname(String cname) {
		this.cname = cname;
	}

	public String getCorgnztId() {
		return corgnztId;
	}

	public void setCorgnztId(String corgnztId) {
		this.corgnztId = corgnztId;
	}
}
