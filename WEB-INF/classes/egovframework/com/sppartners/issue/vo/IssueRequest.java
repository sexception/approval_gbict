package egovframework.com.sppartners.issue.vo;

import java.io.Serializable;

/**
 * 발급신청정보에 대한 model 클래스를 정의한다.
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
public class IssueRequest implements Serializable {
	/** 증명서 발급종류 */
	private String issueId;
	
	/**  발급신청ID */
	private String reqId;
	
	/** 신청 수량 */
	private Long reqCnt;
	
	/** 신청자ID */
	private String requester;
	
	/** 등록일자 */
	private String reqPnttm;
	
	/** 승인자 */
	private String confmer;
	
	/** 승인일자 */
	private String confmPnttm;
	
	/** 상태 (COM102 02:상신, 03:반려, 04:결재완료) */
	private String reqSttus;

	public String getIssueId() {
		return issueId;
	}

	public void setIssueId(String issueId) {
		this.issueId = issueId;
	}

	public String getReqId() {
		return reqId;
	}

	public void setReqId(String reqId) {
		this.reqId = reqId;
	}

	public Long getReqCnt() {
		return reqCnt;
	}

	public void setReqCnt(Long reqCnt) {
		this.reqCnt = reqCnt;
	}

	public String getRequester() {
		return requester;
	}

	public void setRequester(String requester) {
		this.requester = requester;
	}

	public String getReqPnttm() {
		return reqPnttm;
	}

	public void setReqPnttm(String reqPnttm) {
		this.reqPnttm = reqPnttm;
	}

	public String getConfmer() {
		return confmer;
	}

	public void setConfmer(String confmer) {
		this.confmer = confmer;
	}

	public String getConfmPnttm() {
		return confmPnttm;
	}

	public void setConfmPnttm(String confmPnttm) {
		this.confmPnttm = confmPnttm;
	}

	public String getReqSttus() {
		return reqSttus;
	}

	public void setReqSttus(String reqSttus) {
		this.reqSttus = reqSttus;
	}
}
