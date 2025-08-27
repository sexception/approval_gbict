package egovframework.com.sppartners.org.user.service;

import java.util.List;

import egovframework.com.sppartners.org.user.vo.OrgCts;
import egovframework.com.sppartners.org.user.vo.OrgPassword;
import egovframework.com.sppartners.org.user.vo.User;
import egovframework.com.sppartners.org.user.vo.UserVO;

public interface UserService {

	/**
	 * 사용자 검색 조회.
	 */
	List<UserVO> selectList(String searchKeyword, String isDeleteUser)
			throws Exception;

	/**
	 * 부서별 사용자 조회.
	 */
	List<UserVO> selectListByDept(String orgnztId, String isDeleteUser)
			throws Exception;

	/**
	 * 로그인 아이디 중복확인.
	 */
	boolean duplicateEmplyrId(String emplyrId) throws Exception;

	/**
	 * 사용자 등록.
	 */
	void insertUser(User user) throws Exception;

	/**
	 * 사용자 상세보기.
	 */
	UserVO selectUser(String esntlId) throws Exception;

	/**
	 * 사용자 수정.
	 */
	String updateUser(User user) throws Exception;

	/**
	 * 사용자 삭제.
	 */
	boolean deleteUser(String esntlId) throws Exception;

	/**
	 * 사용자 복구.
	 */
	boolean restoreUser(String esntlId) throws Exception;

	/**
	 * 겸직 목록 조회.
	 */
	List<OrgCts> selectListCts(String esntlId) throws Exception;

	/**
	 * 겸직 등록.
	 */
	void insertCts(OrgCts orgCts) throws Exception;

	/**
	 * 겸직 삭제.
	 */
	boolean deleteCts(OrgCts orgCts) throws Exception;

	/**
	 * 패스워드 변경
	 */
	boolean updatePassword(OrgPassword orgPassword) throws Exception;

	/**
	 * 사용자맵 조회.
	 */
	List<UserVO> selectUserMap() throws Exception;

	/**
	 * 사용자 조회.
	 */
	List<UserVO> transferList(String transferId) throws Exception;

	/**
	 * 엑셀 다운로드.
	 */
	List<UserVO> selectListExcel() throws Exception;

	/**
	 * 사용자 중지.
	 */
	//boolean suspendUser(String esntlId) throws Exception;

	/**
	 * 사용자 중지 복원.
	 */
	//boolean approvalUser(String esntlId) throws Exception;

	/**
	 * 사용자 숨기기.
	 */
	boolean hiddenUser(String esntlId) throws Exception;

	/**
	 * 사용자 보이기.
	 */
	boolean showUser(String esntlId) throws Exception;
}
