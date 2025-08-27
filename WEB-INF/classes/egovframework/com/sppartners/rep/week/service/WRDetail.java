package egovframework.com.sppartners.rep.week.service;

import java.io.Serializable;

/**
 * 주간업무보고상세내용에 대한 model 클래스를 정의한다.
 * 
 * @author 임종호
 * @since 2018. 4. 4.
 * @version 1.0
 * @see
 * <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 * 2018. 4. 4.  임종호          최초 생성
 *
 * </pre>
 */
@SuppressWarnings("serial")
public class WRDetail implements Serializable {
	/** 주간업무보고ID */
	private String wrId;
	
	/** 프로젝트명 */
	private String projectNm;
	
	/** 상세내용 */
	private String detailCn;
	
	/** 실적계획구분 PERFORM: 계획, PLAN: 실적 */
	private String wrdGubun;

	public String getWrId() {
		return wrId;
	}

	public void setWrId(String wrId) {
		this.wrId = wrId;
	}

	public String getProjectNm() {
		return projectNm;
	}

	public void setProjectNm(String projectNm) {
		this.projectNm = projectNm;
	}

	public String getDetailCn() {
		return detailCn;
	}

	public void setDetailCn(String detailCn) {
		this.detailCn = detailCn;
	}

	public String getWrdGubun() {
		return wrdGubun;
	}

	public void setWrdGubun(String wrdGubun) {
		this.wrdGubun = wrdGubun;
	}
}
