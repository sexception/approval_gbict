package egovframework.com.pohangTp.TbSdrs.service.impl;

import java.util.List;

import javax.annotation.Resource;

import org.springframework.stereotype.Service;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.fdl.idgnr.EgovIdGnrService;
import egovframework.com.pohangTp.TbSdrs.service.TbPartcptnService;
import egovframework.com.pohangTp.TbSdrs.service.TbPartcptnVO;


@Service("tbPartcptnService")
public class TbPartcptnServiceImpl extends EgovAbstractServiceImpl implements TbPartcptnService {

	private static final Logger LOGGER = LoggerFactory.getLogger(TbPartcptnServiceImpl.class);

	@Resource(name = "tbPartcptnDAO")
	private TbPartcptnDAO tbPartcptnDAO;
	
	@Resource(name = "partcptnIdGnrService")
	private EgovIdGnrService partcptnIdGnrService;


	@Override
	public String insertTbPartcptn_S(TbPartcptnVO vo) throws Exception {
		LOGGER.debug(vo.toString());

		/** ID Generation Service */
		// TODO 해당 테이블 속성에 따라 ID 제너레이션 서비스 사용
		LOGGER.debug(vo.toString());

		vo.setPartcptnseq(partcptnIdGnrService.getNextBigDecimalId());
		int lastId = tbPartcptnDAO.selectTbSdrsPartcptnID(vo);
		
		 if(lastId == 0){
				vo.setRm("-");
		}else{
			vo.setRm("변경");
		}
		return tbPartcptnDAO.insertTbPartcptn_S(vo);
		// TODO 해당 테이블 정보에 맞게 수정
	}

	@Override
	public void modifyTbPartcptn_S(TbPartcptnVO vo) {
		// TODO Auto-generated method stub
		tbPartcptnDAO.modifyTbPartcptn_S(vo);
	}

	@Override
	public void deleteTbPartcptn_S(TbPartcptnVO vo) {
		// TODO Auto-generated method stub
		tbPartcptnDAO.deleteTbPartcptn_S(vo);
	}

	@Override
	public List<?> selectTbSdrsPartcptn_S(TbPartcptnVO vo) throws Exception {
		// TODO Auto-generated method stub
		return tbPartcptnDAO.selectTbSdrsPartcptn_S(vo);
	}

	@Override
	public List<?> selectTbSdrsPartcptnLast(TbPartcptnVO vo) throws Exception {
		// TODO Auto-generated method stub
		return tbPartcptnDAO.selectTbSdrsPartcptnLast(vo);
	}

	@Override
	public List<TbPartcptnVO> selectPopupTbPartcptn_S(TbPartcptnVO vo) throws Exception {
		// TODO Auto-generated method stub
		return tbPartcptnDAO.selectPopupTbPartcptn_S(vo);
	}

	@Override
	public int selectPopupTbPartcptn_cnt(TbPartcptnVO searchVO) {
		// TODO Auto-generated method stub
		return tbPartcptnDAO.selectPopupTbPartcptn_cnt(searchVO);
	}

	@Override
	public List<TbPartcptnVO> selectTbPartcptn_Group(TbPartcptnVO vo) throws Exception {
		// TODO Auto-generated method stub
		return tbPartcptnDAO.selectTbPartcptn_Group(vo);
	}

	@Override
	public List<TbPartcptnVO> selectPopupTbPartcptn_lastList(TbPartcptnVO vo) throws Exception {
		// TODO Auto-generated method stub
		return tbPartcptnDAO.selectPopupTbPartcptn_lastList(vo);
	}

	@Override
	public int selectPopupTbPartcptn_lastList_cnt(TbPartcptnVO searchVO) {
		// TODO Auto-generated method stub
		return tbPartcptnDAO.selectPopupTbPartcptn_lastList_cnt(searchVO);
	}

}
