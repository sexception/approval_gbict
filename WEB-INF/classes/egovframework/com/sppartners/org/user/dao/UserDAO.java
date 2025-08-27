package egovframework.com.sppartners.org.user.dao;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

import org.springframework.stereotype.Repository;

import egovframework.com.cmm.service.impl.EgovComAbstractDAO;
import egovframework.com.sppartners.org.user.vo.OrgCts;
import egovframework.com.sppartners.org.user.vo.OrgPassword;
import egovframework.com.sppartners.org.user.vo.OrgTransfer;
import egovframework.com.sppartners.org.user.vo.User;
import egovframework.com.sppartners.org.user.vo.UserVO;

@Repository("userDAO")
public class UserDAO extends EgovComAbstractDAO {

	/**
	 * 사용자 검색 조회.
	 */
	@SuppressWarnings("unchecked")
	public List<UserVO> selectList(String searchKeyword, String isDeleteUser)
			throws Exception {
		Map<String, String> map = new HashMap<String, String>();
		map.put("searchKeyword", searchKeyword);
		map.put("isDeleteUser", isDeleteUser);
		return (List<UserVO>) list("userDAO.selectList", map);
	}

	/**
	 * 부서별 사용자 조회.
	 */
	@SuppressWarnings("unchecked")
	public List<UserVO> selectListByDept(String orgnztId, String isDeleteUser)
			throws Exception {
		Map<String, String> map = new HashMap<String, String>();
		map.put("orgnztId", orgnztId);
		map.put("isDeleteUser", isDeleteUser);
		return (List<UserVO>) list("userDAO.selectListByDept", map);
	}

	/**
	 * 로그인 아이디 중복 확인.
	 */
	public boolean duplicateEmplyrId(String emplyrId) throws Exception {
		User user = (User) select("userDAO.duplicateEmplyrId", emplyrId);
		if (user == null) {
			return true;
		} else {
			return false;
		}
	}

	/**
	 * 사용자 등록.
	 */
	public void insertUser(User user) throws Exception {
		insert("userDAO.insertUser", user);
	}

	/**
	 * 사용자 상세보기.
	 */
	public UserVO selectUser(String esntlId) throws Exception {
		return (UserVO) select("userDAO.selectUser", esntlId);
	}

	/**
	 * 사용자 수정.
	 */
	public boolean updateUser(User user) throws Exception {
		return update("userDAO.updateUser", user) > 0;
	}

	/**
	 * 사용자 삭제.
	 */
	public boolean deleteUser(String esntlId) throws Exception {
		return update("userDAO.deleteUser", esntlId) > 0;
	}

	/**
	 * 사용자 복구.
	 */
	public boolean restoreUser(String esntlId) throws Exception {
		return update("userDAO.restoreUser", esntlId) > 0;
	}

	/**
	 * 겸직 목록 조회.
	 */
	@SuppressWarnings("unchecked")
	public List<OrgCts> selectListCts(String esntlId) throws Exception {
		return (List<OrgCts>) list("userDAO.selectListCts", esntlId);
	}

	/**
	 * 겸직 삭제된 목록 조회.
	 */
	@SuppressWarnings("unchecked")
	public List<OrgCts> selectDeleteListCts(String esntlId) throws Exception {
		return (List<OrgCts>) list("userDAO.selectDeleteListCts", esntlId);
	}

	/**
	 * 겸직 등록.
	 */
	public void insertCts(OrgCts orgCts) throws Exception {
		insert("userDAO.insertCts", orgCts);
	}

	/**
	 * 겸직 삭제.
	 */
	public boolean deleteCts(OrgCts orgCts) throws Exception {
		return update("userDAO.deleteCts", orgCts) > 0;
	}

	/**
	 * 겸직 복구.
	 */
	public boolean restoreCts(OrgCts orgCts) throws Exception {
		return update("userDAO.restoreCts", orgCts) > 0;
	}

	/**
	 * 패스워드 변경.
	 */
	public boolean updatePassword(OrgPassword orgPassword) throws Exception {
		return update("userDAO.updatePassword", orgPassword) > 0;
	}

	/**
	 * 사용자맵 조회.
	 */
	@SuppressWarnings("unchecked")
	public List<UserVO> selectUserMap() throws Exception {
		return (List<UserVO>) list("userDAO.selectUserMap");
	}

	/**
	 * 문서공유 COUNT(조회).
	 * 
	 * @param esntlId
	 * @return
	 * @throws Exception
	 */
	public int selectfrmManagerChange(OrgTransfer orgTransfer) throws Exception {
		return (Integer) select("userDAO.selectfrmManagerChangeCount",
				orgTransfer);
	}

	/**
	 * 문서공유 삭제.
	 * 
	 * @param orgTransfer
	 * @return
	 * @throws Exception
	 */
	public void deletefrmManagerChange(OrgTransfer orgTransfer)
			throws Exception {
		delete("userDAO.deletefrmManagerChange", orgTransfer);
	}

	/**
	 * 문서공유 등록.
	 * 
	 * @param orgTransfer
	 * @return
	 * @throws Exception
	 */
	public void insertfrmManagerChange(OrgTransfer orgTransfer)
			throws Exception {
		insert("userDAO.insertfrmManagerChange", orgTransfer);
	}

	/**
	 * 공유된 사용자 상세 조회.
	 * 
	 * @param transferId
	 * @return
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public List<UserVO> transferList(List<String> esntlIdList) throws Exception {
		return (List<UserVO>) list("userDAO.selectfrmManagerChange",
				esntlIdList);
	}

	/**
	 * 엑셀 다운로드.
	 */
	@SuppressWarnings("unchecked")
	public List<UserVO> selectListExcel() throws Exception {
		return (List<UserVO>) list("userDAO.selectListExcel");
	}

	/**
	 * 사용자 중지.
	 */
	/*public boolean suspendUser(String esntlId) throws Exception {
		return update("userDAO.suspendUser", esntlId) > 0;
	}*/

	/**
	 * 사용자 중지 복원.
	 */
	/*public boolean approvalUser(String esntlId) throws Exception {
		return update("userDAO.approvalUser", esntlId) > 0;
	}*/
	
	/**
	 * 사용자 숨기기.
	 */
	public boolean hiddenUser(String esntlId) throws Exception {
		return update("userDAO.hiddenUser", esntlId) > 0;
	}

	/**
	 * 사용자 보이기.
	 */
	public boolean showUser(String esntlId) throws Exception {
		return update("userDAO.showUser", esntlId) > 0;
	}
}
