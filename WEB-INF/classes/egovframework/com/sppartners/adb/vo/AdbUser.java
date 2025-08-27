package egovframework.com.sppartners.adb.vo;

public class AdbUser extends AdbTree {

	private static final long serialVersionUID = 1L;

	/**
	 * 사용자 이미지
	 */
	private String fileId;

	/**
	 * 사용자 ID
	 */
	private String emplyrId;

	/**
	 * 사용자명
	 */
	private String userNm;

	/**
	 * 조직 ID
	 */
	private String orgnztId;

	/**
	 * 그룹 ID
	 */
	private String groupId;

	/**
	 * 패스워드
	 */
	private String password;
	/**
	 * 겸직아이디
	 */
	private String ctsId;;

	/**
	 * 비밀번호 힌트
	 */
	private String passwordHint;

	/**
	 * 비밀번호 정답
	 */
	private String passwordCnsr;

	/**
	 * 사원번호
	 */
	private String emplNo;

	/**
	 * 직위 아이디
	 */
	private String ofcpsId;

	/**
	 * 직책 아이디
	 */
	private String rspofcId;

	/**
	 * 주민등록번호
	 */
	private String ihidnum;

	/**
	 * 성별코드
	 */
	private String sexdstnCode;

	/**
	 * 생일
	 */
	private String brthdy;

	/**
	 * 팩스번호
	 */
	private String fxnum;

	/**
	 * 주택주소
	 */
	private String houseAdres;

	/**
	 * 지역번호
	 */
	private String areaNo = "";

	/**
	 * 주택 중간 전화번호
	 */
	private String houseMiddleTelno = "";

	/**
	 * 주택 끝 전화번호
	 */
	private String houseEndTelno = "";

	/**
	 * 상세주소
	 */
	private String detailAdres;

	/**
	 * 우편번호
	 */
	private String zip = "";

	/**
	 * 사무실 전화번호
	 */
	private String offmTelno;

	/**
	 * 이동 전화번호
	 */
	private String mbtlnum;

	/**
	 * 내부메일
	 */
	private String systemMail;

	/**
	 * 외부메일
	 */
	private String emailAdres;

	/**
	 * 소속 기관 코드
	 */
	private String pstinstCode;

	/**
	 * 사용자 상태 코드
	 */
	private String emplyrSttusCode = "P";

	/**
	 * 고유 ID
	 */
	private String esntlId;

	/**
	 * 권한
	 */
	private String author;

	/**
	 * 인증 DN값
	 */
	private String crtfcDnValue;

	/**
	 * 가입일자
	 */
	private String sbscrbDe;

	/**
	 * 입사일
	 */
	private String encpn;

	/**
	 * 사인 이미지
	 */
	private String offcsId;

	/* 학력정보 */
	/**
	 * 학교명
	 */
	private String univNm;
	/**
	 * 구분 : 졸업(1), 재학중(2), 휴학중(3), 수료(4), 중퇴(5), 자퇴(6), 졸업예정(7)
	 */
	private String se;
	/**
	 * 졸업일자
	 */
	private String grdtnDe;
	/**
	 * 전공
	 */
	private String major;
	/**
	 * 부전공
	 */
	private String minor;

	// 전표관리 아이디

	private String cubeId;

	public String getFileId() {
		return fileId;
	}

	public void setFileId(String fileId) {
		this.fileId = fileId;
	}

	public String getEmplyrId() {
		return emplyrId;
	}

	public void setEmplyrId(String emplyrId) {
		this.emplyrId = emplyrId;
	}

	public String getUserNm() {
		return userNm;
	}

	public void setUserNm(String userNm) {
		this.userNm = userNm;
	}

	public String getOrgnztId() {
		return orgnztId;
	}

	public void setOrgnztId(String orgnztId) {
		this.orgnztId = orgnztId;
	}

	public String getGroupId() {
		return groupId;
	}

	public void setGroupId(String groupId) {
		this.groupId = groupId;
	}

	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}

	public String getCtsId() {
		return ctsId;
	}

	public void setCtsId(String ctsId) {
		this.ctsId = ctsId;
	}

	public String getPasswordHint() {
		return passwordHint;
	}

	public void setPasswordHint(String passwordHint) {
		this.passwordHint = passwordHint;
	}

	public String getPasswordCnsr() {
		return passwordCnsr;
	}

	public void setPasswordCnsr(String passwordCnsr) {
		this.passwordCnsr = passwordCnsr;
	}

	public String getEmplNo() {
		return emplNo;
	}

	public void setEmplNo(String emplNo) {
		this.emplNo = emplNo;
	}

	public String getOfcpsId() {
		return ofcpsId;
	}

	public void setOfcpsId(String ofcpsId) {
		this.ofcpsId = ofcpsId;
	}

	public String getRspofcId() {
		return rspofcId;
	}

	public void setRspofcId(String rspofcId) {
		this.rspofcId = rspofcId;
	}

	public String getIhidnum() {
		return ihidnum;
	}

	public void setIhidnum(String ihidnum) {
		this.ihidnum = ihidnum;
	}

	public String getSexdstnCode() {
		return sexdstnCode;
	}

	public void setSexdstnCode(String sexdstnCode) {
		this.sexdstnCode = sexdstnCode;
	}

	public String getBrthdy() {
		return brthdy;
	}

	public void setBrthdy(String brthdy) {
		this.brthdy = brthdy;
	}

	public String getFxnum() {
		return fxnum;
	}

	public void setFxnum(String fxnum) {
		this.fxnum = fxnum;
	}

	public String getHouseAdres() {
		return houseAdres;
	}

	public void setHouseAdres(String houseAdres) {
		this.houseAdres = houseAdres;
	}

	public String getAreaNo() {
		return areaNo;
	}

	public void setAreaNo(String areaNo) {
		this.areaNo = areaNo;
	}

	public String getHouseMiddleTelno() {
		return houseMiddleTelno;
	}

	public void setHouseMiddleTelno(String houseMiddleTelno) {
		this.houseMiddleTelno = houseMiddleTelno;
	}

	public String getHouseEndTelno() {
		return houseEndTelno;
	}

	public void setHouseEndTelno(String houseEndTelno) {
		this.houseEndTelno = houseEndTelno;
	}

	public String getDetailAdres() {
		return detailAdres;
	}

	public void setDetailAdres(String detailAdres) {
		this.detailAdres = detailAdres;
	}

	public String getZip() {
		return zip;
	}

	public void setZip(String zip) {
		this.zip = zip;
	}

	public String getOffmTelno() {
		return offmTelno;
	}

	public void setOffmTelno(String offmTelno) {
		this.offmTelno = offmTelno;
	}

	public String getMbtlnum() {
		return mbtlnum;
	}

	public void setMbtlnum(String mbtlnum) {
		this.mbtlnum = mbtlnum;
	}

	public String getSystemMail() {
		return systemMail;
	}

	public void setSystemMail(String systemMail) {
		this.systemMail = systemMail;
	}

	public String getEmailAdres() {
		return emailAdres;
	}

	public void setEmailAdres(String emailAdres) {
		this.emailAdres = emailAdres;
	}

	public String getPstinstCode() {
		return pstinstCode;
	}

	public void setPstinstCode(String pstinstCode) {
		this.pstinstCode = pstinstCode;
	}

	public String getEmplyrSttusCode() {
		return emplyrSttusCode;
	}

	public void setEmplyrSttusCode(String emplyrSttusCode) {
		this.emplyrSttusCode = emplyrSttusCode;
	}

	public String getEsntlId() {
		return esntlId;
	}

	public void setEsntlId(String esntlId) {
		this.esntlId = esntlId;
	}

	public String getAuthor() {
		return author;
	}

	public void setAuthor(String author) {
		this.author = author;
	}

	public String getCrtfcDnValue() {
		return crtfcDnValue;
	}

	public void setCrtfcDnValue(String crtfcDnValue) {
		this.crtfcDnValue = crtfcDnValue;
	}

	public String getSbscrbDe() {
		return sbscrbDe;
	}

	public void setSbscrbDe(String sbscrbDe) {
		this.sbscrbDe = sbscrbDe;
	}

	public String getEncpn() {
		return encpn;
	}

	public void setEncpn(String encpn) {
		this.encpn = encpn;
	}

	public String getOffcsId() {
		return offcsId;
	}

	public void setOffcsId(String offcsId) {
		this.offcsId = offcsId;
	}

	public String getUnivNm() {
		return univNm;
	}

	public void setUnivNm(String univNm) {
		this.univNm = univNm;
	}

	public String getSe() {
		return se;
	}

	public void setSe(String se) {
		this.se = se;
	}

	public String getGrdtnDe() {
		return grdtnDe;
	}

	public void setGrdtnDe(String grdtnDe) {
		this.grdtnDe = grdtnDe;
	}

	public String getMajor() {
		return major;
	}

	public void setMajor(String major) {
		this.major = major;
	}

	public String getMinor() {
		return minor;
	}

	public void setMinor(String minor) {
		this.minor = minor;
	}

	public String getCubeId() {
		return cubeId;
	}

	public void setCubeId(String cubeId) {
		this.cubeId = cubeId;
	}
}
