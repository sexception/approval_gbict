package egovframework.com.sppartners.org.dept.service;

import java.util.List;

import egovframework.com.sppartners.org.dept.vo.Dept;
import egovframework.com.sppartners.org.dept.vo.DeptMvmn;
import egovframework.com.sppartners.org.dept.vo.DeptTreeVO;

public interface DeptService {

	/**
	 * 부서트리 목록 조회.
	 */
	List<DeptTreeVO> selectTreeList(String isDeleteDept) throws Exception;

	/**
	 * 부서 목록 조회.
	 */
	List<Dept> selectListAll() throws Exception;

	/**
	 * 부서 조회.
	 */
	Dept selectDept(String id) throws Exception;

	/**
	 * 부서 수정.
	 */
	boolean updateDept(Dept dept) throws Exception;

	/**
	 * 부서 등록.
	 */
	void insertDept(Dept dept) throws Exception;

	/**
	 * 부서 삭제.
	 */
	boolean deleteDept(String id) throws Exception;

	/**
	 * 부서 복원.
	 */
	boolean restoreDept(String id) throws Exception;

	/**
	 * 부서 이동 등록.
	 */
	void insertDeptMvmn(DeptMvmn deptMvmn) throws Exception;
}
