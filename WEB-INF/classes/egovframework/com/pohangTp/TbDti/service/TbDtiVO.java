package egovframework.com.pohangTp.TbDti.service;

import java.sql.Timestamp;

/**
  * @FileName : TbDtiVO.java
  * @Project : gbict
  * @Date : 2016. 10. 27. 
  * @작성자 : "JeonHanSeok"
  * @변경이력 :
  * @프로그램 설명 : 수요조사관리 VO
  */
public class TbDtiVO extends TbDtiDefaultVO {
		
	private static final long serialVersionUID = 1L;

    /** 연구과제 SEQ */
    private java.math.BigDecimal dtiSeq;
    
    /** 사업상태 */
    private String dtiStatusCd;

    /** 연구과제명     */
    private String dtiName;      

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
    private String dtiCn;
    
    /** 첨부파일 ID */
    private String atchFileId;
    
    /** 등록일 */
    private java.util.Date cdate;
    
    /** 등록자 */
    private java.lang.String cname;
    
    /** 등록자 소속 */
    private java.lang.String corgnztId;
    
    /** 접수 현황 */
    private java.math.BigDecimal taskCount;    
    
    /** 결재상신 */
 	private String sanctnCode;

 	/**  삭제 여부 */
 	private String DelTp;

	public java.math.BigDecimal getDtiSeq() {
		return dtiSeq;
	}

	public void setDtiSeq(java.math.BigDecimal dtiSeq) {
		this.dtiSeq = dtiSeq;
	}

	public String getDtiStatusCd() {
		return dtiStatusCd;
	}

	public void setDtiStatusCd(String dtiStatusCd) {
		this.dtiStatusCd = dtiStatusCd;
	}

	public String getDtiName() {
		return dtiName;
	}

	public void setDtiName(String dtiName) {
		this.dtiName = dtiName;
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
		if(closingDate == null){
			closingDate = "2000-01-01 00:00:00.0";
			return Timestamp.valueOf(closingDate);
		}
		return Timestamp.valueOf(closingDate);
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

	public String getDtiCn() {
		return dtiCn;
	}

	public void setDtiCn(String dtiCn) {
		this.dtiCn = dtiCn;
	}

	public String getAtchFileId() {
		return atchFileId;
	}

	public void setAtchFileId(String atchFileId) {
		this.atchFileId = atchFileId;
	}
	
	public java.util.Date getCdate() {
		return cdate;
	}

	public void setCdate(java.util.Date cdate) {
		this.cdate = cdate;
	}

	public java.lang.String getCname() {
		return cname;
	}

	public void setCname(java.lang.String cname) {
		this.cname = cname;
	}

	public java.lang.String getCorgnztId() {
		return corgnztId;
	}

	public void setCorgnztId(java.lang.String corgnztId) {
		this.corgnztId = corgnztId;
	}

	public java.math.BigDecimal getTaskCount() {
		return taskCount;
	}

	public void setTaskCount(java.math.BigDecimal taskCount) {
		this.taskCount = taskCount;
	}

	public String getSanctnCode() {
		return sanctnCode;
	}

	public void setSanctnCode(String sanctnCode) {
		this.sanctnCode = sanctnCode;
	}

	public String getDelTp() {
		return DelTp;
	}

	public void setDelTp(String delTp) {
		DelTp = delTp;
	}  
 	
}
