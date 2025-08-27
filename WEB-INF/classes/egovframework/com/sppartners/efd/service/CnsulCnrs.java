package egovframework.com.sppartners.efd.service;

import java.io.Serializable;

/**
 * 품의공유에 대한 model 클래스를 정의한다.
 * 
 * @author 임종호
 * @since 2016. 9. 10.
 * @version 1.0
 * @see
 * <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 * 2016. 9. 10.  임종호          최초 생성
 *
 * </pre>
 */
@SuppressWarnings("serial")
public class CnsulCnrs implements Serializable {
	/** 품의정보ID */
	private String cnsulId;
	
	/** 공유인ID */
	private String dlvrrId;
	
	/** 공유일자ID */
	private String dlvrrDt;

	public String getCnsulId() {
		return cnsulId;
	}

	public void setCnsulId(String cnsulId) {
		this.cnsulId = cnsulId;
	}

	public String getDlvrrId() {
		return dlvrrId;
	}

	public void setDlvrrId(String dlvrrId) {
		this.dlvrrId = dlvrrId;
	}

	public String getDlvrrDt() {
		return dlvrrDt;
	}

	public void setDlvrrDt(String dlvrrDt) {
		this.dlvrrDt = dlvrrDt;
	}
}