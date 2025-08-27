package egovframework.com.pohangTp.company.service;

import java.util.List;

/**
 * @Class Name : TbSpmgtaskVO.java
 * @Description : TbSpmgtask VO class
 * @Modification Information
 *
 * @author 이영목
 * @since 20160828
 * @version 1.0
 * @see
 *  
 *  Copyright (C)  All right reserved.
 */
public class TbSpmgtaskVO extends TbSpmgtaskDefaultVO{
    private static final long serialVersionUID = 1L;
    
    /** TASK_SEQ */
    private java.math.BigDecimal taskSeq;
    
    /** BSNS_PBLANC */
    private java.math.BigDecimal bsnsPblanc;
    
    /** PBLANC_SJ */
    private java.lang.String pblancSj;
    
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
    
    /** 에러로그 남기기 */
    private java.lang.String errormsg = "";
    
    private List<TbSpmgtaskVO> tbSpmgtaskVOList;
    
    public List<TbSpmgtaskVO> getTbSpmgtaskVOList() {
		return tbSpmgtaskVOList;
	}

	public void setTbSpmgtaskVOList(List<TbSpmgtaskVO> tbSpmgtaskVOList) {
		this.tbSpmgtaskVOList = tbSpmgtaskVOList;
	}

	public java.math.BigDecimal getTaskSeq() {
        return this.taskSeq;
    }
    
    public void setTaskSeq(java.math.BigDecimal taskSeq) {
        this.taskSeq = taskSeq;
    }
    
    public java.math.BigDecimal getBsnsPblanc() {
        return this.bsnsPblanc;
    }
    
    public void setBsnsPblanc(java.math.BigDecimal bsnsPblanc) {
        this.bsnsPblanc = bsnsPblanc;
    }
    
    public java.lang.String getPblancSj() {
        return this.pblancSj;
    }
    
    public void setPblancSj(java.lang.String pblancSj) {
        this.pblancSj = pblancSj;
    }
    
    public java.lang.String getTaskStatusCd() {
        return this.taskStatusCd;
    }
    
    public void setTaskStatusCd(java.lang.String taskStatusCd) {
        this.taskStatusCd = taskStatusCd;
    }
    
    public java.lang.String getEsntlId() {
        return this.esntlId;
    }
    
    public void setEsntlId(java.lang.String esntlId) {
        this.esntlId = esntlId;
    }
    
    public java.lang.String getChargerNm() {
        return this.chargerNm;
    }
    
    public void setChargerNm(java.lang.String chargerNm) {
        this.chargerNm = chargerNm;
    }
    
    public java.lang.String getChargerEmp() {
        return this.chargerEmp;
    }
    
    public void setChargerEmp(java.lang.String chargerEmp) {
        this.chargerEmp = chargerEmp;
    }
    
    public java.lang.String getChargerOfcps() {
        return this.chargerOfcps;
    }
    
    public void setChargerOfcps(java.lang.String chargerOfcps) {
        this.chargerOfcps = chargerOfcps;
    }
    
    public java.lang.String getChargerTel() {
        return this.chargerTel;
    }
    
    public void setChargerTel(java.lang.String chargerTel) {
        this.chargerTel = chargerTel;
    }
    
    public java.lang.String getChargerPhone() {
        return this.chargerPhone;
    }
    
    public void setChargerPhone(java.lang.String chargerPhone) {
        this.chargerPhone = chargerPhone;
    }
    
    public java.lang.String getChargerEmail() {
        return this.chargerEmail;
    }
    
    public void setChargerEmail(java.lang.String chargerEmail) {
        this.chargerEmail = chargerEmail;
    }
    
    public java.lang.String getAtchFileId() {
        return this.atchFileId;
    }
    
    public void setAtchFileId(java.lang.String atchFileId) {
        this.atchFileId = atchFileId;
    }
    
    public java.util.Date getCdate() {
        return this.cdate;
    }
    
    public void setCdate(java.util.Date cdate) {
        this.cdate = cdate;
    }
    
    public java.lang.String getCname() {
        return this.cname;
    }
    
    public void setCname(java.lang.String cname) {
        this.cname = cname;
    }
    
    public java.lang.String getCorgnztId() {
        return this.corgnztId;
    }
    
    public void setCorgnztId(java.lang.String corgnztId) {
        this.corgnztId = corgnztId;
    }
    
    public java.util.Date getRceptDate() {
        return this.rceptDate;
    }
    
    public void setRceptDate(java.util.Date rceptDate) {
        this.rceptDate = rceptDate;
    }

	public java.lang.String getErrormsg() {
		return errormsg;
	}

	public void setErrormsg(java.lang.String errormsg) {
		this.errormsg = errormsg;
	}
    
}
