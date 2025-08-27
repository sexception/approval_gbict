package egovframework.com.pohangTp.TbDti.service;

/**
  * @FileName : TbDtiTaskVO.java
  * @Project : gbict
  * @Date : 2016. 10. 28. 
  * @작성자 : "JeonHanSeok"
  * @변경이력 :
  * @프로그램 설명 : 수요조사관리_과제접수 VO
  */
public class TbDtiTaskVO extends TbDtiDefaultVO {
		
	private static final long serialVersionUID = 1L;

    /** 수요조사 SEQ */
    private java.math.BigDecimal dtiSeq;
    
    /** 과제 SEQ */
    private java.math.BigDecimal taskSeq;
    
    /** TASK_SJ */
    private java.lang.String taskSj;
    
    /** TASK_STATUS_CD */
    private java.lang.String taskStatusCd;
    
    /** ESNTL_ID */
    private java.lang.String esntlId;
    
    /** CHARGER_NM */
    private java.lang.String chargerNm;
    
    /** CHARGER_EMP */
    private java.lang.String chargerEmp;
    
    /** CHARGER_OFCPS */
    private java.lang.String chargerOfcps;
    
    /** CHARGER_TEL */
    private java.lang.String chargerTel;
    
    /** CHARGER_PHONE */
    private java.lang.String chargerPhone;
    
    /** CHARGER_EMAIL */
    private java.lang.String chargerEmail;
    
    /** ATCH_FILE_ID */
    private java.lang.String atchFileId;
    
    /** CDATE */
    private java.util.Date cdate;
    
    /** CNAME */
    private java.lang.String cname;
    
    /** CORGNZT_ID */
    private java.lang.String corgnztId;
    
    /** RCEPT_DATE */
    private java.util.Date rceptDate;

	public java.math.BigDecimal getDtiSeq() {
		return dtiSeq;
	}

	public void setDtiSeq(java.math.BigDecimal dtiSeq) {
		this.dtiSeq = dtiSeq;
	}

	public java.math.BigDecimal getTaskSeq() {
		return taskSeq;
	}

	public void setTaskSeq(java.math.BigDecimal taskSeq) {
		this.taskSeq = taskSeq;
	}

	public java.lang.String getTaskSj() {
		return taskSj;
	}

	public void setTaskSj(java.lang.String taskSj) {
		this.taskSj = taskSj;
	}

	public java.lang.String getTaskStatusCd() {
		return taskStatusCd;
	}

	public void setTaskStatusCd(java.lang.String taskStatusCd) {
		this.taskStatusCd = taskStatusCd;
	}

	public java.lang.String getEsntlId() {
		return esntlId;
	}

	public void setEsntlId(java.lang.String esntlId) {
		this.esntlId = esntlId;
	}

	public java.lang.String getChargerNm() {
		return chargerNm;
	}

	public void setChargerNm(java.lang.String chargerNm) {
		this.chargerNm = chargerNm;
	}

	public java.lang.String getChargerEmp() {
		return chargerEmp;
	}

	public void setChargerEmp(java.lang.String chargerEmp) {
		this.chargerEmp = chargerEmp;
	}

	public java.lang.String getChargerOfcps() {
		return chargerOfcps;
	}

	public void setChargerOfcps(java.lang.String chargerOfcps) {
		this.chargerOfcps = chargerOfcps;
	}

	public java.lang.String getChargerTel() {
		return chargerTel;
	}

	public void setChargerTel(java.lang.String chargerTel) {
		this.chargerTel = chargerTel;
	}

	public java.lang.String getChargerPhone() {
		return chargerPhone;
	}

	public void setChargerPhone(java.lang.String chargerPhone) {
		this.chargerPhone = chargerPhone;
	}

	public java.lang.String getChargerEmail() {
		return chargerEmail;
	}

	public void setChargerEmail(java.lang.String chargerEmail) {
		this.chargerEmail = chargerEmail;
	}

	public java.lang.String getAtchFileId() {
		return atchFileId;
	}

	public void setAtchFileId(java.lang.String atchFileId) {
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

	public java.util.Date getRceptDate() {
		return rceptDate;
	}

	public void setRceptDate(java.util.Date rceptDate) {
		this.rceptDate = rceptDate;
	}

	
}
