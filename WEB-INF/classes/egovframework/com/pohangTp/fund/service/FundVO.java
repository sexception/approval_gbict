package egovframework.com.pohangTp.fund.service;

import java.util.ArrayList;
import java.util.List;

import com.ibm.icu.math.BigDecimal;

public class FundVO extends FundDefaultVO{
	//전표키
	private String approKey;
	//사원번호
	private String userNum;
	//결재상태
	private java.lang.String approState;
	//상신일자
	private java.util.Date upDate;
	//
	private String iseditable;	
	//결재일자
	private java.util.Date endDate;	
	//관련 매뉴
	private String fcode;
	//제목
	private String subject;
	//본문내용
	private String contents;
	//전표관리 프로세서에서 사용할 키값(우리가 만들 키값)
	private String approSerial;
	//
	private String saCode;
	//
	private String cancelDc;
	//
	private String dummy1;
	//
	private String dummy2;
	//
	private String dummy3;
	//사용자 이름
	private String userNm;
	//
	private String coCd;
	//
	private String noDoc;
	//담당자이름
	private String mngNm;
	
	private String esntlId;
	
	private String pageGbn;
	// 전표관리 키값 LIST에 임시로 담기
	List<String> approKeyList = new ArrayList<String>();
	
	private List<FundVO> fundVOList;
	
	public String getApproKey() {
		return approKey;
	}
	public void setApproKey(String approKey) {
		this.approKey = approKey;
	}
	public String getUserNum() {
		return userNum;
	}
	public void setUserNum(String userNum) {
		this.userNum = userNum;
	}

	public java.lang.String getApproState() {
		return approState;
	}
	public void setApproState(java.lang.String approState) {
		this.approState = approState;
	}
	public java.util.Date getUpDate() {
		return upDate;
	}
	public void setUpDate(java.util.Date upDate) {
		this.upDate = upDate;
	}
	public String getIseditable() {
		return iseditable;
	}
	public void setIseditable(String iseditable) {
		this.iseditable = iseditable;
	}
	public java.util.Date getEndDate() {
		return endDate;
	}
	public void setEndDate(java.util.Date endDate) {
		this.endDate = endDate;
	}
	public String getFcode() {
		return fcode;
	}
	public void setFcode(String fcode) {
		this.fcode = fcode;
	}
	public String getSubject() {
		return subject;
	}
	public void setSubject(String subject) {
		this.subject = subject;
	}
	public String getContents() {
		return contents;
	}
	public void setContents(String contents) {
		this.contents = contents;
	}
	public String getApproSerial() {
		return approSerial;
	}
	public void setApproSerial(String approSerial) {
		this.approSerial = approSerial;
	}
	public String getSaCode() {
		return saCode;
	}
	public void setSaCode(String saCode) {
		this.saCode = saCode;
	}
	public String getCancelDc() {
		return cancelDc;
	}
	public void setCancelDc(String cancelDc) {
		this.cancelDc = cancelDc;
	}
	public String getDummy1() {
		return dummy1;
	}
	public void setDummy1(String dummy1) {
		this.dummy1 = dummy1;
	}
	public String getDummy2() {
		return dummy2;
	}
	public void setDummy2(String dummy2) {
		this.dummy2 = dummy2;
	}
	public String getDummy3() {
		return dummy3;
	}
	public void setDummy3(String dummy3) {
		this.dummy3 = dummy3;
	}
	public String getUserNm() {
		return userNm;
	}
	public void setUserNm(String userNm) {
		this.userNm = userNm;
	}
	public String getCoCd() {
		return coCd;
	}
	public void setCoCd(String coCd) {
		this.coCd = coCd;
	}
	public String getNoDoc() {
		return noDoc;
	}
	public void setNoDoc(String noDoc) {
		this.noDoc = noDoc;
	}
	public String getMngNm() {
		return mngNm;
	}
	public void setMngNm(String mngNm) {
		this.mngNm = mngNm;
	}
	public String getEsntlId() {
		return esntlId;
	}
	public void setEsntlId(String esntlId) {
		this.esntlId = esntlId;
	}
	public String getPageGbn() {
		return pageGbn;
	}
	public void setPageGbn(String pageGbn) {
		this.pageGbn = pageGbn;
	}
	public List<String> getApproKeyList() {
		return approKeyList;
	}
	public void setApproKeyList(List<String> approKeyList) {
		this.approKeyList = approKeyList;
	}	
	public List<FundVO> getFundVOList() {
		return fundVOList;
	}
	public void setFundVOList(List<FundVO> fundVOList) {
		this.fundVOList = fundVOList;
	}
	
}
