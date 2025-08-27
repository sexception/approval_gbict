package egovframework.com.pohangTp.company.service.impl;

import java.util.List;

import javax.annotation.Resource;

import org.springframework.stereotype.Service;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.fdl.idgnr.EgovIdGnrService;
import egovframework.com.pohangTp.TbSpmg.service.BsnspblancService;
import egovframework.com.pohangTp.TbSpmg.service.BsnspblancVO;
import egovframework.com.pohangTp.company.service.TbSpmgcomlistVO;
import egovframework.com.pohangTp.company.service.TbSpmgtaskDefaultVO;
import egovframework.com.pohangTp.company.service.TbSpmgtaskService;
// Vo 객체에 대한 import 구문
// import (vo package).TbSpmgtaskDefaultVO;
// import (vo package).TbSpmgtaskVO;
// Dao 객체에 대한 import 구문
// import (dao package).TbSpmgtaskDAO;
import egovframework.com.pohangTp.company.service.TbSpmgtaskVO;

/**
 * @Class Name : TbSpmgtaskServiceImpl.java
 * @Description : TbSpmgtask Business Implement class
 * @Modification Information
 *
 * @author 이영목
 * @since 20160828
 * @version 1.0
 * @see Copyright (C) All right reserved.
 */

@Service("tbSpmgtaskService")
public class TbSpmgtaskServiceImpl extends EgovAbstractServiceImpl implements TbSpmgtaskService {

	private static final Logger LOGGER = LoggerFactory.getLogger(TbSpmgtaskServiceImpl.class);

	@Resource(name = "tbSpmgtaskDAO")
	private TbSpmgtaskDAO tbSpmgtaskDAO;
	
	@Resource(name = "spmgTaskIdGnrService")
	private EgovIdGnrService spmgTaskIdGnrService;
	
	@Resource(name = "bsnspblancService")
	private BsnspblancService bsnspblancService;

	/** ID Generation */
	// @Resource(name="{egovTbSpmgtaskIdGnrService}")
	// private EgovIdGnrService egovIdGnrService;

	/**
	 * tb_spmgtask을 등록한다.
	 * 
	 * @param vo
	 *            - 등록할 정보가 담긴 TbSpmgtaskVO
	 * @return 등록 결과
	 * @exception Exception
	 */
	public String insertTbSpmgtask(TbSpmgtaskVO vo) throws Exception {
		LOGGER.debug(vo.toString());

		/** ID Generation Service */
		// TODO 해당 테이블 속성에 따라 ID 제너레이션 서비스 사용
		// String id = egovIdGnrService.getNextStringId();
		vo.setTaskSeq(spmgTaskIdGnrService.getNextBigDecimalId());
		// vo.setId(id);
		LOGGER.debug(vo.toString());

		tbSpmgtaskDAO.insertTbSpmgtask(vo);
		// TODO 해당 테이블 정보에 맞게 수정
		return null;
	}

	/**
	 * tb_spmgtask을 수정한다.
	 * 
	 * @param vo
	 *            - 수정할 정보가 담긴 TbSpmgtaskVO
	 * @return void형
	 * @exception Exception
	 */
	public void updateTbSpmgtask(TbSpmgtaskVO vo) throws Exception {
		tbSpmgtaskDAO.updateTbSpmgtask(vo);
	}

	public void updateTbSpmgtaskApply(TbSpmgtaskVO tbSpmgtaskVO) throws Exception {
		List<TbSpmgtaskVO> taskVoList = tbSpmgtaskVO.getTbSpmgtaskVOList();
		if(taskVoList != null){
			for (TbSpmgtaskVO taskVO : taskVoList) {
				tbSpmgtaskDAO.updateTbSpmgtaskApply(taskVO);
			}
		}
		BsnspblancVO vo = new BsnspblancVO();
		vo.setBsnsPblanc(tbSpmgtaskVO.getBsnsPblanc());
		bsnspblancService.updateBsnspblanc_Apply(vo);
	}

	/**
	 * tb_spmgtask을 삭제한다.
	 * 
	 * @param vo
	 *            - 삭제할 정보가 담긴 TbSpmgtaskVO
	 * @return void형
	 * @exception Exception
	 */
	public void deleteTbSpmgtask(TbSpmgtaskVO vo) throws Exception {
		tbSpmgtaskDAO.deleteTbSpmgtask(vo);
	}

	/**
	 * tb_spmgtask을 조회한다.
	 * 
	 * @param vo
	 *            - 조회할 정보가 담긴 TbSpmgtaskVO
	 * @return 조회한 tb_spmgtask
	 * @exception Exception
	 */
	public TbSpmgtaskVO selectTbSpmgtask(TbSpmgcomlistVO vo) throws Exception {
		TbSpmgtaskVO resultVO = tbSpmgtaskDAO.selectTbSpmgtask(vo);
		if (resultVO == null)
			throw processException("info.nodata.msg");
		return resultVO;
	}

	/**
	 * tb_spmgtask 목록을 조회한다.
	 * 
	 * @param searchVO
	 *            - 조회할 정보가 담긴 VO
	 * @return tb_spmgtask 목록
	 * @exception Exception
	 */
	public List<?> selectTbSpmgtaskList(TbSpmgtaskDefaultVO searchVO) throws Exception {
		return tbSpmgtaskDAO.selectTbSpmgtaskList(searchVO);
	}

	/**
	 * tb_spmgtask 총 갯수를 조회한다.
	 * 
	 * @param searchVO
	 *            - 조회할 정보가 담긴 VO
	 * @return tb_spmgtask 총 갯수
	 * @exception
	 */
	public int selectTbSpmgtaskListTotCnt(TbSpmgtaskDefaultVO searchVO) {
		return tbSpmgtaskDAO.selectTbSpmgtaskListTotCnt(searchVO);
	}

	@Override
	public List<?> selectTbSpmgTask_ProgessiveList(TbSpmgtaskVO tbSpmgtaskVO) throws Exception {
		// TODO Auto-generated method stub
		return tbSpmgtaskDAO.selectTbSpmgTask_ProgessiveList(tbSpmgtaskVO);
	}

	@Override
	public int selectTbSpmgTask_ProgessiveList_cnt(TbSpmgtaskVO tbSpmgtaskVO) {
		// TODO Auto-generated method stub
		return tbSpmgtaskDAO.selectTbSpmgTask_ProgessiveList_cnt(tbSpmgtaskVO);
	}

	@Override
	public List<?> selectTbSpmgtask_ReceptList(TbSpmgtaskVO tbSpmgtaskVO) throws Exception {
		// TODO Auto-generated method stub
		return tbSpmgtaskDAO.selectTbSpmgtask_ReceptList(tbSpmgtaskVO);
	}

	@Override
	public int selectTbSpmgtask_ReceptList_Cnt(TbSpmgtaskVO tbSpmgtaskVO) {
		// TODO Auto-generated method stub
		return tbSpmgtaskDAO.selectTbSpmgtask_ReceptList_Cnt(tbSpmgtaskVO);
	}

	@Override
	public void updateTbSpmgtaskChange(TbSpmgtaskVO vo) throws Exception {
		// TODO Auto-generated method stub
		tbSpmgtaskDAO.updateTbSpmgtaskChange(vo);
	}

	@Override
	public List<?> selectTbSpmgTaskCompleteList(TbSpmgtaskVO tbSpmgtaskVO) throws Exception {
		// TODO Auto-generated method stub
		return tbSpmgtaskDAO.selectTbSpmgTaskCompleteList(tbSpmgtaskVO);
	}

	@Override
	public int selectTbSpmgTaskCompleteList_cnt(TbSpmgtaskVO tbSpmgtaskVO) throws Exception {
		// TODO Auto-generated method stub
		return tbSpmgtaskDAO.selectTbSpmgTaskCompleteList_cnt(tbSpmgtaskVO);
	}

}
