package egovframework.com.pohangTp.company.service;

import java.math.BigDecimal;

/**
 * @Class Name : TbSpmgsupbsnsrecsVO.java
 * @Description : TbSpmgsupbsnsrecs VO class
 * @Modification Information
 *
 * @author 이영목
 * @since 20160831
 * @version 1.0
 * @see
 *  
 *  Copyright (C)  All right reserved.
 */
public class TbSpmgsupbsnsrecsVO extends TbSpmgsupbsnsrecsDefaultVO{
    private static final long serialVersionUID = 1L;
    
    /** BSNS_PBLACN */
    private java.math.BigDecimal bsnsPblanc;
    
    /** RECS_SEQ */
    private java.math.BigDecimal recsSeq;
    
    /** NOTICE */
    private java.lang.String notice;
    
    /** OTHBC */
    private java.lang.String othbc;
    
    /** SJ */
    private java.lang.String sj;
    
    /** CN */
    private java.lang.String cn;
    
    /** ATCH_FILE_ID */
    private java.lang.String atchFileId;
    
    /** CDATE */
    private java.util.Date cdate;
    
    /** CNAME */
    private java.lang.String cname;
    
    /** RDCNT */
    private java.math.BigDecimal rdcnt = new BigDecimal(0);
    
    /** 등록자 ID */
    private java.lang.String cid;
    
    /** 조회 수 증가 여부 */
	private boolean plusCount = false;
	
    
    public TbSpmgsupbsnsrecsVO(){
    	
    }
    
    public TbSpmgsupbsnsrecsVO(TbSpmgsupbsnsrecsDefaultVO vo){
    	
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
    
    public java.math.BigDecimal getRecsSeq() {
        return this.recsSeq;
    }
    
    public void setRecsSeq(java.math.BigDecimal recsSeq) {
        this.recsSeq = recsSeq;
    }
    
    public java.lang.String getNotice() {
        return this.notice;
    }
    
    public void setNotice(java.lang.String notice) {
        this.notice = notice;
    }
    
    public java.lang.String getOthbc() {
        return this.othbc;
    }
    
    public void setOthbc(java.lang.String othbc) {
        this.othbc = othbc;
    }
    
    public java.lang.String getSj() {
        return this.sj;
    }
    
    public void setSj(java.lang.String sj) {
        this.sj = sj;
    }
    
    public java.lang.String getCn() {
        return this.cn;
    }
    
    public void setCn(java.lang.String cn) {
        this.cn = cn;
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
    
    public java.math.BigDecimal getRdcnt() {
        return this.rdcnt;
    }
    
    public void setRdcnt(java.math.BigDecimal rdcnt) {
        this.rdcnt = rdcnt;
    }

	public java.lang.String getCid() {
		return cid;
	}

	public void setCid(java.lang.String cid) {
		this.cid = cid;
	}

	public boolean isPlusCount() {
		return plusCount;
	}

	public void setPlusCount(boolean plusCount) {
		this.plusCount = plusCount;
	}
    
}
