package egovframework.com.eplatform.gscc.service;

import java.io.Serializable;

import egovframework.com.cop.bbs.service.Board;
import egovframework.com.cop.bbs.service.BoardVO;

public class TbBusinessNoticeBoard extends Board implements Serializable {
	
	private static final long serialVersionUID = 1L;
	
	/** 사업명 */
	private String businessNm;
	
	/** 공고명 */
	private String noticeNm;
	
	/** 상태 */
	private String stateTp;
	
	/** 접수기간(시작) */
	private String acceptStartDt;
	
	/** 접수기간(끝) */
	private String acceptEndDt;
	
	/** 사업기간(시작) */
	private String businessStartDt;
	
	/** 사업기간(끝) */
	private String businessEndDt;
	
	/** 연락처 */
	private String areaNo;
	private String middleTelNo;
	private String endTelNo;
	
	/** 소속ID */
	private String orgnztId;
	
	/** 소속명 */
	private String orgnztNm;
		
	public String getBusinessNm() {
		return businessNm;
	}
	public void setBusinessNm(String businessNm) {
		this.businessNm = businessNm;
	}
	public String getNoticeNm() {
		return noticeNm;
	}
	public void setNoticeNm(String noticeNm) {
		this.noticeNm = noticeNm;
	}
	public String getStateTp() {
		return stateTp;
	}
	public void setStateTp(String stateTp) {
		this.stateTp = stateTp;
	}
	public String getAcceptStartDt() {
		return acceptStartDt;
	}
	public void setAcceptStartDt(String acceptStartDt) {
		this.acceptStartDt = acceptStartDt;
	}
	public String getAcceptEndDt() {
		return acceptEndDt;
	}
	public void setAcceptEndDt(String acceptEndDt) {
		this.acceptEndDt = acceptEndDt;
	}
	public String getBusinessStartDt() {
		return businessStartDt;
	}
	public void setBusinessStartDt(String businessStartDt) {
		this.businessStartDt = businessStartDt;
	}
	public String getBusinessEndDt() {
		return businessEndDt;
	}
	public void setBusinessEndDt(String businessEndDt) {
		this.businessEndDt = businessEndDt;
	}
	public String getAreaNo() {
		return areaNo;
	}
	public void setAreaNo(String areaNo) {
		this.areaNo = areaNo;
	}
	public String getMiddleTelNo() {
		return middleTelNo;
	}
	public void setMiddleTelNo(String middleTelNo) {
		this.middleTelNo = middleTelNo;
	}
	public String getEndTelNo() {
		return endTelNo;
	}
	public void setEndTelNo(String endTelNo) {
		this.endTelNo = endTelNo;
	}
	public String getOrgnztNm() {
		return orgnztNm;
	}
	public void setOrgnztNm(String orgnztNm) {
		this.orgnztNm = orgnztNm;
	}
	public String getOrgnztId() {
		return orgnztId;
	}
	public void setOrgnztId(String orgnztId) {
		this.orgnztId = orgnztId;
	}
}
