package egovframework.com.sppartners.adb.service;

import java.util.List;

import egovframework.com.sppartners.adb.vo.AdbDept;
import egovframework.com.sppartners.adb.vo.AdbDeptMvmn;

public interface AdbDeptService {

	/**
	 * 부서 전부 조회
	 * 
	 * @return
	 * @throws Exception
	 */
	public List<AdbDept> selectAdbDeptListALL() throws Exception;
	
	/**
	 * 상위 부서 조회
	 * 
	 * @param adbDept
	 * @return
	 * @throws Exception
	 */
	public List<AdbDept> selectAdbDeptParentList(AdbDept adbDept) throws Exception;

	/**
	 * 부서 등록
	 * 
	 * @param adbDept
	 * @throws Exception
	 */
	public void insertAdbDept(AdbDept adbDept) throws Exception;

	/**
	 * 부서 수정
	 * 
	 * @param adbDept
	 * @throws Exception
	 */
	public void updateAdbDept(AdbDept adbDept) throws Exception;

	/**
	 * 부서이동 목록 조회
	 * 
	 * @param adbDeptMvmn
	 * @return
	 * @throws Exception
	 */
	public List<AdbDeptMvmn> selectAdbDeptMvmnList(AdbDeptMvmn adbDeptMvmn) throws Exception;

	/**
	 * 부서이동 삭제
	 * 
	 * @param adbDeptMvmn
	 * @throws Exception
	 */
	public void deleteAdbDeptMvmn(AdbDeptMvmn adbDeptMvmn) throws Exception;

}
