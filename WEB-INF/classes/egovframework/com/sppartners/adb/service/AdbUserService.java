package egovframework.com.sppartners.adb.service;

import java.util.List;
import java.util.Map;

import egovframework.com.sppartners.adb.vo.AdbCmmnCode;
import egovframework.com.sppartners.adb.vo.AdbCts;
import egovframework.com.sppartners.adb.vo.AdbPassword;
import egovframework.com.sppartners.adb.vo.AdbUser;
import egovframework.com.sppartners.adb.vo.AdbUserVO;
import egovframework.com.sppartners.adb.vo.AdbVcatnUse;

public interface AdbUserService {

	/**
	 * 사용자 등록
	 * 
	 * @param adbUser
	 * @throws Exception
	 */
	public void insertAdbUser(AdbUser adbUser) throws Exception;

	/**
	 * 사용자 수정
	 * 
	 * @param adbUser
	 * @throws Exception
	 */
	public void updateAdbUser(AdbUser adbUser) throws Exception;

	/**
	 * 사용자 전체 목록 조회
	 * 
	 * @return
	 * @throws Exception
	 */
	public List<AdbUserVO> selectAdbUserListAll() throws Exception;

	/**
	 * 사용자 정보 팝업
	 * 
	 * @param adbUser
	 * @return
	 * @throws Exception
	 */
	public AdbUserVO selectProfile(AdbUser adbUser) throws Exception;

	/**
	 * 공통코드 조회
	 * 
	 * @param codeId
	 * @return
	 * @throws Exception
	 */
	public List<AdbCmmnCode> selectAdbCmmnCodeList(String codeId) throws Exception;

	/**
	 * 겸직 목록 조회
	 * 
	 * @param adbCts
	 * @return
	 * @throws Exception
	 */
	public List<AdbCts> selectAdbCtsList(AdbCts adbCts) throws Exception;

	/**
	 * 겸직 등록
	 * 
	 * @param adbCts
	 * @throws Exception
	 */
	public void insertAdbCts(AdbCts adbCts) throws Exception;

	/**
	 * 겸직 삭제
	 * 
	 * @param adbCts
	 * @throws Exception
	 */
	public void deleteAdbCts(AdbCts adbCts) throws Exception;

	/**
	 * 사용자 패스워드 변경
	 * 
	 * @param adbPassword
	 * @throws Exception
	 */
	public void updatePassword(AdbPassword adbPassword) throws Exception;

	/**
	 * 휴가 사용 조회
	 * 
	 * @param esntlId
	 * @return
	 * @throws Exception
	 */
	public Map<String, Object> selectVcatnUse(AdbVcatnUse adbVcatnUse) throws Exception;

}
