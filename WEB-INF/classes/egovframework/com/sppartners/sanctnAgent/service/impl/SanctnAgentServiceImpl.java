package egovframework.com.sppartners.sanctnAgent.service.impl;

import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

import javax.annotation.Resource;

import org.springframework.stereotype.Service;

import egovframework.com.sppartners.sanctnAgent.dao.SanctnAgentDAO;
import egovframework.com.sppartners.sanctnAgent.service.SanctnAgentService;
import egovframework.com.sppartners.sanctnAgent.vo.SanctnAgentVO;
import egovframework.rte.fdl.idgnr.EgovIdGnrService;

@Service("sanctnAgentService")
public class SanctnAgentServiceImpl implements SanctnAgentService {

	@Resource(name = "sanctnAgentDAO")
	private SanctnAgentDAO sanctnAgentDAO;

	@Resource(name = "agentIdGnrService")
	private EgovIdGnrService agentIdGnrService;

	/**
	 * 대결 승인 목록 조회.
	 */
	@Override
	public List<SanctnAgentVO> selectList(SanctnAgentVO sanctnAgentVO) throws Exception {
		return sanctnAgentDAO.selectList(sanctnAgentVO);
	}

	/**
	 * 대결 등록된 총 개수.
	 */
	@Override
	public int selectTotCnt(SanctnAgentVO sanctnAgentVO) throws Exception {
		return sanctnAgentDAO.selectTotCnt(sanctnAgentVO);
	}

	/**
	 * 대결 승인 프로세스 등록.
	 */
	@Override
	public void insertAgent(SanctnAgentVO sanctnAgentVO) throws Exception {
		sanctnAgentVO.setSanctnAgentId(agentIdGnrService.getNextStringId());
		sanctnAgentDAO.insertAgent(sanctnAgentVO);
	}

	/**
	 * 대결 명령 승인.
	 */
	@Override
	public boolean confmAgent(SanctnAgentVO sanctnAgentVO) throws Exception {
		SimpleDateFormat format = new SimpleDateFormat("YYYY-MM-dd HH:mm:ss");
		String today = format.format(new Date());
		if (sanctnAgentVO.getStatus().equals("2")) {
			sanctnAgentVO.setChargerPnttm(today);
		} else if (sanctnAgentVO.getStatus().equals("3")) {
			sanctnAgentVO.setSanctnPnttm(today);
		} else if (sanctnAgentVO.getStatus().equals("4")) {
			sanctnAgentVO.setChargerPnttm(today);
			sanctnAgentVO.setSanctnPnttm(today);
		}
		return sanctnAgentDAO.confmAgent(sanctnAgentVO);
	}

	/**
	 * 대결 명령 승인.
	 */
	@Override
	public void insertAgentRegist(SanctnAgentVO sanctnAgentVO) throws Exception {

		int sanctnAgent = sanctnAgentDAO.agentOneCheckCount(sanctnAgentVO.getSelfId());

		/*
		SimpleDateFormat format = new SimpleDateFormat("YYYY-MM-dd");
		Date today = new Date();
		Date startDate = format.parse(sanctnAgentVO.getAgentSDate());
		int compare = startDate.compareTo(today);

		if (compare < 0) {
			sanctnAgentVO.setAgentAt("N");
		} else {
			sanctnAgentVO.setAgentAt("Y");
		}
		*/
		sanctnAgentVO.setAgentAt("Y");

		if (sanctnAgent > 0) {
			sanctnAgentDAO.insertAgentRegist(sanctnAgentVO, "0");
		} else {
			sanctnAgentDAO.insertAgentRegist(sanctnAgentVO, "1");
		}
	}

	/**
	 * 대결자 진행 유무 조회 (카운트).
	 */
	@Override
	public int agentOneCount(String selfId) throws Exception {
		return sanctnAgentDAO.agentOneCount(selfId);
	}

	/**
	 * 대결자 등로정보 조회 (조회).
	 */
	@Override
	public String agentOneSelect(String selfId) throws Exception {
		return sanctnAgentDAO.agentOneSelect(selfId);
	}

	/**
	 * 대결자 승인 삭제.
	 */
	@Override
	public boolean deleteAgent(String sanctnAgentId) throws Exception {
		return sanctnAgentDAO.deleteAgent(sanctnAgentId);
	}

	/**
	 * 대결자 종료일자가 오늘날짜 보다 작으면 N으로 업데이트.
	 */
	@Override
	public String updateAgent(SanctnAgentVO sanctnAgentVO) throws Exception {

		sanctnAgentDAO.updateAgent(sanctnAgentVO);
		
		sanctnAgentDAO.updateSanctnAgent(sanctnAgentVO);
		
		return "";
	}
}
