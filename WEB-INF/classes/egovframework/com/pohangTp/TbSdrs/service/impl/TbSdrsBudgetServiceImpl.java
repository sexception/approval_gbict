package egovframework.com.pohangTp.TbSdrs.service.impl;

import java.util.List;

import javax.annotation.Resource;

import org.springframework.stereotype.Service;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.fdl.idgnr.EgovIdGnrService;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsBudgetService;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsBudgetVO;


@Service("tbSdrsBudgetService")
public class TbSdrsBudgetServiceImpl extends EgovAbstractServiceImpl implements TbSdrsBudgetService {

	private static final Logger LOGGER = LoggerFactory.getLogger(TbSdrsBudgetServiceImpl.class);

	@Resource(name = "tbSdrsBudgetDAO")
	private TbSdrsBudgetDAO tbSdrsBudgetDAO;
	
	@Resource(name = "budgetIdGnrService")
	private EgovIdGnrService budgetIdGnrService;

	@Override
	public String insertTbSdrsBudget_S(TbSdrsBudgetVO vo) throws Exception {
		LOGGER.debug(vo.toString());

		/** ID Generation Service */
		// TODO 해당 테이블 속성에 따라 ID 제너레이션 서비스 사용
		LOGGER.debug(vo.toString());
		
		vo.setBudgetseq(budgetIdGnrService.getNextBigDecimalId());

		return tbSdrsBudgetDAO.insertTbSdrsBudget_S(vo);
		// TODO 해당 테이블 정보에 맞게 수정
	}

	@Override
	public void modifyTbSdrsBudget_S(TbSdrsBudgetVO vo) throws Exception {
		// TODO Auto-generated method stub
		tbSdrsBudgetDAO.modifyTbSdrsBudget_S(vo);
	}

	@Override
	public void deleteTbSdrsBudget_S(TbSdrsBudgetVO vo) throws Exception {
		// TODO Auto-generated method stub
		tbSdrsBudgetDAO.deleteTbSdrsBudget_S(vo);
	}

	@Override
	public List<?> selectTbSdrsBudget_S(TbSdrsBudgetVO vo) throws Exception {
		// TODO Auto-generated method stub
		return tbSdrsBudgetDAO.selectTbSdrsBudget_S(vo);
	}

}
