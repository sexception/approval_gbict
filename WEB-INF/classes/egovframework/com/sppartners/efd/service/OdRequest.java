package egovframework.com.sppartners.efd.service;

import java.io.Serializable;

/**
 * 공문접수신청에 대한 model 클래스를 정의한다.
 * 
 * @author 임종호
 * @since 2016. 10. 27.
 * @version 1.0
 * @see
 * <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 * 2016. 10. 27.  임종호          최초 생성
 *
 * </pre>
 */
@SuppressWarnings("serial")
public class OdRequest implements Serializable {
	/** 공문접수신청ID */
	private String odrId;

	/** 제목 */
	private String odSj;

	/** 접수일자 */
	private String rceptDate;

	/** 보낸기관명 */
	private String sendNm;

	/** 문서번호 */
	private String sendDocNo;

	/** 발신일 */
	private String sendDate;

	/** 담당자ID */
	private String chargerId;
	
	/** 담당자명 */
	private String chargerNm;

	/** 공문내용 */
	private String odCn;

	/** 특이사항 */
	private String etc;

	/** 붙임 */
	private String attachNm;

	/** 등록일자 */
	private String regDate;
	
	/** 등록자 */
	private String regId;

	/** 접수품의정보ID */
	private String odrCnsulId;
	
	/** 품의정보ID */
	private String cnsulId;
	
	/** 첨부파일ID */
	private String atchFileId;

	public String getOdrId() {
		return odrId;
	}

	public void setOdrId(String odrId) {
		this.odrId = odrId;
	}

	public String getOdSj() {
		return odSj;
	}

	public void setOdSj(String odSj) {
		this.odSj = odSj;
	}

	public String getRceptDate() {
		return rceptDate;
	}

	public void setRceptDate(String rceptDate) {
		this.rceptDate = rceptDate;
	}

	public String getSendNm() {
		return sendNm;
	}

	public void setSendNm(String sendNm) {
		this.sendNm = sendNm;
	}

	public String getSendDocNo() {
		return sendDocNo;
	}

	public void setSendDocNo(String sendDocNo) {
		this.sendDocNo = sendDocNo;
	}

	public String getSendDate() {
		return sendDate;
	}

	public void setSendDate(String sendDate) {
		this.sendDate = sendDate;
	}

	public String getChargerId() {
		return chargerId;
	}

	public void setChargerId(String chargerId) {
		this.chargerId = chargerId;
	}

	public String getOdCn() {
		return odCn;
	}

	public void setOdCn(String odCn) {
		this.odCn = odCn;
	}

	public String getEtc() {
		return etc;
	}

	public void setEtc(String etc) {
		this.etc = etc;
	}

	public String getAttachNm() {
		return attachNm;
	}

	public void setAttachNm(String attachNm) {
		this.attachNm = attachNm;
	}

	public String getRegDate() {
		return regDate;
	}

	public void setRegDate(String regDate) {
		this.regDate = regDate;
	}

	public String getRegId() {
		return regId;
	}

	public void setRegId(String regId) {
		this.regId = regId;
	}

	public String getOdrCnsulId() {
		return odrCnsulId;
	}

	public void setOdrCnsulId(String odrCnsulId) {
		this.odrCnsulId = odrCnsulId;
	}

	public String getCnsulId() {
		return cnsulId;
	}

	public void setCnsulId(String cnsulId) {
		this.cnsulId = cnsulId;
	}

	public String getAtchFileId() {
		return atchFileId;
	}

	public void setAtchFileId(String atchFileId) {
		this.atchFileId = atchFileId;
	}

	public String getChargerNm() {
		return chargerNm;
	}

	public void setChargerNm(String chargerNm) {
		this.chargerNm = chargerNm;
	}
	
	
}
