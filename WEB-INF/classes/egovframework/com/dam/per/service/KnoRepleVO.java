package egovframework.com.dam.per.service;

public class KnoRepleVO {
	
	/**
	 * 지식 리플 Id
	 */
	 private String knoRepleId ;
	/**
	 * 지식 Id
	 */	 
	 private String knoId;
	/**
	 * 지식 리플 내용
	 */
	 private String knoRepleCn = "";
	/** 
	 * 최초등록아이디
	 */
	private String frstRegisterId = "";		
	/** 
	 * 최초등록시점
	 */
	private String frstRegisterPnttm = "";
	/**
	 * 최종수정자ID
	 */
	private String lastUpdusrId = "";
	/**
	 * 최종수정시점
	 */
	private String lastUpdusrPnttm = "";
	/**
	 * 삭제 유무
	 */
	private String deleteAt ="";
	/**
	 * 등록자 이름
	 */
	private String frstRegisterNm = "";
	
	
	
	public String getFrstRegisterNm() {
		return frstRegisterNm;
	}
	public void setFrstRegisterNm(String frstRegisterNm) {
		this.frstRegisterNm = frstRegisterNm;
	}
	public String getKnoRepleId() {
		return knoRepleId;
	}
	public void setKnoRepleId(String knoRepleId) {
		this.knoRepleId = knoRepleId;
	}
	public String getKnoId() {
		return knoId;
	}
	public void setKnoId(String knoId) {
		this.knoId = knoId;
	}
	public String getKnoRepleCn() {
		return knoRepleCn;
	}
	public void setKnoRepleCn(String knoRepleCn) {
		this.knoRepleCn = knoRepleCn;
	}
	public String getFrstRegisterId() {
		return frstRegisterId;
	}
	public void setFrstRegisterId(String frstRegisterId) {
		this.frstRegisterId = frstRegisterId;
	}
	public String getFrstRegisterPnttm() {
		return frstRegisterPnttm;
	}
	public void setFrstRegisterPnttm(String frstRegisterPnttm) {
		this.frstRegisterPnttm = frstRegisterPnttm;
	}
	public String getLastUpdusrId() {
		return lastUpdusrId;
	}
	public void setLastUpdusrId(String lastUpdusrId) {
		this.lastUpdusrId = lastUpdusrId;
	}
	public String getLastUpdusrPnttm() {
		return lastUpdusrPnttm;
	}
	public void setLastUpdusrPnttm(String lastUpdusrPnttm) {
		this.lastUpdusrPnttm = lastUpdusrPnttm;
	}
	public String getDeleteAt() {
		return deleteAt;
	}
	public void setDeleteAt(String deleteAt) {
		this.deleteAt = deleteAt;
	}
	
	
}
