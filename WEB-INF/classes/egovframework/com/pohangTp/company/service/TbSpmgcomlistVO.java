package egovframework.com.pohangTp.company.service;

/**
 * @Class Name : TbSpmgcomlistVO.java
 * @Description : TbSpmgcomlist VO class
 * @Modification Information
 *
 * @author 이영목
 * @since 20160528
 * @version 1.0
 * @see
 *  
 *  Copyright (C)  All right reserved.
 */
public class TbSpmgcomlistVO extends TbSpmgcomlistDefaultVO{
    private static final long serialVersionUID = 1L;
    
    /** BSNS_PBLANC */
    private java.math.BigDecimal bsnsPblanc;
    
    /** TASK_SEQ */
    private java.math.BigDecimal taskSeq;
    
    /** BSNS_NUM */
    private java.lang.String bsnsNum;
    
    /** BSNS_NAME */
    private java.lang.String bsnsName;
    
    /** PBLANC_SJ */
    private java.lang.String pblancSj;
    
    /** BSNS_SDATE */
    private java.lang.String bsnsSdate;
    
    /** BSNS_EDATE */
    private java.lang.String bsnsEdate;
    
    /** TASK_STATUS_CD */
    private java.lang.String taskStatusCd;
    
    /** BSNS_STATUS_CD */
    private java.lang.String bsnsStatusCd;
    
    /** PB_CDATE */
    private java.util.Date pbCdate;
    
    /** PB_CNAME */
    private java.lang.String pbCname;
    
    /** PB_CORGNZT_ID */
    private java.lang.String pbCorgnztId;
    
    /** TS_CDATE */
    private java.util.Date tsCdate;
    
    /** TS_CNAME */
    private java.lang.String tsCname;
    
    /** TS_CORGNZT_ID */
    private java.lang.String tsCorgnztId;
    
    /** 기업이름 */
    private java.lang.String tsEntname;
    
    private java.lang.String entrprsMberId;
    
    public TbSpmgcomlistVO(){
    	
    }
    
    public TbSpmgcomlistVO(TbSpmgcomlistDefaultVO vo){
    	
    	this.setSearchCondition(vo.getSearchCondition());
        this.setSearchKeyword(vo.getSearchKeyword());
        this.setSearchUseYn(vo.getSearchUseYn());
        this.setPageIndex(vo.getPageIndex());
        this.setPageUnit(vo.getPageUnit());
        this.setPageSize(vo.getPageSize());
        this.setFirstIndex(vo.getFirstIndex());
        this.setLastIndex(vo.getLastIndex());
        this.setRecordCountPerPage(vo.getRecordCountPerPage());
    	
    }
    public java.math.BigDecimal getBsnsPblanc() {
        return this.bsnsPblanc;
    }
    
    public void setBsnsPblanc(java.math.BigDecimal bsnsPblanc) {
        this.bsnsPblanc = bsnsPblanc;
    }
    
    public java.math.BigDecimal getTaskSeq() {
        return this.taskSeq;
    }
    
    public void setTaskSeq(java.math.BigDecimal taskSeq) {
        this.taskSeq = taskSeq;
    }
    
    public java.lang.String getBsnsNum() {
        return this.bsnsNum;
    }
    
    public void setBsnsNum(java.lang.String bsnsNum) {
        this.bsnsNum = bsnsNum;
    }
    
    public java.lang.String getBsnsName() {
        return this.bsnsName;
    }
    
    public void setBsnsName(java.lang.String bsnsName) {
        this.bsnsName = bsnsName;
    }
    
    public java.lang.String getPblancSj() {
        return this.pblancSj;
    }
    
    public void setPblancSj(java.lang.String pblancSj) {
        this.pblancSj = pblancSj;
    }
    
    public java.lang.String getBsnsSdate() {
        return this.bsnsSdate;
    }
    
    public void setBsnsSdate(java.lang.String bsnsSdate) {
        this.bsnsSdate = bsnsSdate;
    }
    
    public java.lang.String getBsnsEdate() {
        return this.bsnsEdate;
    }
    
    public void setBsnsEdate(java.lang.String bsnsEdate) {
        this.bsnsEdate = bsnsEdate;
    }
    
    public java.lang.String getTaskStatusCd() {
        return this.taskStatusCd;
    }
    
    public void setTaskStatusCd(java.lang.String taskStatusCd) {
        this.taskStatusCd = taskStatusCd;
    }
    
    public java.lang.String getBsnsStatusCd() {
		return bsnsStatusCd;
	}

	public void setBsnsStatusCd(java.lang.String bsnsStatusCd) {
		this.bsnsStatusCd = bsnsStatusCd;
	}

	public java.util.Date getPbCdate() {
        return this.pbCdate;
    }
    
    public void setPbCdate(java.util.Date pbCdate) {
        this.pbCdate = pbCdate;
    }
    
    public java.lang.String getPbCname() {
        return this.pbCname;
    }
    
    public void setPbCname(java.lang.String pbCname) {
        this.pbCname = pbCname;
    }
    
    public java.lang.String getPbCorgnztId() {
        return this.pbCorgnztId;
    }
    
    public void setPbCorgnztId(java.lang.String pbCorgnztId) {
        this.pbCorgnztId = pbCorgnztId;
    }
    
    public java.util.Date getTsCdate() {
        return this.tsCdate;
    }
    
    public void setTsCdate(java.util.Date tsCdate) {
        this.tsCdate = tsCdate;
    }
    
    public java.lang.String getTsCname() {
        return this.tsCname;
    }
    
    public void setTsCname(java.lang.String tsCname) {
        this.tsCname = tsCname;
    }
    
    public java.lang.String getTsCorgnztId() {
        return this.tsCorgnztId;
    }
    
    public void setTsCorgnztId(java.lang.String tsCorgnztId) {
        this.tsCorgnztId = tsCorgnztId;
    }

	public java.lang.String getTsEntname() {
		return tsEntname;
	}

	public void setTsEntname(java.lang.String tsEntname) {
		this.tsEntname = tsEntname;
	}

	public java.lang.String getEntrprsMberId() {
		return entrprsMberId;
	}

	public void setEntrprsMberId(java.lang.String entrprsMberId) {
		this.entrprsMberId = entrprsMberId;
	}
    
    
}
