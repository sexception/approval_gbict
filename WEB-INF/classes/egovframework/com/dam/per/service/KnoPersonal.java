package egovframework.com.dam.per.service;

/**
 * 개요
 * - 개인지식에 대한 model 클래스를 정의한다.
 * 
 * 상세내용
 * - 소속조직, 지식유형, 지식명, 수집일자, 지식내용 항목을 관리한다.
 * @author 박종선
 * @version 1.0
 * @created 12-8-2010 오후 3:44:50
 */
public class KnoPersonal {
		
	/**
	 * 세션ID
	 */
	private String uniqId;
	/**
	 * 지식ID
	 */
	private String knoId;
	/**
	 * 소속조직ID
	 */
	private String orgnztId;
	/**
	 * 소속조직명
	 */
	private String orgnztNm;	
	/**
	 * 사용자ID
	 */
	private String emplyrId;
	/**
	 * 사용자명
	 */
	private String userNm;
	/**
	 * 지식유형코드
	 */
	private String knoTypeCd = "";
	/**
	 * 지식유형명
	 */
	private String knoTypeNm = "";
	/**
	 * 지식명
	 */
	private String knoNm = "";
	/**
	 * 지식내용
	 */
	private String knoCn = "";
	/**
	 * 개인지식공개여부
	 */
	private String othbcAt = "Y";
	/**
	 * 등록자명
	 */
	private String regstNm = "";	
	/**
	 * 수집일자
	 */
	private String colYmd = "";
	/**
	 * 첨부파일ID
	 */
	private String atchFileId;
	/** 
	 * 최초등록아이디
	 */
	private String frstRegisterId = "";		
	/** 
	 * 최초등록시점
	 */
	private String frstRegisterPnttm = "";
	/**
	 * 최종수정자ID
	 */
	private String lastUpdusrId = "";
	/**
	 * 최종수정시점
	 */
	private String lastUpdusrPnttm = "";
	/**
	 * 지식 출처
	 */
	private String knoOrigin = "";
	/**
	 * 지식 키워드
	 */
	private String knoKwrd = "";
	/**
	 * 임시저장 유무확인
	 */
	private String tmprRegistAt = "";
	/**
	 * 지식 폐기일
	 */	
	private String knoDsuseDe = "";
	/**
	 * 지식 삭제 유무확인
	 */
	private String knoDeleteAt = "";
	/**
	 * 지식 신고 유무확인
	 */
	private String knoSttemntAt = "";
	/**
	 * 지식 추천수
	 */
	private int knoRecomendCo =0;
	/**
	 * 지식 평가일자
	 */
	private String knoEvlDe = "";
	/**
	 * 지식 평가
	 */
	private String knoEvl ="";
	
    /** 지식 리스트 종류*/
    private int knoListKind = 1;
    
	/** 지식Q&A 부모Id */
	private String knoParntsId ;
	
	/** 지식Q&A 답변 깊이 */
	private int knoAnswerDp = 0;
	
	/** 지식Q&A 답변 순서 */
	private int knoAnswerOrdr = 0;
	
	/** 지식Q&A 답변 그룹 id */
	private String knoAnswerGroupId;
	
	/** 지식구분 */
	private String knoSe;

    
	
	
	public String getKnoSe() {
		return knoSe;
	}

	public void setKnoSe(String knoSe) {
		this.knoSe = knoSe;
	}

	public String getKnoParntsId() {
		return knoParntsId;
	}

	public void setKnoParntsId(String knoParntsId) {
		this.knoParntsId = knoParntsId;
	}
	public int getKnoAnswerDp() {
		return knoAnswerDp;
	}
	public void setKnoAnswerDp(int knoAnswerDp) {
		this.knoAnswerDp = knoAnswerDp;
	}
	public int getKnoAnswerOrdr() {
		return knoAnswerOrdr;
	}

	public void setKnoAnswerOrdr(int knoAnswerOrdr) {
		this.knoAnswerOrdr = knoAnswerOrdr;
	}

	public String getKnoAnswerGroupId() {
		return knoAnswerGroupId;
	}

	public void setKnoAnswerGroupId(String knoAnswerGroupId) {
		this.knoAnswerGroupId = knoAnswerGroupId;
	}

	public int getKnoListKind() {
		return knoListKind;
	}

	public void setKnoListKind(int knoListKind) {
		this.knoListKind = knoListKind;
	}
	
	
	public String getKnoEvlDe() {
		return knoEvlDe;
	}
	public void setKnoEvlDe(String knoEvlDe) {
		this.knoEvlDe = knoEvlDe;
	}
	public String getKnoEvl() {
		return knoEvl;
	}
	public void setKnoEvl(String knoEvl) {
		this.knoEvl = knoEvl;
	}
	public String getKnoDsuseDe() {
		return knoDsuseDe;
	}
	public void setKnoDsuseDe(String knoDsuseDe) {
		this.knoDsuseDe = knoDsuseDe;
	}
	public String getKnoDeleteAt() {
		return knoDeleteAt;
	}
	public void setKnoDeleteAt(String knoDeleteAt) {
		this.knoDeleteAt = knoDeleteAt;
	}
	public String getKnoSttemntAt() {
		return knoSttemntAt;
	}
	public void setKnoSttemntAt(String knoSttemntAt) {
		this.knoSttemntAt = knoSttemntAt;
	}
	public int getKnoRecomendCo() {
		return knoRecomendCo;
	}
	public void setKnoRecomendCo(int knoRecomendCo) {
		this.knoRecomendCo = knoRecomendCo;
	}
	public String getTmprRegistAt() {
		return tmprRegistAt;
	}
	public void setTmprRegistAt(String tmprRegistAt) {
		this.tmprRegistAt = tmprRegistAt;
	}
	public String getKnoOrigin() {
		return knoOrigin;
	}
	public void setKnoOrigin(String knoOrigin) {
		this.knoOrigin = knoOrigin;
	}
	public String getKnoKwrd() {
		return knoKwrd;
	}
	public void setKnoKwrd(String knoKwrd) {
		this.knoKwrd = knoKwrd;
	}
	/**
	 * @return the uniqId
	 */
	public String getUniqId() {
		return uniqId;
	}
	/**
	 * @param uniqId the uniqId to set
	 */
	public void setUniqId(String uniqId) {
		this.uniqId = uniqId;
	}
	/**
	 * @return the knoId
	 */
	public String getKnoId() {
		return knoId;
	}
	/**
	 * @param knoId the knoId to set
	 */
	public void setKnoId(String knoId) {
		this.knoId = knoId;
	}
	/**
	 * @return the orgnztId
	 */
	public String getOrgnztId() {
		return orgnztId;
	}
	/**
	 * @param orgnztId the orgnztId to set
	 */
	public void setOrgnztId(String orgnztId) {
		this.orgnztId = orgnztId;
	}
	/**
	 * @return the orgnztNm
	 */
	public String getOrgnztNm() {
		return orgnztNm;
	}
	/**
	 * @param orgnztNm the orgnztNm to set
	 */
	public void setOrgnztNm(String orgnztNm) {
		this.orgnztNm = orgnztNm;
	}
	/**
	 * @return the emplyrId
	 */
	public String getEmplyrId() {
		return emplyrId;
	}
	/**
	 * @param emplyrId the emplyrId to set
	 */
	public void setEmplyrId(String emplyrId) {
		this.emplyrId = emplyrId;
	}
	/**
	 * @return the userNm
	 */
	public String getUserNm() {
		return userNm;
	}
	/**
	 * @param userNm the userNm to set
	 */
	public void setUserNm(String userNm) {
		this.userNm = userNm;
	}
	/**
	 * @return the knoTypeCd
	 */
	public String getKnoTypeCd() {
		return knoTypeCd;
	}
	/**
	 * @param knoTypeCd the knoTypeCd to set
	 */
	public void setKnoTypeCd(String knoTypeCd) {
		this.knoTypeCd = knoTypeCd;
	}
	/**
	 * @return the knoTypeNm
	 */
	public String getKnoTypeNm() {
		return knoTypeNm;
	}
	/**
	 * @param knoTypeNm the knoTypeNm to set
	 */
	public void setKnoTypeNm(String knoTypeNm) {
		this.knoTypeNm = knoTypeNm;
	}
	/**
	 * @return the knoNm
	 */
	public String getKnoNm() {
		return knoNm;
	}
	/**
	 * @param knoNm the knoNm to set
	 */
	public void setKnoNm(String knoNm) {
		this.knoNm = knoNm;
	}
	/**
	 * @return the knoCn
	 */
	public String getKnoCn() {
		return knoCn;
	}
	/**
	 * @param knoCn the knoCn to set
	 */
	public void setKnoCn(String knoCn) {
		this.knoCn = knoCn;
	}
	/**
	 * @return the othbcAt
	 */
	public String getOthbcAt() {
		return othbcAt;
	}
	/**
	 * @param othbcAt the othbcAt to set
	 */
	public void setOthbcAt(String othbcAt) {
		this.othbcAt = othbcAt;
	}
	/**
	 * @return the colYmd
	 */
	public String getColYmd() {
		return colYmd;
	}
	/**
	 * @param colYmd the colYmd to set
	 */
	public void setColYmd(String colYmd) {
		this.colYmd = colYmd;
	}
	/**
	 * @return the atchFileId
	 */
	public String getAtchFileId() {
		return atchFileId;
	}
	/**
	 * @param atchFileId the atchFileId to set
	 */
	public void setAtchFileId(String atchFileId) {
		this.atchFileId = atchFileId;
	}
	/**
	 * @return the frstRegisterId
	 */
	public String getFrstRegisterId() {
		return frstRegisterId;
	}
	/**
	 * @param frstRegisterId the frstRegisterId to set
	 */
	public void setFrstRegisterId(String frstRegisterId) {
		this.frstRegisterId = frstRegisterId;
	}
	/**
	 * @return the frstRegisterPnttm
	 */
	public String getFrstRegisterPnttm() {
		return frstRegisterPnttm;
	}
	/**
	 * @param frstRegisterPnttm the frstRegisterPnttm to set
	 */
	public void setFrstRegisterPnttm(String frstRegisterPnttm) {
		this.frstRegisterPnttm = frstRegisterPnttm;
	}
	/**
	 * @return the lastUpdusrId
	 */
	public String getLastUpdusrId() {
		return lastUpdusrId;
	}
	/**
	 * @param lastUpdusrId the lastUpdusrId to set
	 */
	public void setLastUpdusrId(String lastUpdusrId) {
		this.lastUpdusrId = lastUpdusrId;
	}
	/**
	 * @return the lastUpdusrPnttm
	 */
	public String getLastUpdusrPnttm() {
		return lastUpdusrPnttm;
	}
	/**
	 * @param lastUpdusrPnttm the lastUpdusrPnttm to set
	 */
	public void setLastUpdusrPnttm(String lastUpdusrPnttm) {
		this.lastUpdusrPnttm = lastUpdusrPnttm;
	}
	/**
	 * @return the regstNm
	 */
	public String getRegstNm() {
		return regstNm;
	}
	/**
	 * @param regstNm the regstNm to set
	 */
	public void setRegstNm(String regstNm) {
		this.regstNm = regstNm;
	}

}