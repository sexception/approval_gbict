package egovframework.com.sppartners.efd.service;

import java.io.Serializable;

/**
 * 품의정보에 대한 model 클래스를 정의한다.
 * 
 * @author 임종호
 * @since 2016. 7. 7.
 * @version 1.0
 * @see <pre>
 * << 개정이력(Modification Information) >>
 * 
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 * 2016. 7. 7.  임종호          최초 생성
 *
 * </pre>
 */
@SuppressWarnings("serial")
public class Cnsul implements Serializable {
	/** 품의정보ID */
	private String cnsulId;

	/** 결재정보ID */
	private String sanctnId;

	/** 첨부파일ID */
	private String atchFileId;

	/** 문서양식ID */
	private String docFormId;

	/** 품의제목 */
	private String cnsulSj;

	/** 신청인ID */
	private String applcntId;

	/** 신청인 부서 아이디 */
	private String applcntdeptId;

	/** 신청인 부서 이름 */
	private String applcntdeptName;

	/** 신청일시 */
	private String reqstDt;

	/** 품의정보상태 (공통코드 COM102 01:작성, 02:상신, 03:반려, 04:결재완료) */
	private String cnsulSttus;

	/** 지식공유여부 */
	private String knwldgCnrsAt;

	/** 이관인ID */
	private String transusrId;

	/** 이관일시 */
	private String transDt;

	/** 문서번호 */
	private String docNo;

	/** 문서번호생성년도 */
	private String docNoYear;

	/** 문서번호시퀀스 */
	private Integer docNoSeq;

	/** 근거문서 */
	private String basisDoc;

	/** 접수품의정보ID */
	private String rcverCnsulId;

	/** 보안문서여부 */
	private String privateAt;

	public String getCnsulId() {
		return cnsulId;
	}

	public void setCnsulId(String cnsulId) {
		this.cnsulId = cnsulId;
	}

	public String getSanctnId() {
		return sanctnId;
	}

	public void setSanctnId(String sanctnId) {
		this.sanctnId = sanctnId;
	}

	public String getAtchFileId() {
		return atchFileId;
	}

	public void setAtchFileId(String atchFileId) {
		this.atchFileId = atchFileId;
	}

	public String getDocFormId() {
		return docFormId;
	}

	public void setDocFormId(String docFormId) {
		this.docFormId = docFormId;
	}

	public String getCnsulSj() {
		return cnsulSj;
	}

	public void setCnsulSj(String cnsulSj) {
		this.cnsulSj = cnsulSj;
	}

	public String getApplcntId() {
		return applcntId;
	}

	public void setApplcntId(String applcntId) {
		this.applcntId = applcntId;
	}

	public String getReqstDt() {
		return reqstDt;
	}

	public void setReqstDt(String reqstDt) {
		this.reqstDt = reqstDt;
	}

	public String getCnsulSttus() {
		return cnsulSttus;
	}

	public void setCnsulSttus(String cnsulSttus) {
		this.cnsulSttus = cnsulSttus;
	}

	public String getKnwldgCnrsAt() {
		return knwldgCnrsAt;
	}

	public void setKnwldgCnrsAt(String knwldgCnrsAt) {
		this.knwldgCnrsAt = knwldgCnrsAt;
	}

	public String getTransusrId() {
		return transusrId;
	}

	public void setTransusrId(String transusrId) {
		this.transusrId = transusrId;
	}

	public String getTransDt() {
		return transDt;
	}

	public void setTransDt(String transDt) {
		this.transDt = transDt;
	}

	public String getDocNo() {
		return docNo;
	}

	public void setDocNo(String docNo) {
		this.docNo = docNo;
	}

	public String getBasisDoc() {
		return basisDoc;
	}

	public void setBasisDoc(String basisDoc) {
		this.basisDoc = basisDoc;
	}

	public String getRcverCnsulId() {
		return rcverCnsulId;
	}

	public void setRcverCnsulId(String rcverCnsulId) {
		this.rcverCnsulId = rcverCnsulId;
	}

	public String getDocNoYear() {
		return docNoYear;
	}

	public void setDocNoYear(String docNoYear) {
		this.docNoYear = docNoYear;
	}

	public Integer getDocNoSeq() {
		return docNoSeq;
	}

	public void setDocNoSeq(Integer docNoSeq) {
		this.docNoSeq = docNoSeq;
	}

	public String getPrivateAt() {
		return privateAt;
	}

	public void setPrivateAt(String privateAt) {
		this.privateAt = privateAt;
	}

	public String getApplcntdeptId() {
		return applcntdeptId;
	}

	public void setApplcntdeptId(String applcntdeptId) {
		this.applcntdeptId = applcntdeptId;
	}

	public String getApplcntdeptName() {
		return applcntdeptName;
	}

	public void setApplcntdeptName(String applcntdeptName) {
		this.applcntdeptName = applcntdeptName;
	}

	@Override
	public String toString() {
		StringBuilder builder = new StringBuilder();
		builder.append("Cnsul [cnsulId=").append(cnsulId).append(", sanctnId=")
				.append(sanctnId).append(", atchFileId=").append(atchFileId)
				.append(", docFormId=").append(docFormId).append(", cnsulSj=")
				.append(cnsulSj).append(", applcntId=").append(applcntId)
				.append(", applcntdeptId=").append(applcntdeptId)
				.append(", applcntdeptName=").append(applcntdeptName)
				.append(", reqstDt=").append(reqstDt).append(", cnsulSttus=")
				.append(cnsulSttus).append(", knwldgCnrsAt=")
				.append(knwldgCnrsAt).append(", transusrId=")
				.append(transusrId).append(", transDt=").append(transDt)
				.append(", docNo=").append(docNo).append(", docNoYear=")
				.append(docNoYear).append(", docNoSeq=").append(docNoSeq)
				.append(", basisDoc=").append(basisDoc)
				.append(", rcverCnsulId=").append(rcverCnsulId)
				.append(", privateAt=").append(privateAt).append("]");
		return builder.toString();
	}

}
