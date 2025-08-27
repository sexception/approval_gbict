package egovframework.com.eplatform.gscc.service;

import java.util.Date;

import org.stringtemplate.v4.compiler.CodeGenerator.primary_return;

/**
 * @Class Name : TbCompanyinfoVO.java
 * @Description : TbCompanyinfo VO class
 * @Modification Information
 *
 * @author 이영목
 * @since 20160615
 * @version 1.0
 * @see
 *  
 *  Copyright (C)  All right reserved.
 */
public class TbCompanyinfoVO extends TbCompanyinfoDefaultVO{
    private static final long serialVersionUID = 1L;
    
    /** COMPANYNM */
    private java.lang.String companynm;
    
    /** CEO */
    private java.lang.String ceo;
    
    /** STARTDATE */
    private java.math.BigDecimal startdate;
    
    /** FIRST_TEL */
    private java.lang.String firstTel;
    
    /** FAX */
    private java.lang.String fax;
    
    /** ADDR */
    private java.lang.String addr;
    
    /** HOMEPAGE */
    private java.lang.String homepage;
    
    /** BUSINESS */
    private java.lang.String business;
    
    private java.math.BigDecimal cid;
    
    private String modify;
    
    public String getModify() {
		return modify;
	}

	public void setModify(String modify) {
		this.modify = modify;
	}

	public java.lang.String getCompanynm() {
        return this.companynm;
    }
    
    public void setCompanynm(java.lang.String companynm) {
        this.companynm = companynm;
    }
    
    public java.lang.String getCeo() {
        return this.ceo;
    }
    
    public void setCeo(java.lang.String ceo) {
        this.ceo = ceo;
    }
    
    public java.math.BigDecimal getStartdate() {
        return this.startdate;
    }
    
    public void setStartdate(java.math.BigDecimal startdate) {
        this.startdate = startdate;
    }
    
    public java.lang.String getFirstTel() {
        return this.firstTel;
    }
    
    public void setFirstTel(java.lang.String firstTel) {
        this.firstTel = firstTel;
    }
    
    public java.lang.String getFax() {
        return this.fax;
    }
    
    public void setFax(java.lang.String fax) {
        this.fax = fax;
    }
    
    public java.lang.String getAddr() {
        return this.addr;
    }
    
    public void setAddr(java.lang.String addr) {
        this.addr = addr;
    }
    
    public java.lang.String getHomepage() {
        return this.homepage;
    }
    
    public void setHomepage(java.lang.String homepage) {
        this.homepage = homepage;
    }
    
    public java.lang.String getBusiness() {
        return this.business;
    }
    
    public void setBusiness(java.lang.String business) {
        this.business = business;
    }

	public java.math.BigDecimal getCid() {
		return cid;
	}

	public void setCid(java.math.BigDecimal cid) {
		this.cid = cid;
	}
    
    
}
