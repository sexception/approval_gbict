package egovframework.com.sppartners.adb.dao;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.com.cmm.service.impl.EgovComAbstractDAO;
import egovframework.com.sppartners.adb.vo.AdbDept;
import egovframework.com.sppartners.adb.vo.AdbDeptMvmn;

@Repository("adbDeptDAO")
public class AdbDeptDAO extends EgovComAbstractDAO {

	/**
	 * 부서 전부 조회
	 * 
	 * @return
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public List<AdbDept> selectAdbDeptListALL() throws Exception {
		return (List<AdbDept>) list("addressBookDAO.selectAdbDeptListALL");
	}

	/**
	 * 상위 부서 조회
	 * 
	 * @param adbDept
	 * @return
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public List<AdbDept> selectAdbDeptParentList(AdbDept adbDept) throws Exception {
		return (List<AdbDept>) list("addressBookDAO.selectAdbDeptParentList", adbDept);
	}

	/**
	 * 부서 조회
	 * 
	 * @param orgnztId
	 * @return
	 * @throws Exception
	 */
	public AdbDept selectAdbDept(String orgnztId) throws Exception {
		return (AdbDept) select("addressBookDAO.selectAdbDept", orgnztId);
	}

	/**
	 * 부서 등록
	 * 
	 * @param adbDept
	 * @throws Exception
	 */
	public void insertAdbDept(AdbDept adbDept) throws Exception {
		insert("addressBookDAO.insertAdbDept", adbDept);
	}

	/**
	 * 부서 수정
	 * 
	 * @param adbDept
	 * @throws Exception
	 */
	public void updateAdbDept(AdbDept adbDept) throws Exception {
		update("addressBookDAO.updateAdbDept", adbDept);
	}

	/**
	 * 부서 삭제
	 * 
	 * @param orgnztId
	 * @throws Exception
	 */
	public void deleteAdbDept(String orgnztId) throws Exception {
		delete("addressBookDAO.deleteAdbDept", orgnztId);
	}

	/**
	 * 부서이동 목록 조회
	 * 
	 * @param adbDeptMvmn
	 * @return
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public List<AdbDeptMvmn> selectAdbDeptMvmnList(AdbDeptMvmn adbDeptMvmn)
			throws Exception {
		return (List<AdbDeptMvmn>) list("addressBookDAO.selectAdbDeptMvmnList",
				adbDeptMvmn);
	}

	/**
	 * 부서이동 등록
	 * 
	 * @param adbDeptMvmn
	 * @throws Exception
	 */
	public void insertAdbDeptMvmn(AdbDeptMvmn adbDeptMvmn) throws Exception {
		insert("addressBookDAO.insertAdbDeptMvmn", adbDeptMvmn);
	}

	/**
	 * 부서이동 삭제
	 * 
	 * @param adbDeptMvmn
	 * @throws Exception
	 */
	public void deleteAdbDeptMvmn(AdbDeptMvmn adbDeptMvmn) throws Exception {
		delete("addressBookDAO.deleteAdbDeptMvmn", adbDeptMvmn);
	}
}
