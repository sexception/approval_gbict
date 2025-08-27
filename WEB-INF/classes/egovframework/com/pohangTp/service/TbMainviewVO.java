package egovframework.com.pohangTp.service;

import java.io.Serializable;

/**
 * @Class Name : TbMainviewVO.java
 * @Description : TbMainview VO class
 * @Modification Information
 *
 * @author 이영목
 * @since 20160908
 * @version 1.0
 * @see
 *  
 *  Copyright (C)  All right reserved.
 */
public class TbMainviewVO implements Serializable{
    private static final long serialVersionUID = 1L;
    
    /** ESNTL_ID */
    private java.lang.String esntlId;
    
    /** VIEW_INDEX */
    private java.lang.String viewIndex;
    
    /** VIEW_HIDDEN */
    private java.lang.String viewHidden;
    
    private java.lang.String leftHidden;
    
    private java.lang.String rightHidden;
       
    public java.lang.String getEsntlId() {
        return this.esntlId;
    }
    
    public void setEsntlId(java.lang.String esntlId) {
        this.esntlId = esntlId;
    }
    
    public java.lang.String getViewIndex() {
        return this.viewIndex;
    }
    
    public void setViewIndex(java.lang.String viewIndex) {
        this.viewIndex = viewIndex;
    }
    
    public java.lang.String getViewHidden() {
        return this.viewHidden;
    }
    
    public void setViewHidden(java.lang.String viewHidden) {
        this.viewHidden = viewHidden;
    }

	public java.lang.String getLeftHidden() {
		return leftHidden;
	}

	public void setLeftHidden(java.lang.String leftHidden) {
		this.leftHidden = leftHidden;
	}

	public java.lang.String getRightHidden() {
		return rightHidden;
	}

	public void setRightHidden(java.lang.String rightHidden) {
		this.rightHidden = rightHidden;
	}
    
    
    
}
