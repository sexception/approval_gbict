package egovframework.com.pohangTp.TbDti.service.impl;

import java.util.List;

import javax.annotation.Resource;

import org.springframework.stereotype.Service;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.fdl.idgnr.EgovIdGnrService;
import egovframework.com.pohangTp.TbDti.service.TbDtiDefaultVO;
import egovframework.com.pohangTp.TbDti.service.TbDtiService;
import egovframework.com.pohangTp.TbDti.service.TbDtiVO;
import egovframework.com.pohangTp.TbSdrs.service.TbPartcptnService;
import egovframework.com.pohangTp.TbSdrs.service.TbPartcptnVO;


@Service("tbDtiService")
public class TbDtiServiceImpl extends EgovAbstractServiceImpl implements TbDtiService {

	private static final Logger LOGGER = LoggerFactory.getLogger(TbDtiServiceImpl.class);

	@Resource(name = "tbDtiDAO")
	private TbDtiDAO tbDtiDAO;
	
	@Resource(name = "tbDtiIdGnrService")
	private EgovIdGnrService tbDtiIdGnrService;

	@Override
	public void insertTbDti(TbDtiVO vo) throws Exception {
		// TODO Auto-generated method stub
		vo.setDtiSeq(tbDtiIdGnrService.getNextBigDecimalId());
		
		tbDtiDAO.insertTbDti(vo);
	}

	@Override
	public List<?> selectTbDti(TbDtiDefaultVO searchVO) throws Exception {
		// TODO Auto-generated method stub
		return tbDtiDAO.selectTbDti(searchVO);
	}

	@Override
	public int selectTbDti_cnt(TbDtiDefaultVO searchVO) throws Exception {
		// TODO Auto-generated method stub
		return tbDtiDAO.selectTbDti_cnt(searchVO);
	}

	@Override
	public TbDtiVO selectTbDti_detail(TbDtiVO vo) throws Exception {
		// TODO Auto-generated method stub
		return tbDtiDAO.selectTbDti_detail(vo);
	}

	@Override
	public int selectTbDti_totalCnt() throws Exception {
		// TODO Auto-generated method stub
		return tbDtiDAO.selectTbDti_totalCnt();
	}

	@Override
	public void updateTbDti(TbDtiVO vo) throws Exception {
		// TODO Auto-generated method stub
		tbDtiDAO.updateTbDti(vo);
	}

	@Override
	public void deleteTbDti(TbDtiVO vo) throws Exception {
		// TODO Auto-generated method stub
		tbDtiDAO.deleteTbDti(vo);
	}

	@Override
	public List<?> selectTbDti_company(TbDtiDefaultVO searchVO) throws Exception {
		// TODO Auto-generated method stub
		return tbDtiDAO.selectTbDti_company(searchVO);
	}

	@Override
	public int selectTbDti_cnt_company(TbDtiDefaultVO searchVO) throws Exception {
		// TODO Auto-generated method stub
		return tbDtiDAO.selectTbDti_cnt_company(searchVO);
	}


	
}
