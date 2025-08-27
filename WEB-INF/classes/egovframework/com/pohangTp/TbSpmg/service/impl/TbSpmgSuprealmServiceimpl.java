package egovframework.com.pohangTp.TbSpmg.service.impl;

import java.math.BigDecimal;
import java.util.List;

import javax.annotation.Resource;

import org.springframework.stereotype.Service;

import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.fdl.idgnr.EgovIdGnrService;
import egovframework.com.pohangTp.TbSpmg.service.TbSpmgSuprealmService;
import egovframework.com.pohangTp.TbSpmg.service.TbSpmgSuprealmVO;
import egovframework.com.pohangTp.company.service.TbSpmgsuprealmtaskVO;
import egovframework.com.pohangTp.company.service.impl.TbSpmgsuprealmtaskDAO;

@Service("tbSpmgSuprealmService")
public class TbSpmgSuprealmServiceimpl extends EgovAbstractServiceImpl implements TbSpmgSuprealmService {

	@Resource(name = "tbSpmgSuprealmDAO")
	private TbSpmgSuprealmDAO tbSpmgSuprealmDAO;
	
	@Resource(name="tbSpmgsuprealmtaskDAO")
    private TbSpmgsuprealmtaskDAO tbSpmgsuprealmtaskDAO;

	@Resource(name = "tbSpmgSuprealmIdGnrService")
	private EgovIdGnrService tbSpmgSuprealmIdGnrService;

	/**
	 * @Method Name : insertTbSpmgSuprealm
	 * @작성자 : 채종욱
	 * @작성일 : 20160819
	 * @변경이력 :
	 * @Method 설명 :
	 * @param
	 * @return void
	 * @throws Exception
	 */
	@Override
	public void insertTbSpmgSuprealm_S(TbSpmgSuprealmVO vo) throws Exception {
		List<TbSpmgSuprealmVO> TbSpmgSuprealmList = vo.getTbSpmgSuprealmVOList();
		TbSpmgsuprealmtaskVO tbSpmgsuprealmtaskVO = new TbSpmgsuprealmtaskVO(); 
		if (TbSpmgSuprealmList != null) {
			for (TbSpmgSuprealmVO tbSpmgSuprealmVO : TbSpmgSuprealmList) {
				if (tbSpmgSuprealmVO.getSupType() != null && tbSpmgSuprealmVO.getSupType() != null) {
					tbSpmgsuprealmtaskVO.setSupRealmSeq(tbSpmgSuprealmVO.getSupRealmSeq());
					tbSpmgsuprealmtaskDAO.deleteTbSpmgsuprealmtask_all(tbSpmgsuprealmtaskVO);
				}
			}
		}
		// 모든 지원유형 삭제
		tbSpmgSuprealmDAO.deleteTbSpmgSuprealm_all(vo.getBsnsPblanc());
		if (TbSpmgSuprealmList != null) {
			for (TbSpmgSuprealmVO tbSpmgSuprealmVO : TbSpmgSuprealmList) {
				if (tbSpmgSuprealmVO.getSupType() != null && tbSpmgSuprealmVO.getSupType() != null) {
					tbSpmgSuprealmVO.setSupRealmSeq(new BigDecimal(tbSpmgSuprealmIdGnrService.getNextStringId()));
					tbSpmgSuprealmVO.setBsnsPblanc(vo.getBsnsPblanc());
					tbSpmgSuprealmDAO.insertTbSpmgSuprealm_S(tbSpmgSuprealmVO);
				}
			}
		}

	}

	/**
	 * @Method Name : selectTbSpmgSuprealm_s
	 * @작성자 : 채종욱
	 * @작성일 : 20160819
	 * @변경이력 :
	 * @Method 설명 :
	 * @param
	 * @return
	 * @throws Exception
	 */
	@Override
	public List<?> selectTbSpmgSuprealm_s(BigDecimal bsnsPblanc) throws Exception {
		return tbSpmgSuprealmDAO.selectTbSpmgSuprealm_s(bsnsPblanc);
	}

	/**
	 * @Method Name : updateTbSpmgSuprealm_s
	 * @작성자 : 채종욱
	 * @작성일 : 20160811
	 * @변경이력 :
	 * @Method 설명 :
	 * @param
	 * @return void형
	 * @throws Exception
	 */
	@Override
	public void updateTbSpmgSuprealm_s(TbSpmgSuprealmVO vo) throws Exception {
		List<TbSpmgSuprealmVO> TbSpmgSuprealmList = vo.getTbSpmgSuprealmVOList();
		for (TbSpmgSuprealmVO tbSpmgSuprealmVO : TbSpmgSuprealmList) {
			tbSpmgSuprealmDAO.deleteTbSpmgSuprealm_s(tbSpmgSuprealmVO);
			tbSpmgSuprealmVO.setSupRealmSeq(new BigDecimal(tbSpmgSuprealmIdGnrService.getNextStringId()));
			tbSpmgSuprealmVO.setBsnsPblanc(vo.getBsnsPblanc());
			tbSpmgSuprealmDAO.insertTbSpmgSuprealm_S(tbSpmgSuprealmVO);
		}
		// tbSpmgSuprealmDAO.updateTbSpmgSuprealm_s(vo);
	}

	/**
	 * @Method Name : deleteTbSpmgSuprealm_s
	 * @작성자 : 채종욱
	 * @작성일 : 20160811
	 * @변경이력 :
	 * @Method 설명 :
	 * @param
	 * @return void형
	 * @throws Exception
	 */
	@Override
	public void deleteTbSpmgSuprealm_s(TbSpmgSuprealmVO vo) throws Exception {
		tbSpmgSuprealmDAO.deleteTbSpmgSuprealm_s(vo);
	}

	/**
	 * @Method Name : deleteTbSpmgSuprealm_option
	 * @작성자 : 채종욱
	 * @작성일 : 20160811
	 * @변경이력 :
	 * @Method 설명 :
	 * @param
	 * @return void형
	 * @throws Exception
	 */
	@Override
	public List<?> selectTbSpmgSuprealm_option(BigDecimal bsnsPblanc) throws Exception {
		return tbSpmgSuprealmDAO.selectTbSpmgSuprealm_option(bsnsPblanc);
	}

	@Override
	public void deleteTbSpmgSuprealm_all(BigDecimal vo) throws Exception {
		tbSpmgSuprealmDAO.deleteTbSpmgSuprealm_all(vo);

	}

}
