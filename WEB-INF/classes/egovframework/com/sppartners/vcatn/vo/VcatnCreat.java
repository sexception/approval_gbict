package egovframework.com.sppartners.vcatn.vo;

import egovframework.com.cmm.ComDefaultVO;

public class VcatnCreat extends ComDefaultVO {

	private static final long serialVersionUID = 1L;

	/**
	 * 휴가 생성 정보 ID
	 */
	private String vcatnCreatId;
	/**
	 * 휴가 사용 정보 ID
	 */
	private String vcatnUseId;
	/**
	 * 생성 휴가 일수
	 */
	private String vcatnCreatDaycnt;
	/**
	 * 휴가 사용 일수
	 */
	private String vcatnUseDaycnt;
	/**
	 * 생성년도
	 */
	private String creatYear;
	/**
	 * 생성 휴가 구분
	 */
	private String vcatnCreatSe;
	/**
	 * 업무사용자 ID
	 */
	private String esntlId;
	/**
	 * 업무 사용자 부서ID
	 */
	private String orgnztId;
	/**
	 * 최초 등록 시점
	 */
	private String firstRegistPnttm;
	/**
	 * 휴가 시작일
	 */	
	private String vcatnBgnde;
	/**
	 * 휴가 종료일
	 */		
	private String vcatnEndde;
	/**
	 * 사용년도
	 */	
	private String useYear;
	/**
	 * 휴가 사유
	 */
	private String vcatnDc;
	/**
	 * 연락처
	 */
	private String vcatnCttpc;
	/**
	 * 결재상태
	 */	
	private String sanctnSttus;
	/**
	 * 결재자ID
	 */
	private String sanctnerId;
	/**
	 * 결재시점
	 */
	private String sanctnPnttm;
	/**
	 * 휴가 사용 구분
	 */
	private String vcatnSe;
	
	/** 휴가 사용 구분 명 */
	private String vcatnSeNm;
	/**
	 * 휴가 사용자명
	 */
	private String userNm;
	/**
	 * 휴가 코드네임
	 */
	private String codeNm;
	
	
	
	
	public String getCodeNm() {
		return codeNm;
	}
	public void setCodeNm(String codeNm) {
		this.codeNm = codeNm;
	}
	public String getOrgnztId() {
		return orgnztId;
	}
	public void setOrgnztId(String orgnztId) {
		this.orgnztId = orgnztId;
	}
	public String getUserNm() {
		return userNm;
	}
	public void setUserNm(String userNm) {
		this.userNm = userNm;
	}
	public String getVcatnSe() {
		return vcatnSe;
	}
	public void setVcatnSe(String vcatnSe) {
		this.vcatnSe = vcatnSe;
	}
	public String getVcatnUseId() {
		return vcatnUseId;
	}
	public void setVcatnUseId(String vcatnUseId) {
		this.vcatnUseId = vcatnUseId;
	}
	public String getVcatnUseDaycnt() {
		return vcatnUseDaycnt;
	}
	public void setVcatnUseDaycnt(String vcatnUseDaycnt) {
		this.vcatnUseDaycnt = vcatnUseDaycnt;
	}
	public String getVcatnBgnde() {
		return vcatnBgnde;
	}
	public void setVcatnBgnde(String vcatnBgnde) {
		this.vcatnBgnde = vcatnBgnde;
	}
	public String getVcatnEndde() {
		return vcatnEndde;
	}
	public void setVcatnEndde(String vcatnEndde) {
		this.vcatnEndde = vcatnEndde;
	}
	public String getUseYear() {
		return useYear;
	}
	public void setUseYear(String useYear) {
		this.useYear = useYear;
	}
	public String getVcatnDc() {
		return vcatnDc;
	}
	public void setVcatnDc(String vcatnDc) {
		this.vcatnDc = vcatnDc;
	}
	public String getVcatnCttpc() {
		return vcatnCttpc;
	}
	public void setVcatnCttpc(String vcatnCttpc) {
		this.vcatnCttpc = vcatnCttpc;
	}
	public String getSanctnSttus() {
		return sanctnSttus;
	}
	public void setSanctnSttus(String sanctnSttus) {
		this.sanctnSttus = sanctnSttus;
	}
	public String getSanctnerId() {
		return sanctnerId;
	}
	public void setSanctnerId(String sanctnerId) {
		this.sanctnerId = sanctnerId;
	}
	public String getSanctnPnttm() {
		return sanctnPnttm;
	}
	public void setSanctnPnttm(String sanctnPnttm) {
		this.sanctnPnttm = sanctnPnttm;
	}
	public String getVcatnCreatId() {
		return vcatnCreatId;
	}
	public void setVcatnCreatId(String vcatnCreatId) {
		this.vcatnCreatId = vcatnCreatId;
	}
	public String getVcatnCreatDaycnt() {
		return vcatnCreatDaycnt;
	}
	public void setVcatnCreatDaycnt(String vcatnCreatDaycnt) {
		this.vcatnCreatDaycnt = vcatnCreatDaycnt;
	}
	public String getCreatYear() {
		return creatYear;
	}
	public void setCreatYear(String creatYear) {
		this.creatYear = creatYear;
	}
	public String getVcatnCreatSe() {
		return vcatnCreatSe;
	}
	public void setVcatnCreatSe(String vcatnCreatSe) {
		this.vcatnCreatSe = vcatnCreatSe;
	}
	public String getEsntlId() {
		return esntlId;
	}
	public void setEsntlId(String esntlId) {
		this.esntlId = esntlId;
	}
	public String getFirstRegistPnttm() {
		return firstRegistPnttm;
	}
	public void setFirstRegistPnttm(String firstRegistPnttm) {
		this.firstRegistPnttm = firstRegistPnttm;
	}
	public String getVcatnSeNm() {
		return vcatnSeNm;
	}
	public void setVcatnSeNm(String vcatnSeNm) {
		this.vcatnSeNm = vcatnSeNm;
	}
}
