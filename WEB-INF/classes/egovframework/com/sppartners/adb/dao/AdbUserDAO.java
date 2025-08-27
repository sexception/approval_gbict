package egovframework.com.sppartners.adb.dao;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.com.cmm.service.impl.EgovComAbstractDAO;
import egovframework.com.sppartners.adb.vo.AdbCmmnCode;
import egovframework.com.sppartners.adb.vo.AdbCts;
import egovframework.com.sppartners.adb.vo.AdbPassword;
import egovframework.com.sppartners.adb.vo.AdbUser;
import egovframework.com.sppartners.adb.vo.AdbUserVO;
import egovframework.com.sppartners.adb.vo.AdbVcatnUse;

@Repository("adbUserDAO")
public class AdbUserDAO extends EgovComAbstractDAO {

	/**
	 * 사용자 등록
	 * 
	 * @param adbUser
	 * @throws Exception
	 */
	public void insertAdbUser(AdbUser adbUser) throws Exception {
		insert("addressBookDAO.insertAdbUser", adbUser);
	}

	/**
	 * 사용자 수정
	 * 
	 * @param adbUser
	 * @throws Exception
	 */
	public void updateAdbUser(AdbUser adbUser) throws Exception {
		update("addressBookDAO.updateAdbUser", adbUser);
	}

	/**
	 * 사용자 삭제
	 * 
	 * @param esntlId
	 * @throws Exception
	 */
	public void deleteAdbUser(String esntlId) throws Exception {
		update("addressBookDAO.deleteAdbUser", esntlId);
	}

	/**
	 * 사용자 복구
	 * 
	 * @param adbUser
	 * @throws Exception
	 */
	public void updateAdbUserDeleteAt(AdbUser adbUser) throws Exception {
		update("addressBookDAO.updateAdbUserDeleteAt", adbUser);
	}

	/**
	 * 사용자 전체 목록 조회
	 * 
	 * @return
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public List<AdbUserVO> selectAdbUserListAll() throws Exception {
		return (List<AdbUserVO>) list("addressBookDAO.selectAdbUserListAll");
	}

	/**
	 * 사용자 조회
	 * 
	 * @param esntlId
	 * @return
	 * @throws Exception
	 */
	public AdbUserVO selectAdbUser(String esntlId) throws Exception {
		return (AdbUserVO) select("addressBookDAO.selectAdbUser", esntlId);
	}

	/**
	 * 공통코드 조회
	 * 
	 * @param codeId
	 * @return
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public List<AdbCmmnCode> selectAdbCmmnCodeList(String codeId)
			throws Exception {
		return (List<AdbCmmnCode>) list("addressBookDAO.selectAdbCmmnCodeList",
				codeId);
	}

	/**
	 * 겸직 목록 조회
	 * 
	 * @param adbCts
	 * @return
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public List<AdbCts> selectAdbCtsList(AdbCts adbCts) throws Exception {
		return (List<AdbCts>) list("addressBookDAO.selectAdbCtsList", adbCts);
	}

	/**
	 * 겸직 등록
	 * 
	 * @param adbCts
	 * @throws Exception
	 */
	public void insertAdbCts(AdbCts adbCts) throws Exception {
		insert("addressBookDAO.insertAdbCts", adbCts);
	}

	/**
	 * 겸직 삭제
	 * 
	 * @param adbCts
	 * @throws Exception
	 */
	public void deleteAdbCts(AdbCts adbCts) throws Exception {
		update("addressBookDAO.deleteAdbCts", adbCts);
	}

	/**
	 * 겸직 복구
	 * 
	 * @param adbCts
	 * @throws Exception
	 */
	public void updateAdbCtsDeleteAt(AdbCts adbCts) throws Exception {
		update("addressBookDAO.updateAdbCtsDeleteAt", adbCts);
	}

	/**
	 * 겸직 중복 체크
	 * 
	 * @param adbCts
	 * @return
	 * @throws Exception
	 */
	public AdbCts duplicateCts(AdbCts adbCts) throws Exception {
		return (AdbCts) select("addressBookDAO.duplicateCts", adbCts);
	}

	/**
	 * 사용자 패스워드 변경
	 * 
	 * @param adbPassword
	 * @throws Exception
	 */
	public void updatePassword(AdbPassword adbPassword) throws Exception {
		update("addressBookDAO.updatePassword", adbPassword);
	}

	/**
	 * 휴가 사용 조회
	 * 
	 * @param adbVcatnUse
	 * @return
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public List<AdbVcatnUse> selectVcatnUse(AdbVcatnUse adbVcatnUse)
			throws Exception {
		return (List<AdbVcatnUse>) list("addressBookDAO.selectVcatnUse",
				adbVcatnUse);
	}
}
