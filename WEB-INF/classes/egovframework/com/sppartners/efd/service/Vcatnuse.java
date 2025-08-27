package egovframework.com.sppartners.efd.service;

import java.io.Serializable;

/**
 * 휴가사용정보에 대한 model 클래스를 정의한다.
 * 
 * @author 임종호
 * @since 2016. 9. 2.
 * @version 1.0
 * @see
 * <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 * 2016. 9. 2.  임종호          최초 생성
 *
 * </pre>
 */
@SuppressWarnings("serial")
public class Vcatnuse implements Serializable {
	/** 휴가사용ID */
	private String vcatnUseId;
	
	/** 휴가시작일 */
	private String bgnde;
	
	/** 휴가종료일 */
	private String endde;
	
	/** 휴가구분 */	
	//공통코드 휴가구분 COM056 (01:연차휴가, 02:반차휴가, 03:무급휴가, 04:유급휴가, 05:대체휴가, 99기타)
	private String vcatnSe;	
	
	/** 휴가일수 */
	private String useDaycnt;
	
	/** 휴가사용년도 */
	private String useYear;
	
	/** 업무사용자고유ID */
	private String esntlId;
	
	/** 최초등록시점 */
	private String frstRegistPnttm;

	public String getVcatnUseId() {
		return vcatnUseId;
	}

	public void setVcatnUseId(String vcatnUseId) {
		this.vcatnUseId = vcatnUseId;
	}

	public String getBgnde() {
		return bgnde;
	}

	public void setBgnde(String bgnde) {
		this.bgnde = bgnde;
	}

	public String getEndde() {
		return endde;
	}

	public void setEndde(String endde) {
		this.endde = endde;
	}

	public String getVcatnSe() {
		return vcatnSe;
	}

	public void setVcatnSe(String vcatnSe) {
		this.vcatnSe = vcatnSe;
	}

	public String getUseDaycnt() {
		return useDaycnt;
	}

	public void setUseDaycnt(String useDaycnt) {
		this.useDaycnt = useDaycnt;
	}

	public String getEsntlId() {
		return esntlId;
	}

	public void setEsntlId(String esntlId) {
		this.esntlId = esntlId;
	}

	public String getFrstRegistPnttm() {
		return frstRegistPnttm;
	}

	public void setFrstRegistPnttm(String frstRegistPnttm) {
		this.frstRegistPnttm = frstRegistPnttm;
	}

	public String getUseYear() {
		return useYear;
	}

	public void setUseYear(String useYear) {
		this.useYear = useYear;
	}
}
