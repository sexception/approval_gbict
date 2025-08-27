package egovframework.com.sppartners.org.user.dao;

import javax.annotation.Resource;

import org.springframework.stereotype.Repository;

import com.ibatis.sqlmap.client.SqlMapClient;

import egovframework.com.cmm.service.impl.EgovComAbstractDAO;
import egovframework.com.sppartners.org.user.vo.UserVO;

//@Repository("orgMsgDAO")
public class OrgMsgDAO extends EgovComAbstractDAO {

//	@Resource(name = "msg.sqlMapClient")
//	public void setSuperSqlMapClient(SqlMapClient sqlMapClient) {
//		super.setSuperSqlMapClient(sqlMapClient);
//	}

	/**
	 * 메신저 사용자 추가
	 */
	public void insertMsg(UserVO userVO) throws Exception {
		insert("orgMsgDAO.insertMsg", userVO);
	}

	/**
	 * 부서, 직책 정보 수정
	 */
	public void updateMsg(UserVO userVO) throws Exception {
		update("orgMsgDAO.updateMsg", userVO);
	}

	/**
	 * 패스워드 수정
	 */
	public void updateMsgPassword(UserVO userVO) throws Exception {
		update("orgMsgDAO.updateMsgPassword", userVO);
	}

	/**
	 * 사용자 사용중지
	 */
	public void suspendUser(UserVO userVO) throws Exception {
		update("orgMsgDAO.suspendUser", userVO);
	}

	/**
	 * 사용자 중지복원
	 */
	public void approvalUser(UserVO userVO) throws Exception {
		update("orgMsgDAO.approvalUser", userVO);
	}
}
