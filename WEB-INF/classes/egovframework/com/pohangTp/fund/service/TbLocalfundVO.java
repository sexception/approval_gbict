package egovframework.com.pohangTp.fund.service;

import java.util.ArrayList;
import java.util.List;

/**
 * @Class Name : TbLocalfundVO.java
 * @Description : TbLocalfund VO class
 * @Modification Information
 *
 * @author 이영목
 * @since 20170328
 * @version 1.0
 * @see
 *  
 *  Copyright (C)  All right reserved.
 */
public class TbLocalfundVO extends TbLocalfundDefaultVO{
    private static final long serialVersionUID = 1L;
    
    /** APPRO_KEY (전표키) */
    private java.lang.String approKey;
    
    /** APPRO_STATE (결재상태) */
    private java.lang.String approState;
    
    /** SUBJECT (제목) */
    private java.lang.String subject;
    
    /** UP_DATE (상신일자) */
    private java.util.Date upDate;
    
    /** ESNTL_ID (담당자 UID) */
    private java.lang.String esntlId;
    
    /** ATCH_FILE_ID (첨부파일) */
    private String atchFileId;
    
    /** 전표관리 키값 LIST에 임시로 담기 */
    List<String> approKeyList = new ArrayList<String>();
    
    public java.lang.String getApproKey() {
        return this.approKey;
    }
    
    public void setApproKey(java.lang.String approKey) {
        this.approKey = approKey;
    }
    
    public java.lang.String getApproState() {
        return this.approState;
    }
    
    public void setApproState(java.lang.String approState) {
        this.approState = approState;
    }
    
    public java.lang.String getSubject() {
        return this.subject;
    }
    
    public void setSubject(java.lang.String subject) {
        this.subject = subject;
    }
    
    public java.util.Date getUpDate() {
        return this.upDate;
    }
    
    public void setUpDate(java.util.Date upDate) {
        this.upDate = upDate;
    }
    
    public java.lang.String getEsntlId() {
        return this.esntlId;
    }
    
    public void setEsntlId(java.lang.String esntlId) {
        this.esntlId = esntlId;
    }

	public String getAtchFileId() {
		return atchFileId;
	}

	public void setAtchFileId(String atchFileId) {
		this.atchFileId = atchFileId;
	}

	public List<String> getApproKeyList() {
		return approKeyList;
	}

	public void setApproKeyList(List<String> approKeyList) {
		this.approKeyList = approKeyList;
	}
}
