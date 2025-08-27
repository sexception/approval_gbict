package egovframework.com.pohangTp.TbSpmg.service.impl;

import java.math.BigDecimal;
import java.util.List;

import javax.annotation.Resource;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;

import egovframework.com.pohangTp.TbSpmg.service.BsnspblancDefaultVO;
import egovframework.com.pohangTp.TbSpmg.service.BsnspblancService;
import egovframework.com.pohangTp.TbSpmg.service.BsnspblancVO;
import egovframework.com.pohangTp.TbSpmg.service.TbBsnsProgressCmtVO;
import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.fdl.idgnr.EgovIdGnrService;

/**
* @FileName : bsnspblancServiceImpl.java
* @Project : gbict
* @최초작성일 : 20160811
* @작성자 : 채종욱"
* @변경이력 :
* @프로그램 설명: 공고 관리의  구현
*/
@Service("bsnspblancService")
public class BsnspblancServiceImpl extends EgovAbstractServiceImpl implements BsnspblancService {
	
	private static final Logger LOGGER = LoggerFactory.getLogger(BsnspblancServiceImpl.class);
	
	@Resource(name="bsnspblancDAO")
	private BsnspblancDAO bsnspblancDAO;
	
	@Resource(name = "bsnspblancIdGnrService")
	private EgovIdGnrService bsnspblancIdGnrService;
	
	/**
	 * @Method Name : insertBsnspblanc
	 * @작성자 : 채종욱
	 * @작성일 : 20160811
	 * @변경이력 :
	 * @Method 설명 : 지원사업 공고관리 insert
	 * @param 등록할 정보가 담긴 bsnspblancVO
	 * @return void
	 * @throws Exception
	 */
	@Override
    public BigDecimal insertBsnspblanc(BsnspblancVO vo) throws Exception {
		
		LOGGER.debug(vo.toString());

		/** ID Generation Service */
		// TODO 해당 테이블 속성에 따라 ID 제너레이션 서비스 사용
		LOGGER.debug(vo.toString());
		
		vo.setBsnsPblanc(new BigDecimal(bsnspblancIdGnrService.getNextStringId()));
		bsnspblancDAO.insertBsnspblanc_S(vo);	
		return vo.getBsnsPblanc();
    }    
    
    /**
	 * @Method Name : selectBsnspblanc_s
	 * @작성자 : 채종욱
	 * @작성일 : 20160811
	 * @변경이력 :
	 * @Method 설명 : 목록을 조회한다
	 * @param searchVO - 조회할 정보가 담긴 VO
	 * @return 조회한 List
	 * @throws Exception
	 */    
	@Override
	public List<?> selectBsnspblanc_S(BsnspblancDefaultVO vo)throws Exception {
		return bsnspblancDAO.selectBsnspblanc_S(vo);
	}
    
    /**
	 * @Method Name : selectBsnspblanc_cnt
	 * @작성자 : 채종욱
	 * @작성일 : 20160811
	 * @변경이력 :
	 * @Method 설명 : 총 갯수를 조회한다.
	 * @param searchVO - 조회할 정보가 담긴 VO
	 * @return tb_spmgbsnspblanc 총 갯수
	 * @throws Exception
	 */    
	@Override
	public int selectBsnspblanc_cnt(BsnspblancDefaultVO vo) throws Exception {
		return bsnspblancDAO.selectTbSdrsPblanc_cnt(vo);		
	}    
    
    /**
	 * @Method Name : selectBsnspblanc_Detail
	 * @작성자 : 채종욱
	 * @작성일 : 20160811
	 * @변경이력 :
	 * @Method 설명 : bsnspblancVO를 조회한다
	 * @param 조회할 정보가 담긴 TbSpmgbsnspblancVO
	 * @return 조회한 bsnspblancVO
	 * @throws Exception
	 */
	@Override
	public BsnspblancVO selectBsnspblanc_Detail(BsnspblancVO vo) throws Exception {
		return bsnspblancDAO.selectBsnspblanc_Detail(vo);
	}
    
    /**
	 * @Method Name : selectBsnspblancListTotCnt
	 * @작성자 : 채종욱
	 * @작성일 : 20160811
	 * @변경이력 :
	 * @Method 설명 : 총 갯수를 조회한다.
	 * @param searchVO - 조회할 정보가 담긴 VO
	 * @return tb_spmgbsnspblanc 총 갯수
	 * @throws Exception
	 */    
	@Override
	public int selectBsnspblanc_totalCnt()throws Exception {
		return (int)bsnspblancDAO.selectBsnspblanc_totalCnt();
	}    
    
    /**
	 * @Method Name : ModifyBsnspblanc_s
	 * @작성자 : 채종욱
	 * @작성일 : 20160811
	 * @변경이력 :
	 * @Method 설명 : 지원사업 공고관리 update
	 * @param 등록할 정보가 담긴 bsnspblancVO
	 * @return void형
	 * @throws Exception
	 */
	@Override
	public void updateBsnspblanc_S(BsnspblancVO vo) throws Exception {
		bsnspblancDAO.updateBsnspblanc_S(vo);
	}
    
    /**
	 * @Method Name : deleteBsnspblanc_s
	 * @작성자 : 채종욱
	 * @작성일 : 20160811
	 * @변경이력 :
	 * @Method 설명 : 지원사업 공고관리 delete
	 * @param 저장할 정보가 담긴 bsnspblancVO
	 * @return void형
	 * @throws Exception
	 */
	@Override
	public void deleteBsnspblanc_S(BsnspblancVO vo) throws Exception {
		bsnspblancDAO.deleteBsnspblanc_S(vo);
	}

	@Override
	public List<?> selectBsnspblanc_progres(BsnspblancDefaultVO vo) throws Exception {
		// TODO Auto-generated method stub
		return bsnspblancDAO.selectBsnspblanc_progres(vo);
	}

	@Override
	public int selectBsnspblanc_progres_cnt(BsnspblancDefaultVO vo) throws Exception {
		// TODO Auto-generated method stub
		return bsnspblancDAO.selectBsnspblanc_progres_cnt(vo);
	}

	@Override
	public void updateBsnspblanc_Apply(BsnspblancVO vo) throws Exception {
		// TODO Auto-generated method stub
		bsnspblancDAO.updateBsnspblanc_Apply(vo);
	}

	@Override
	public List<?> selectBsnspblanc_complt(BsnspblancDefaultVO vo) throws Exception {
		// TODO Auto-generated method stub
		return bsnspblancDAO.selectBsnspblanc_complt(vo);
	}

	@Override
	public int selectBsnspblanc_complt_cnt(BsnspblancDefaultVO vo) throws Exception {
		// TODO Auto-generated method stub
		return bsnspblancDAO.selectBsnspblanc_complt_cnt(vo);
	}

	@Override
	public int selectBsnspblanc_checkAuth(BsnspblancVO vo) throws Exception {
		// TODO Auto-generated method stub
		return bsnspblancDAO.selectBsnspblanc_checkAuth(vo);
	}

	@Override
	public int selectIsTask(BsnspblancVO vo) throws Exception {
		// TODO Auto-generated method stub
		return bsnspblancDAO.selectIsTask(vo);
	}

	@Override
	public void insertBsnsProgressCmt(TbBsnsProgressCmtVO tbBsnsProgressCmtVO) throws Exception{
		// TODO Auto-generated method stub
		bsnspblancDAO.insertBsnsProgressCmt(tbBsnsProgressCmtVO);
	}

	@Override
	public void updateBsnsProgressCmt(TbBsnsProgressCmtVO tbBsnsProgressCmtVO) throws Exception{
		// TODO Auto-generated method stub
		bsnspblancDAO.updateBsnsProgressCmt(tbBsnsProgressCmtVO);
	}

	@Override
	public void deleteBsnsProgressCmt(TbBsnsProgressCmtVO tbBsnsProgressCmtVO) throws Exception{
		// TODO Auto-generated method stub
		bsnspblancDAO.deleteBsnsProgressCmt(tbBsnsProgressCmtVO);
	}

	@Override
	public List<?> selectBsnsProgressCmt(TbBsnsProgressCmtVO tbBsnsProgressCmtVO) throws Exception{
		// TODO Auto-generated method stub
		return bsnspblancDAO.selectBsnsProgressCmt(tbBsnsProgressCmtVO);
	}

	@Override
	public List<?> selectBsnsProgressCmtGroupBy() throws Exception{
		// TODO Auto-generated method stub
		return bsnspblancDAO.selectBsnsProgressCmtGroupBy();
	}

	

}
