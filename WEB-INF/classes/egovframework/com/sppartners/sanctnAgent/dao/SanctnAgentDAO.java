package egovframework.com.sppartners.sanctnAgent.dao;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.com.cmm.service.impl.EgovComAbstractDAO;
import egovframework.com.sppartners.sanctnAgent.vo.SanctnAgentVO;

@Repository("sanctnAgentDAO")
public class SanctnAgentDAO extends EgovComAbstractDAO {

	/**
	 * 대결자 명령 목록 조회.
	 */
	@SuppressWarnings("unchecked")
	public List<SanctnAgentVO> selectList(SanctnAgentVO sanctnAgentVO) throws Exception {
		return (List<SanctnAgentVO>) list("sanctnAgentDAO.selectList", sanctnAgentVO);
	}

	/**
	 * 대결자 총 개수.
	 */
	public int selectTotCnt(SanctnAgentVO sanctnAgentVO) throws Exception {
		return (int) select("sanctnAgentDAO.selectTotCnt", sanctnAgentVO);
	}

	/**
	 * 대결 승인 프로세스 등록.
	 */
	public void insertAgent(SanctnAgentVO sanctnAgentVO) throws Exception {
		insert("sanctnAgentDAO.insertAgent", sanctnAgentVO);
	}

	/**
	 * 대결자 명령 승인.
	 */
	public boolean confmAgent(SanctnAgentVO sanctnAgentVO) throws Exception {
		return update("sanctnAgentDAO.confmAgent", sanctnAgentVO) > 0;
	}

	/**
	 * 대결자 등록.
	 */
	public void insertAgentRegist(SanctnAgentVO sanctnAgentVO, String status) throws Exception {
		if ("0".equals(status)) {
			delete("sanctnAgentDAO.deleteAgentRegist", sanctnAgentVO.getSelfId());
			insert("sanctnAgentDAO.insertAgentRegist", sanctnAgentVO);
		} else {
			insert("sanctnAgentDAO.insertAgentRegist", sanctnAgentVO);
		}

	}

	/**
	 * 대결자 수정.
	 */
	public void updateAgentRegist(SanctnAgentVO sanctnAgentVO) throws Exception {
		insert("sanctnAgentDAO.updateAgentRegist", sanctnAgentVO);
	}

	/**
	 * 대결자 진행 유무 조회 (카운트).
	 */
	public int agentOneCount(String selfId) throws Exception {
		return (int) select("sanctnAgentDAO.agentOneCount", selfId);
	}

	/**
	 * 대결자 진행 유무 조회 (카운트).
	 */
	public int agentOneCheckCount(String selfId) throws Exception {
		return (int) select("sanctnAgentDAO.agentOneCheckCount", selfId);
	}

	/**
	 * 대결자 등로정보 조회 (조회).
	 */
	public String agentOneSelect(String selfId) throws Exception {
		return (String) select("sanctnAgentDAO.agentOneSelect", selfId);
	}

	/**
	 * 대결자 승인 삭제.
	 */
	public boolean deleteAgent(String sanctnAgentId) throws Exception {
		return delete("sanctnAgentDAO.deleteAgent", sanctnAgentId) > 0;
	}

	/**
	 * 대결자 종료일자가 오늘날짜 보다 작으면 N으로 업데이트.
	 */
	public boolean updateAgent(SanctnAgentVO sanctnAgentVO) throws Exception {
		return update("sanctnAgentDAO.updateAgent", sanctnAgentVO) > 0;
	}
	
	/**
	 * 대결자승인 종료일자가 오늘날짜 보다 작으면 N으로 업데이트.
	 */
	public boolean updateSanctnAgent(SanctnAgentVO sanctnAgentVO) throws Exception {
		return update("sanctnAgentDAO.updateSanctnAgent", sanctnAgentVO) > 0;
	}
}
