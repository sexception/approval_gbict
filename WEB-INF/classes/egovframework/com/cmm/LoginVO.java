package egovframework.com.cmm;

import java.io.Serializable;
import java.math.BigDecimal;
import java.util.List;

import egovframework.com.sppartners.adb.vo.AdbCts;

/**
 * @Class Name : LoginVO.java
 * @Description : Login VO class
 * @Modification Information
 * @
 * @  수정일         수정자                   수정내용
 * @ -------    --------    ---------------------------
 * @ 2009.03.03    박지욱          최초 생성
 *
 *  @author 공통서비스 개발팀 박지욱
 *  @since 2009.03.03
 *  @version 1.0
 *  @see
 *
 */
public class LoginVO implements Serializable {

	/**
	 *
	 */
	private static final long serialVersionUID = -8274004534207618049L;

	/** 아이디 */
	private String id;
	/** 이름 */
	private String name;
	/** 주민등록번호 */
	private String ihidNum;
	/** 이메일주소 */
	private String email;
	/** 비밀번호 */
	private String password;
	/** 비밀번호 힌트 */
	private String passwordHint;
	/** 비밀번호 정답 */
	private String passwordCnsr;
	/** 사용자구분 */
	private String userSe;
	/** 조직(부서)ID */
	private String orgnztId;
	/** 조직(부서)명 */
	private String orgnztNm;
	/** 사무실 연락처 */
	private String offmTelno;
	/** 연락처 */
	private String areaNo;
	private String middleTelNo;
	private String endTelNo;
	/** 고유아이디 */
	private String uniqId;
	/** 로그인 후 이동할 페이지 */
	private String url;
	/** 사용자 IP정보 */
	private String ip;
	/** GPKI인증 DN */
	private String dn;
	/** 직책 ID */
	private String rspofcId;
	/** 직책명 */
	private String rspofcNm;
	/** 직위 ID */
	private String ofcpsId;
	/** 직위명 */
	private String ofcpsNm;
	/** 서명이미지 ID */
	private String offcsId;
	/** 겸직정보 */
	private List<AdbCts> adbCtsList;
	/** 권한정보 */
	private String author;

	/** 임시 권한정보 */
	private String tmpAuthor;

	private String userTp;

	private String useAt;

	/** 내부메일 */
	private String systemMail;
	/** 프로필 사진 */
	private String fileId;
	/** 팩스 번호 */
	private String fxnum;

	private String cubeId;

	private BigDecimal bsnsPblanc;

	/** 주소 */
	private String houseAdres;
	/** 생년월일 */
	private String brthdy;
	/** 아이디저장 */
	private String checkId;

	public String getFxnum() {
		return fxnum;
	}

	public void setFxnum(String fxnum) {
		this.fxnum = fxnum;
	}

	public String getFileId() {
		return fileId;
	}

	public void setFileId(String fileId) {
		this.fileId = fileId;
	}

	public String getSystemMail() {
		return systemMail;
	}

	public void setSystemMail(String systemMail) {
		this.systemMail = systemMail;
	}

	public String getAuthor() {
		return author;
	}

	public void setAuthor(String author) {
		this.author = author;
	}

	/**
	 * id attribute 를 리턴한다.
	 * @return String
	 */
	public String getId() {
		return id;
	}

	/**
	 * id attribute 값을 설정한다.
	 * @param id String
	 */
	public void setId(String id) {
		this.id = id;
	}

	/**
	 * name attribute 를 리턴한다.
	 *
	 * @return String
	 */
	public String getName() {
		return name;
	}

	/**
	 * name attribute 값을 설정한다.
	 * @param name String
	 */
	public void setName(String name) {
		this.name = name;
	}

	/**
	 * ihidNum attribute 를 리턴한다.
	 * @return String
	 */
	public String getIhidNum() {
		return ihidNum;
	}

	/**
	 * ihidNum attribute 값을 설정한다.
	 * @param ihidNum String
	 */
	public void setIhidNum(String ihidNum) {
		this.ihidNum = ihidNum;
	}

	/**
	 * email attribute 를 리턴한다.
	 * @return String
	 */
	public String getEmail() {
		return email;
	}

	/**
	 * email attribute 값을 설정한다.
	 * @param email String
	 */
	public void setEmail(String email) {
		this.email = email;
	}

	/**
	 * password attribute 를 리턴한다.
	 * @return String
	 */
	public String getPassword() {
		return password;
	}

	/**
	 * password attribute 값을 설정한다.
	 *
	 * @param password String
	 */
	public void setPassword(String password) {
		this.password = password;
	}

	/**
	 * passwordHint attribute 를 리턴한다.
	 *
	 * @return String
	 */
	public String getPasswordHint() {
		return passwordHint;
	}

	/**
	 * passwordHint attribute 값을 설정한다.
	 *
	 * @param passwordHint String
	 */
	public void setPasswordHint(String passwordHint) {
		this.passwordHint = passwordHint;
	}

	/**
	 * passwordCnsr attribute 를 리턴한다.
	 * @return String
	 */
	public String getPasswordCnsr() {
		return passwordCnsr;
	}

	/**
	 * passwordCnsr attribute 값을 설정한다.
	 *
	 * @param passwordCnsr String
	 */
	public void setPasswordCnsr(String passwordCnsr) {
		this.passwordCnsr = passwordCnsr;
	}

	/**
	 * userSe attribute 를 리턴한다.
	 * @return String
	 */
	public String getUserSe() {
		return userSe;
	}

	/**
	 * userSe attribute 값을 설정한다.
	 *
	 * @param userSe String
	 */
	public void setUserSe(String userSe) {
		this.userSe = userSe;
	}

	/**
	 * orgnztId attribute 를 리턴한다.
	 * @return String
	 */
	public String getOrgnztId() {
		return orgnztId;
	}

	/**
	 * orgnztId attribute 값을 설정한다.
	 *
	 * @param orgnztId String
	 */
	public void setOrgnztId(String orgnztId) {
		this.orgnztId = orgnztId;
	}

	public String getAreaNo() {
		return areaNo;
	}

	public void setAreaNo(String areaNo) {
		this.areaNo = areaNo;
	}

	public String getMiddleTelNo() {
		return middleTelNo;
	}

	public void setMiddleTelNo(String middleTelNo) {
		this.middleTelNo = middleTelNo;
	}

	public String getEndTelNo() {
		return endTelNo;
	}

	public void setEndTelNo(String endTelNo) {
		this.endTelNo = endTelNo;
	}

	/**
	 * uniqId attribute 를 리턴한다.
	 * @return String
	 */
	public String getUniqId() {
		return uniqId;
	}

	/**
	 * uniqId attribute 값을 설정한다.
	 *
	 * @param uniqId String
	 */
	public void setUniqId(String uniqId) {
		this.uniqId = uniqId;
	}

	/**
	 * url attribute 를 리턴한다.
	 * @return String
	 */
	public String getUrl() {
		return url;
	}

	/**
	 * url attribute 값을 설정한다.
	 *
	 * @param url String
	 */
	public void setUrl(String url) {
		this.url = url;
	}

	/**
	 * ip attribute 를 리턴한다.
	 * @return String
	 */
	public String getIp() {
		return ip;
	}

	/**
	 * ip attribute 값을 설정한다.
	 *
	 * @param ip String
	 */
	public void setIp(String ip) {
		this.ip = ip;
	}

	/**
	 * dn attribute 를 리턴한다.
	 * @return String
	 */
	public String getDn() {
		return dn;
	}

	/**
	 * dn attribute 값을 설정한다.
	 *
	 * @param dn String
	 */
	public void setDn(String dn) {
		this.dn = dn;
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

	public Boolean isHomepageAdmin() {
		if (getUserSe().equals("USR"))
			return true;
		else
			return false;
	}

	public String getRspofcId() {
		return rspofcId;
	}

	public void setRspofcId(String rspofcId) {
		this.rspofcId = rspofcId;
	}

	public String getRspofcNm() {
		return rspofcNm;
	}

	public void setRspofcNm(String rspofcNm) {
		this.rspofcNm = rspofcNm;
	}

	public String getOfcpsId() {
		return ofcpsId;
	}

	public void setOfcpsId(String ofcpsId) {
		this.ofcpsId = ofcpsId;
	}

	public String getOfcpsNm() {
		return ofcpsNm;
	}

	public void setOfcpsNm(String ofcpsNm) {
		this.ofcpsNm = ofcpsNm;
	}

	public String getOffcsId() {
		return offcsId;
	}

	public void setOffcsId(String offcsId) {
		this.offcsId = offcsId;
	}

	public List<AdbCts> getAdbCtsList() {
		return adbCtsList;
	}

	public void setAdbCtsList(List<AdbCts> adbCtsList) {
		this.adbCtsList = adbCtsList;
	}

	public String getOffmTelno() {
		return offmTelno;
	}

	public void setOffmTelno(String offmTelno) {
		this.offmTelno = offmTelno;
	}

	public String getUserTp() {
		return userTp;
	}

	public void setUserTp(String userTp) {
		this.userTp = userTp;
	}

	public String getUseAt() {
		return useAt;
	}

	public void setUseAt(String useAt) {
		this.useAt = useAt;
	}

	public String getCubeId() {
		return cubeId;
	}

	public void setCubeId(String cubeId) {
		this.cubeId = cubeId;
	}

	public String getTmpAuthor() {
		return tmpAuthor;
	}

	public void setTmpAuthor(String tmpAuthor) {
		this.tmpAuthor = tmpAuthor;
	}



	public BigDecimal getBsnsPblanc() {
		return bsnsPblanc;
	}

	public void setBsnsPblanc(BigDecimal bsnsPblanc) {
		this.bsnsPblanc = bsnsPblanc;
	}

	public String getHouseAdres () {
		return houseAdres;
	}

	public void setHouseAdres (String houseAdres) {
		this.houseAdres = houseAdres;
	}

	public String getBrthdy () {
		return brthdy;
	}

	public void setBrthdy (String brthdy) {
		this.brthdy = brthdy;
	}

	public String getCheckId() {
		return checkId;
	}

	public void setCheckId(String checkId) {
		this.checkId = checkId;
	}

	@Override
	public String toString() {
		StringBuilder builder = new StringBuilder();
		builder.append("LoginVO [id=").append(super.toString()).append(", ");
		builder.append("LoginVO [id=").append(id).append(", name=")
				.append(name).append(", ihidNum=").append(ihidNum)
				.append(", email=").append(email).append(", password=")
				.append(password).append(", passwordHint=")
				.append(passwordHint).append(", passwordCnsr=")
				.append(passwordCnsr).append(", userSe=").append(userSe)
				.append(", orgnztId=").append(orgnztId).append(", orgnztNm=")
				.append(orgnztNm).append(", offmTelno=").append(offmTelno)
				.append(", areaNo=").append(areaNo).append(", middleTelNo=")
				.append(middleTelNo).append(", endTelNo=").append(endTelNo)
				.append(", uniqId=").append(uniqId).append(", url=")
				.append(url).append(", ip=").append(ip).append(", dn=")
				.append(dn).append(", rspofcId=").append(rspofcId)
				.append(", rspofcNm=").append(rspofcNm).append(", ofcpsId=")
				.append(ofcpsId).append(", ofcpsNm=").append(ofcpsNm)
				.append(", offcsId=").append(offcsId).append(", adbCtsList=")
				.append(adbCtsList).append(", author=").append(author)
				.append(", tmpAuthor=").append(tmpAuthor).append(", userTp=")
				.append(userTp).append(", useAt=").append(useAt)
				.append(", systemMail=").append(systemMail).append(", fileId=")
				.append(fileId).append(", fxnum=").append(fxnum)
				.append(", cubeId=").append(cubeId).append("]");
		return builder.toString();
	}

}
