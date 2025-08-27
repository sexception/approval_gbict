package egovframework.com.pohangTp.TbSdrs.service.impl;

import java.math.BigDecimal;
import java.util.List;

import javax.annotation.Resource;

import org.springframework.stereotype.Service;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.fdl.idgnr.EgovIdGnrService;
import egovframework.com.eplatform.gscc.service.TbBusinessNoticeBoardVO;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsPblancDefaultVO;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsPblancService;
import egovframework.com.pohangTp.TbSdrs.service.TbSdrsPblancVO;

/**
 * @Class Name : TbCompanyinfoServiceImpl.java
 * @Description : TbCompanyinfo Business Implement class
 * @Modification Information
 *
 * @author 이영목
 * @since 20160615
 * @version 1.0
 * @see Copyright (C) All right reserved.
 */

@Service("tbSdrsPblancService")
public class TbSdrsPblancServiceImpl extends EgovAbstractServiceImpl implements TbSdrsPblancService {

	private static final Logger LOGGER = LoggerFactory.getLogger(TbSdrsPblancServiceImpl.class);

	@Resource(name = "tbSdrsPblancDAO")
	private TbSdrsPblancDAO tbSdrsPblancDAO;

	@Resource(name = "pblancIdGnrService")
	private EgovIdGnrService pblancIdGnrService;


	@Override
	public void insertTbSdrsPblanc(TbSdrsPblancVO vo) throws Exception {
		LOGGER.debug(vo.toString());

		/** ID Generation Service */
		// TODO 해당 테이블 속성에 따라 ID 제너레이션 서비스 사용
		LOGGER.debug(vo.toString());
		
		vo.setPblancseq(new BigDecimal(pblancIdGnrService.getNextStringId()));
		tbSdrsPblancDAO.insertTbSdrsPblanc_S(vo);
		// TODO 해당 테이블 정보에 맞게 수정
	}

	@Override
	public List<?> selectTbSdrsPblanc_S(TbSdrsPblancDefaultVO vo) throws Exception {
		return tbSdrsPblancDAO.selectTbSdrsPblanc_S(vo);
	}

	@Override
	public int selectTbSdrsPblanc_cnt(TbSdrsPblancDefaultVO vo) throws Exception {
		// TODO Auto-generated method stub
		return tbSdrsPblancDAO.selectTbSdrsPblanc_cnt(vo);
	}

	@Override
	public TbSdrsPblancVO selectTbSdrsPblanc_Detail(TbSdrsPblancVO vo) throws Exception {
		// TODO Auto-generated method stub
		return tbSdrsPblancDAO.selectTbSdrsPblanc_Detail(vo);
	}

	@Override
	public int selectTbSdrsPblanc_totalCnt() throws Exception {
		// TODO Auto-generated method stub
		return (int)tbSdrsPblancDAO.selectTbSdrsPblanc_totalCnt();
	}

	@Override
	public void modifyTbSdrsPblanc_S(TbSdrsPblancVO vo) throws Exception {
		tbSdrsPblancDAO.modifyTbSdrsPblanc_S(vo);
		
	}

	@Override
	public void deleteTbSdrsPblanc_S(TbSdrsPblancVO vo) throws Exception {
		tbSdrsPblancDAO.deleteTbSdrsPblanc_S(vo);
		
	}

	@Override
	public List<?> selectTbSdrsPblancPopup(TbSdrsPblancDefaultVO vo)
			throws Exception {
		// TODO Auto-generated method stub
		return tbSdrsPblancDAO.selectTbSdrsPblancPopup(vo);
	}

	@Override
	public int selectTbSdrsPblancPopup_cnt(TbSdrsPblancDefaultVO vo)
			throws Exception {
		// TODO Auto-generated method stub
		return tbSdrsPblancDAO.selectTbSdrsPblancPopup_cnt(vo);
	}

}
