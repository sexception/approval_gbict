package egovframework.com.sppartners.adb.dao;

import javax.annotation.Resource;

import org.springframework.stereotype.Repository;

import com.ibatis.sqlmap.client.SqlMapClient;

import egovframework.com.cmm.service.impl.EgovComAbstractDAO;
import egovframework.com.sppartners.adb.vo.AdbUserVO;

//@Repository("msgDAO")
public class MsgDAO extends EgovComAbstractDAO {

	@Resource(name = "msg.sqlMapClient")
	public void setSuperSqlMapClient(SqlMapClient sqlMapClient) {
		super.setSuperSqlMapClient(sqlMapClient);
	}

	/**
	 * 메신저 사용자 추가
	 * 
	 * @param adbUserVO
	 * @throws Exception
	 */
	public void insertMsg(AdbUserVO adbUserVO) throws Exception {
		insert("msgDAO.insertMsg", adbUserVO);
	}

	/**
	 * 부서, 직책 정보 수정
	 * 
	 * @param adbUserVO
	 * @throws Exception
	 */
	public void updateMsg(AdbUserVO adbUserVO) throws Exception {
		update("msgDAO.updateMsg", adbUserVO);
	}

	/**
	 * 패스워드 수정
	 * 
	 * @param adbUserVO
	 * @throws Exception
	 */
	public void updateMsgPassword(AdbUserVO adbUserVO) throws Exception {
		update("msgDAO.updateMsgPassword", adbUserVO);
	}
}
