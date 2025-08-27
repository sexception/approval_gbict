package egovframework.com.dam.per.service;

public class KnoSttemntVO {
	/**
	* 지식 Id
	*/	 
	private String knoId;
	/**
	 * 지식 신고 Id
	 */
	private String knoSttemntId;
	/**
	 * 지식 신고 내용
	 */
	private String knoSttemntCn;
	/** 
	 * 최초등록아이디
	 */
	private String frstRegisterId = "";		
	/** 
	 * 최초등록시점
	 */
	private String frstRegisterPnttm = "";
	/** 
	 * 사용자명
	 */
	private String userNm = "";
	
	
	public String getUserNm() {
		return userNm;
	}
	public void setUserNm(String userNm) {
		this.userNm = userNm;
	}
	public String getKnoId() {
		return knoId;
	}
	public void setKnoId(String knoId) {
		this.knoId = knoId;
	}
	public String getKnoSttemntId() {
		return knoSttemntId;
	}
	public void setKnoSttemntId(String knoSttemntId) {
		this.knoSttemntId = knoSttemntId;
	}
	public String getKnoSttemntCn() {
		return knoSttemntCn;
	}
	public void setKnoSttemntCn(String knoSttemntCn) {
		this.knoSttemntCn = knoSttemntCn;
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
	
	
}
