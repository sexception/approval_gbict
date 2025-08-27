package egovframework.com.sppartners.efd.service;

import java.io.Serializable;

/**
 * 대결자에 대한 model 클래스를 정의한다.
 * 
 * @author 임종호
 * @since 2016. 9. 1.
 * @version 1.0
 * @see <pre>
 * << 개정이력(Modification Information) >>
 * 
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 * 2016. 9. 1.  임종호          최초 생성
 *
 * </pre>
 */
@SuppressWarnings("serial")
public class SanctnAgent implements Serializable {
	/** 본인ID */
	private String selfId;

	/** 대결자ID */
	private String agentId;

	/** 대결자 이름 */
	private String agentNm;

	/** 대결시작유무 */
	private String agentAt;

	/** 대결시작일시 */
	private String agentSDate;

	/** 대결종료일시 */
	private String agentEDate;

	public String getSelfId() {
		return selfId;
	}

	public void setSelfId(String selfId) {
		this.selfId = selfId;
	}

	public String getAgentId() {
		return agentId;
	}

	public void setAgentId(String agentId) {
		this.agentId = agentId;
	}

	public String getAgentAt() {
		return agentAt;
	}

	public void setAgentAt(String agentAt) {
		this.agentAt = agentAt;
	}

	public String getAgentSDate() {
		return agentSDate;
	}

	public void setAgentSDate(String agentSDate) {
		this.agentSDate = agentSDate;
	}

	public String getAgentEDate() {
		return agentEDate;
	}

	public void setAgentEDate(String agentEDate) {
		this.agentEDate = agentEDate;
	}

	public String getAgentNm() {
		return agentNm;
	}

	public void setAgentNm(String agentNm) {
		this.agentNm = agentNm;
	}

	@Override
	public String toString() {
		StringBuilder builder = new StringBuilder();
		builder.append("SanctnAgent [selfId=").append(selfId)
				.append(", agentId=").append(agentId).append(", agentNm=")
				.append(agentNm).append(", agentAt=").append(agentAt)
				.append(", agentSDate=").append(agentSDate)
				.append(", agentEDate=").append(agentEDate).append("]");
		return builder.toString();
	}

}