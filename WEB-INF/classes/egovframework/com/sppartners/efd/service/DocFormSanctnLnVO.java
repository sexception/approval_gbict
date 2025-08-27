package egovframework.com.sppartners.efd.service;

import java.io.Serializable;

/**
 * 문서양식결재선 관리에 대한 model 클래스를 정의한다.
 * 
 * @author 임종호
 * @since 2016. 7. 5.
 * @version 1.0
 * @see
 * <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 * 2016. 7. 5.  임종호          최초 생성
 *
 * </pre>
 */
@SuppressWarnings("serial")
public class DocFormSanctnLnVO extends DocFormSanctnLn {
	/** 사용자명 */
	private String userNm;
	/** 부서명 */
	private String orgnztNm;
	
	/** 결재유형명 */
	private String sanctnTyNm;
	
	/** 직책명 */
	private String rspofcNm;
	
	public String getUserNm() {
		return userNm;
	}
	public void setUserNm(String userNm) {
		this.userNm = userNm;
	}
	public String getOrgnztNm() {
		return orgnztNm;
	}
	public void setOrgnztNm(String orgnztNm) {
		this.orgnztNm = orgnztNm;
	}
	public String getSanctnTyNm() {
		return sanctnTyNm;
	}
	public void setSanctnTyNm(String sanctnTyNm) {
		this.sanctnTyNm = sanctnTyNm;
	}
	public String getRspofcNm() {
		return rspofcNm;
	}
	public void setRspofcNm(String rspofcNm) {
		this.rspofcNm = rspofcNm;
	}
}
