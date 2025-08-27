package egovframework.com.sppartners.sanctnAgent.service;

import java.util.List;

import egovframework.com.sppartners.sanctnAgent.vo.SanctnAgentVO;

public interface SanctnAgentService {

	/**
	 * 대결 승인 목록 조회.
	 */
	List<SanctnAgentVO> selectList(SanctnAgentVO sanctnAgentVO) throws Exception;

	/**
	 * 대결 등록된 총 개수.
	 */
	int selectTotCnt(SanctnAgentVO sanctnAgentVO) throws Exception;

	/**
	 * 대결 승인 프로세스 등록.
	 */
	void insertAgent(SanctnAgentVO sanctnAgentVO) throws Exception;

	/**
	 * 대결자 명령 승인.
	 */
	boolean confmAgent(SanctnAgentVO sanctnAgentVO) throws Exception;

	/**
	 * 대결자 등록.
	 */
	void insertAgentRegist(SanctnAgentVO sanctnAgentVO) throws Exception;

	/**
	 * 대결자 진행 유무 조회 (카운트).
	 */
	int agentOneCount(String selfId) throws Exception;

	/**
	 * 대결자 등로정보 조회 (조회).
	 */
	String agentOneSelect(String selfId) throws Exception;

	/**
	 * 대결자 승인 삭제.
	 */
	boolean deleteAgent(String sanctnAgentId) throws Exception;

	/**
	 * 대결자 종료일자가 오늘날짜 보다 작으면 N으로 업데이트.
	 */
	String updateAgent(SanctnAgentVO sanctnAgentVO) throws Exception;
}
