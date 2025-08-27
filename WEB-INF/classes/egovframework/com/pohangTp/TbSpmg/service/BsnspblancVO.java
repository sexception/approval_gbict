package egovframework.com.pohangTp.TbSpmg.service;

import java.sql.Timestamp;
/**
* @FileName : bsnspblancVO.java
* @Project : gbict
* @최초작성일 : 20160811
* @작성자 : 채종욱"
* @변경이력 :
* @프로그램 설명: 공고테이블의 필드를 가져오기 위한 자료형 정의
*/
public class BsnspblancVO extends BsnspblancDefaultVO {
		
	private static final long serialVersionUID = 1L;

	/** 사업공고 seq */
    private java.math.BigDecimal bsnsPblanc;
    
    /** 연구과제 SEQ */
    private java.math.BigDecimal taskReqstSeq;
    
    /** 연구과제명     */
    private String taskReqstName;      

	/** 사업년도 */
    private String bsnsNum;
    
    /** 사업상태 */
    private String bsnsStatusCd;
    
    /* 사업상태명 */
    private String bsnsStatusName;

	/** 지원사업명 */
    private String bsnsName;
    
    /** 전산 입력 기간 시작 */
    private String cmptInputSdate;    
        
    /** 전산 입력 기간 끝 */
    private String cmptInputEdate;
    
    /** 사업기간 시작 */
    private String bsnsSdate;
    
    /** 사업기간 끝 */
    private String bsnsEdate;
    
    /** 신청마감일시 */
    private String closingDate;
    
    /** 지원대상기업 */
    private String supTrget;
    
    /** 접수처 */
    private String infofc;
    
    /** 공고 내용 */
    private String pblancCn;
    
    /** 첨부파일 ID */
    private String atchFileId;
    
    /** 접수 현황 */
    private java.math.BigDecimal taskCount;
    
    /** 결재상신 코드  */
    private String sanctnCode;
    
	/**
	 * @return the taskCount
	 */
	public java.math.BigDecimal getTaskCount() {
		return taskCount;
	}

	/**
	 * @param taskCount the taskCount to set
	 */
	public void setTaskCount(java.math.BigDecimal taskCount) {
		this.taskCount = taskCount;
	}

	/** 등록일 */
    private Timestamp cdate;
    
    /** 등록자 */
    private String cname;
    
    /** 등록 자 소속  id */
    private String corgnztId;   
    

	public java.math.BigDecimal getBsnsPblanc() {
		return bsnsPblanc;
	}

	public void setBsnsPblanc(java.math.BigDecimal bsnsPblanc) {
		this.bsnsPblanc = bsnsPblanc;
	}

	public java.math.BigDecimal getTaskReqstSeq() {
		return taskReqstSeq;
	}
	
	/**
	 * @return the bsnsStatusName
	 */
	public String getBsnsStatusName() {
		return bsnsStatusName;
	}

	/**
	 * @param bsnsStatusName the bsnsStatusName to set
	 */
	public void setBsnsStatusName(String bsnsStatusName) {
		this.bsnsStatusName = bsnsStatusName;
	}	

	public void setTaskReqstSeq(java.math.BigDecimal taskReqstSeq) {
		this.taskReqstSeq = taskReqstSeq;
	}

	public String getTaskReqstName() {
		return taskReqstName;
	}

	public void setTaskReqstName(String taskReqstName) {
		this.taskReqstName = taskReqstName;
	}

	public String getBsnsNum() {
		return bsnsNum;
	}

	public void setBsnsNum(String bsnsNum) {
		this.bsnsNum = bsnsNum;
	}

	public String getBsnsStatusCd() {
		return bsnsStatusCd;
	}

	public void setBsnsStatusCd(String bsnsStatusCd) {
		this.bsnsStatusCd = bsnsStatusCd;
	}

	public String getBsnsName() {
		return bsnsName;
	}

	public void setBsnsName(String bsnsName) {
		this.bsnsName = bsnsName;
	}

	public Timestamp getCmptInputSdate() {
		if(cmptInputSdate == null){
			cmptInputSdate = "2000-01-01 00:00:00.0";
			return Timestamp.valueOf(cmptInputSdate);
		}else{
			return Timestamp.valueOf(cmptInputSdate);
		}
	}

	public void setCmptInputSdate(String cmptInputSdate) {
		this.cmptInputSdate = cmptInputSdate;
	}

	public Timestamp getCmptInputEdate() {
		if(cmptInputEdate == null){
			cmptInputEdate = "2000-01-01 00:00:00.0";
			return Timestamp.valueOf(cmptInputEdate);
		}
		return Timestamp.valueOf(cmptInputEdate);
	}

	public void setCmptInputEdate(String cmptInputEdate) {
		this.cmptInputEdate = cmptInputEdate;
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

	public Timestamp getClosingDate() {
		if(closingDate == null || closingDate == ""){
			return Timestamp.valueOf(cmptInputEdate);
		}else{
			return Timestamp.valueOf(closingDate);		
		}
	}

	public void setClosingDate(String closingDate) {
		this.closingDate = closingDate;
	}

	public String getSupTrget() {
		return supTrget;
	}

	public void setSupTrget(String supTrget) {
		this.supTrget = supTrget;
	}

	public String getInfofc() {
		return infofc;
	}

	public void setInfofc(String infofc) {
		this.infofc = infofc;
	}

	public String getPblancCn() {
		return pblancCn;
	}

	public void setPblancCn(String pblancCn) {
		this.pblancCn = pblancCn;
	}

	public String getAtchFileId() {
		return atchFileId;
	}

	public void setAtchFileId(String atchFileId) {
		this.atchFileId = atchFileId;
	}

	public Timestamp getCdate() {
		return cdate;
	}

	public void setCdate(Timestamp cdate) {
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

	public String getSanctnCode() {
		return sanctnCode;
	}

	public void setSanctnCode(String sanctnCode) {
		this.sanctnCode = sanctnCode;
	}	
    
}
