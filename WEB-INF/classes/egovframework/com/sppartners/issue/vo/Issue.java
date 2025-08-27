package egovframework.com.sppartners.issue.vo;

import java.io.Serializable;

/**
 * 증명서발급정보에 대한 model 클래스를 정의한다.
 * 
 * @author 임종호
 * @since 2016. 7. 7.
 * @version 1.0
 * @see
 * <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 * 2016. 7. 7.  임종호          최초 생성
 *
 * </pre>
 */
@SuppressWarnings("serial")
public class Issue implements Serializable {
	/** 증명서 발급ID */
	private String issueId;
	
	private String issueNm;
	
	/** 발급 수량 */
	private Long issueCnt;
	
	/** 최초등록시점 */
	private String frstRegistPnttm;
	
	/** 최초등록자ID */
	private String frstRegisterId;
	
	/** 최종수정시점 */
	private String lastUpdtPnttm;
	
	/** 최종수정자ID */
	private String lastUpdusrId;
	
	/** 삭제유무 */
	private String deleteYn = "N";
	
	/** 코드 구분(SER: 증명서(인감,등본), SOU: 기념품) */
	private String codeGb;

	public String getIssueId() {
		return issueId;
	}

	public void setIssueId(String issueId) {
		this.issueId = issueId;
	}

	public String getIssueNm() {
		return issueNm;
	}

	public void setIssueNm(String issueNm) {
		this.issueNm = issueNm;
	}

	public Long getIssueCnt() {
		return issueCnt;
	}

	public void setIssueCnt(Long issueCnt) {
		this.issueCnt = issueCnt;
	}

	public String getFrstRegistPnttm() {
		return frstRegistPnttm;
	}

	public void setFrstRegistPnttm(String frstRegistPnttm) {
		this.frstRegistPnttm = frstRegistPnttm;
	}

	public String getFrstRegisterId() {
		return frstRegisterId;
	}

	public void setFrstRegisterId(String frstRegisterId) {
		this.frstRegisterId = frstRegisterId;
	}

	public String getLastUpdtPnttm() {
		return lastUpdtPnttm;
	}

	public void setLastUpdtPnttm(String lastUpdtPnttm) {
		this.lastUpdtPnttm = lastUpdtPnttm;
	}

	public String getLastUpdusrId() {
		return lastUpdusrId;
	}

	public void setLastUpdusrId(String lastUpdusrId) {
		this.lastUpdusrId = lastUpdusrId;
	}

	public String getDeleteYn() {
		return deleteYn;
	}

	public void setDeleteYn(String deleteYn) {
		this.deleteYn = deleteYn;
	}

	public String getCodeGb() {
		return codeGb;
	}

	public void setCodeGb(String codeGb) {
		this.codeGb = codeGb;
	}
}
