package egovframework.com.pohangTp.company.service;

import java.io.Serializable;

import egovframework.com.pohangTp.TbSpmg.service.TbSpmgSuprealmVO;

/**
 * @Class Name : TbSpmgsuprealmtaskVO.java
 * @Description : TbSpmgsuprealmtask VO class
 * @Modification Information
 *
 * @author 이영목
 * @since 20160826
 * @version 1.0
 * @see
 *  
 *  Copyright (C)  All right reserved.
 */
public class TbSpmgsuprealmtaskVO implements Serializable {
    private static final long serialVersionUID = 1L;
    
    /** BSNS_PBLANC */
    private java.math.BigDecimal bsnsPblanc;
    
    /** TASK_SEQ */
    private java.math.BigDecimal taskSeq;
    
    /** SUP_REALM_SEQ */
    private java.math.BigDecimal supRealmSeq;
    
    public TbSpmgsuprealmtaskVO() {
		// TODO Auto-generated constructor stub
	}
    
    public TbSpmgsuprealmtaskVO(TbSpmgSuprealmVO tbSpmgSuprealmVO) {
		// TODO Auto-generated constructor stub
    	this.bsnsPblanc = tbSpmgSuprealmVO.getBsnsPblanc();
    	this.supRealmSeq = tbSpmgSuprealmVO.getSupRealmSeq();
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
    
    public java.math.BigDecimal getSupRealmSeq() {
        return this.supRealmSeq;
    }
    
    public void setSupRealmSeq(java.math.BigDecimal supRealmSeq) {
        this.supRealmSeq = supRealmSeq;
    }
    
}
