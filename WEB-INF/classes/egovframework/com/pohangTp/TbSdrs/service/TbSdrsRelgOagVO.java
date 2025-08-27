package egovframework.com.pohangTp.TbSdrs.service;

import java.math.BigDecimal;

import java.util.List;

/**
 * @FileName : TbSdrsRelgOagVO
 * @Date : 2016. 8. 8. 
 * @작성자 : "이정우"
 * @프로그램 설명 : 과제정보 참여기관
 * @변경이력 :
 */

public class TbSdrsRelgOagVO {
	
	/**과제신청SEQ*/
	private BigDecimal taskReqstSeq;
	
	/**참여기관SEQ*/
	private BigDecimal relgoagSeq;
	
	/**기관명*/
	private String insttNm;
	
	/**책임자*/
	private String rspnberNm;
	
	/**연락처*/
	private String cttpc;
	
	/**비고*/
	private String rm;
	
	private List<TbSdrsRelgOagVO> TbSdrsRelgOagList;

	public BigDecimal getTaskReqstSeq() {
		return taskReqstSeq;
	}

	public void setTaskReqstSeq(BigDecimal taskReqstSeq) {
		this.taskReqstSeq = taskReqstSeq;
	}

	public BigDecimal getRelgoagSeq() {
		return relgoagSeq;
	}

	public void setRelgoagSeq(BigDecimal relgoagSeq) {
		this.relgoagSeq = relgoagSeq;
	}

	public String getInsttNm() {
		return insttNm;
	}

	public void setInsttNm(String insttNm) {
		this.insttNm = insttNm;
	}

	public String getRspnberNm() {
		return rspnberNm;
	}

	public void setRspnberNm(String rspnberNm) {
		this.rspnberNm = rspnberNm;
	}

	public String getCttpc() {
		return cttpc;
	}

	public void setCttpc(String cttpc) {
		this.cttpc = cttpc;
	}

	public String getRm() {
		return rm;
	}

	public void setRm(String rm) {
		this.rm = rm;
	}

	public List<TbSdrsRelgOagVO> getTbSdrsRelgOagList() {
		return TbSdrsRelgOagList;
	}

	public void setTbSdrsRelgOagList(List<TbSdrsRelgOagVO> tbSdrsRelgOagList) {
		TbSdrsRelgOagList = tbSdrsRelgOagList;
	}

}
