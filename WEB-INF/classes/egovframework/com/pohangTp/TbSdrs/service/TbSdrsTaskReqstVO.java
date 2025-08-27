package egovframework.com.pohangTp.TbSdrs.service;

import java.math.BigDecimal;
import java.util.Date;

/**
 * @FileName : TbSdrsTaskReqstVO
 * @Date : 2016. 8. 8. 
 * @작성자 : "이정우"
 * @프로그램 설명 : 과제신청 (과제정보)
 * @변경이력 :
 */

public class TbSdrsTaskReqstVO extends TbSdrsTaskReqstDefaultVO {
	
	/**과제신청SEQ*/
	private BigDecimal taskReqstSeq;
	
	/**공고정보SEQ*/
	private BigDecimal pblancSeq;
	
	/**공고명*/
	private String pblancName;
	
	/**과제명_한글*/
	private String taskNameKo;
	
	/**과제명_영문*/
	private String taskNameEn;
	
	/**당해연도 사업기간_시작*/
	private String bsnsSdate;
	
	/**당해연도 사업기간_끝*/
	private String bsnsEdate;
	
	/**보안등급*/
	private String scrtyGrad;
	
	/**과제신청일*/
	private String taskRqstdt;
	
	/**과제접수번호*/
	private String rceptNum;
	
	/**핵심키워드_국문*/
	private String coreKwrdKo;
	
	/**핵심키워드_영문*/
	private String coreKwrdEn;
	
	/**진행상태*/
	private String progrsSttus;
	
	/**진행상태명*/
	private String progrsSttusNm;
	
	/**진행상태 사유*/
	private String reason;
	
	/**사업비_정부출연금*/
	private BigDecimal wctGd;
	
	/**사업비_민간부담금_현금*/
	private BigDecimal wctCash;
	
	/**사업비_민간부담금_현물*/
	private BigDecimal wctActhng;
	
	/**사업비_총사업비*/
	private BigDecimal wctSmCoat;
	
	/**주관기간_기관명*/
	private String insttNm;
	
	/**주관기간_사업자등록번호*/
	private String insttBsnsNum;
	
	/**주관기간_주소*/
	private String insttAddr;
	
	/**주관기간_총괄책임자 성명*/
	private String insttRspnberNm;
	
	/**주관기간_총괄책임자_직위*/
	private String insttRspnberPsitn;
	
	/**실무담당자_성명*/
	private String prcafsNm;
	
	/**실무담당자_부서 직위*/
	private String prcafsPsitn;
	
	/**실무담당자_전화번호*/
	private String prcafsTel;
	
	/**실무담당자_휴대폰번호*/
	private String prcafsPhone;
	
	/**실무담당자_팩스*/
	private String prcafsFax;
	
	/**실무담당자_이메일*/
	private String prcafsEmail;
	
	/**첨부파일ID*/
	private String atchFileId;
	
	/**등록일*/
	private Date cdate;
	
	/**등록자*/
	private String cname;
	
	/**등록자 소속*/
	private String corgnztId;

	/** 삭제 여부 */
	private String DelTp;
	
	/** 메모 */
	private String memo;

	public BigDecimal getTaskReqstSeq() {
		return taskReqstSeq;
	}

	public void setTaskReqstSeq(BigDecimal taskReqstSeq) {
		this.taskReqstSeq = taskReqstSeq;
	}

	public BigDecimal getPblancSeq() {
		return pblancSeq;
	}

	public void setPblancSeq(BigDecimal pblancSeq) {
		this.pblancSeq = pblancSeq;
	}
	
	public String getPblancName() {
		return pblancName;
	}

	public void setPblancName(String pblancName) {
		this.pblancName = pblancName;
	}

	public String getTaskNameKo() {
		return taskNameKo;
	}

	public void setTaskNameKo(String taskNameKo) {
		this.taskNameKo = taskNameKo;
	}

	public String getTaskNameEn() {
		return taskNameEn;
	}

	public void setTaskNameEn(String taskNameEn) {
		this.taskNameEn = taskNameEn;
	}

	public String getBsnsSdate() {
		return bsnsSdate;
	}

	public void setBsnsSdate(String bsnsSdate) {
		this.bsnsSdate = bsnsSdate;
	}

	public String getBsnsEdate() {
		return bsnsEdate;
	}

	public void setBsnsEdate(String bsnsEdate) {
		this.bsnsEdate = bsnsEdate;
	}

	public String getScrtyGrad() {
		return scrtyGrad;
	}

	public void setScrtyGrad(String scrtyGrad) {
		this.scrtyGrad = scrtyGrad;
	}

	public String getTaskRqstdt() {
		return taskRqstdt;
	}

	public void setTaskRqstdt(String taskRqstdt) {
		this.taskRqstdt = taskRqstdt;
	}

	public String getRceptNum() {
		return rceptNum;
	}

	public void setRceptNum(String rceptNum) {
		this.rceptNum = rceptNum;
	}

	public String getCoreKwrdKo() {
		return coreKwrdKo;
	}

	public void setCoreKwrdKo(String coreKwrdKo) {
		this.coreKwrdKo = coreKwrdKo;
	}

	public String getCoreKwrdEn() {
		return coreKwrdEn;
	}

	public void setCoreKwrdEn(String coreKwrdEn) {
		this.coreKwrdEn = coreKwrdEn;
	}

	public String getProgrsSttus() {
		return progrsSttus;
	}

	public void setProgrsSttus(String progrsSttus) {
		this.progrsSttus = progrsSttus;
	}
	
	public String getProgrsSttusNm() {
		return progrsSttusNm;
	}

	public void setProgrsSttusNm(String progrsSttusNm) {
		this.progrsSttusNm = progrsSttusNm;
	}

	public String getReason() {
		return reason;
	}

	public void setReason(String reason) {
		this.reason = reason;
	}

	public BigDecimal getWctGd() {
		return wctGd;
	}

	public void setWctGd(BigDecimal wctGd) {
		this.wctGd = wctGd;
	}

	public BigDecimal getWctCash() {
		return wctCash;
	}

	public void setWctCash(BigDecimal wctCash) {
		this.wctCash = wctCash;
	}

	public BigDecimal getWctActhng() {
		return wctActhng;
	}

	public void setWctActhng(BigDecimal wctActhng) {
		this.wctActhng = wctActhng;
	}

	public BigDecimal getWctSmCoat() {
		return wctSmCoat;
	}

	public void setWctSmCoat(BigDecimal wctSmCoat) {
		this.wctSmCoat = wctSmCoat;
	}

	public String getInsttNm() {
		return insttNm;
	}

	public void setInsttNm(String insttNm) {
		this.insttNm = insttNm;
	}

	public String getInsttBsnsNum() {
		return insttBsnsNum;
	}

	public void setInsttBsnsNum(String insttBsnsNum) {
		this.insttBsnsNum = insttBsnsNum;
	}

	public String getInsttAddr() {
		return insttAddr;
	}

	public void setInsttAddr(String insttAddr) {
		this.insttAddr = insttAddr;
	}

	public String getInsttRspnberNm() {
		return insttRspnberNm;
	}

	public void setInsttRspnberNm(String insttRspnberNm) {
		this.insttRspnberNm = insttRspnberNm;
	}

	public String getInsttRspnberPsitn() {
		return insttRspnberPsitn;
	}

	public void setInsttRspnberPsitn(String insttRspnberPsitn) {
		this.insttRspnberPsitn = insttRspnberPsitn;
	}

	public String getPrcafsNm() {
		return prcafsNm;
	}

	public void setPrcafsNm(String prcafsNm) {
		this.prcafsNm = prcafsNm;
	}

	public String getPrcafsPsitn() {
		return prcafsPsitn;
	}

	public void setPrcafsPsitn(String prcafsPsitn) {
		this.prcafsPsitn = prcafsPsitn;
	}

	public String getPrcafsTel() {
		return prcafsTel;
	}

	public void setPrcafsTel(String prcafsTel) {
		this.prcafsTel = prcafsTel;
	}

	public String getPrcafsPhone() {
		return prcafsPhone;
	}

	public void setPrcafsPhone(String prcafsPhone) {
		this.prcafsPhone = prcafsPhone;
	}

	public String getPrcafsFax() {
		return prcafsFax;
	}

	public void setPrcafsFax(String prcafsFax) {
		this.prcafsFax = prcafsFax;
	}

	public String getPrcafsEmail() {
		return prcafsEmail;
	}

	public void setPrcafsEmail(String prcafsEmail) {
		this.prcafsEmail = prcafsEmail;
	}

	public String getAtchFileId() {
		return atchFileId;
	}

	public void setAtchFileId(String atchFileId) {
		this.atchFileId = atchFileId;
	}

	public Date getCdate() {
		return cdate;
	}

	public void setCdate(Date cdate) {
		this.cdate = cdate;
	}

	public String getCname() {
		return cname;
	}

	public void setCname(String cname) {
		this.cname = cname;
	}

	public String getCorgnztId() {
		return corgnztId;
	}

	public void setCorgnztId(String corgnztId) {
		this.corgnztId = corgnztId;
	}

	public String getDelTp() {
		return DelTp;
	}

	public void setDelTp(String delTp) {
		DelTp = delTp;
	}

	public String getMemo() {
		return memo;
	}

	public void setMemo(String memo) {
		this.memo = memo;
	}

}
