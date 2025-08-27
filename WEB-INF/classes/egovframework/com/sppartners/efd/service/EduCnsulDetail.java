package egovframework.com.sppartners.efd.service;

import java.io.Serializable;

/**
 * 교육신청상세정보에 대한 model 클래스를 정의한다.
 * 
 * @author 임종호
 * @since 2016. 10. 25.
 * @version 1.0
 * @see
 * <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 * 2016. 10. 25.  임종호          최초 생성
 *
 * </pre>
 */
@SuppressWarnings("serial")
public class EduCnsulDetail implements Serializable {
	/** 품의정보ID */
	private String cnsulId;
	
	/** 참석자ID */
	private String esntlId;
	
	/** 참석자명 */
	private String userNm;
	
	/** 참석자직책 */
	private String rspofcNm;
	
	/** 참석자부서명 */
	private String orgnztNm;
	
	/** 등록순서 */
	private Integer regNum;
	
	public String getCnsulId() {
		return cnsulId;
	}

	public void setCnsulId(String cnsulId) {
		this.cnsulId = cnsulId;
	}

	public String getEsntlId() {
		return esntlId;
	}

	public void setEsntlId(String esntlId) {
		this.esntlId = esntlId;
	}

	public String getUserNm() {
		return userNm;
	}

	public void setUserNm(String userNm) {
		this.userNm = userNm;
	}

	public String getRspofcNm() {
		return rspofcNm;
	}

	public void setRspofcNm(String rspofcNm) {
		this.rspofcNm = rspofcNm;
	}

	public String getOrgnztNm() {
		return orgnztNm;
	}

	public void setOrgnztNm(String orgnztNm) {
		this.orgnztNm = orgnztNm;
	}

	public Integer getRegNum() {
		return regNum;
	}

	public void setRegNum(Integer regNum) {
		this.regNum = regNum;
	}

}

