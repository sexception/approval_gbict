package egovframework.com.sppartners.cmnuse.assets.service.impl;

import java.util.List;

import javax.annotation.Resource;

import org.springframework.stereotype.Service;

import egovframework.com.cmm.LoginVO;
import egovframework.com.cmm.util.EgovUserDetailsHelper;
import egovframework.com.sppartners.cmnuse.assets.service.AssetsHist;
import egovframework.com.sppartners.cmnuse.assets.service.AssetsHistVO;
import egovframework.com.sppartners.cmnuse.assets.service.CmnuseAssets;
import egovframework.com.sppartners.cmnuse.assets.service.CmnuseAssetsService;
import egovframework.com.sppartners.cmnuse.assets.service.CmnuseAssetsVO;
import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;
import egovframework.rte.fdl.idgnr.EgovIdGnrService;

/**
 * 개요 - 공용자산에 대한 ServiceImpl 클래스를 정의한다.
 * 
 * 상세내용 - 공용자산에 대한 등록, 수정, 삭제, 조회 기능을 제공한다.
 * 
 * @author hmson
 * @version 1.0
 *
 */

@Service("cmnuseAssetsService")
public class CmnuseAssetsServiceImpl extends EgovAbstractServiceImpl implements
		CmnuseAssetsService {

	@Resource(name = "cmnuseAssetsDAO")
	private CmnuseAssetsDAO cmnuseAssetsDAO;

	/** ID Generation */
	@Resource(name = "cmnuseAssetsIdGnrService")
	private EgovIdGnrService cmnuseAssetsIdGnrService;

	/** ID Generation */
	@Resource(name = "cmnuseAssetsIdGnrService")
	private EgovIdGnrService assetsHistIdGnrService;

	@Override
	public List<?> selectCmnuseAssetsList(CmnuseAssetsVO searchVO) throws Exception {
		return cmnuseAssetsDAO.selectCmnuseAssetsList(searchVO);
	}

	@Override
	public int selectCmnuseAssetsListTotCnt(CmnuseAssetsVO cmnuseAssetsVO) throws Exception {
		return cmnuseAssetsDAO.selectCmnuseAssetsListTotCnt(cmnuseAssetsVO);
	}

	@Override
	public CmnuseAssets selectCmnuseAssets(CmnuseAssets cmnuseAssets) throws Exception {
		return cmnuseAssetsDAO.selectCmnuseAssets(cmnuseAssets);
	}

	@Override
	public void insertCmnuseAssets(CmnuseAssets cmnuseAssets) throws Exception {
		String cmnuseAssetsId = cmnuseAssetsIdGnrService.getNextStringId();
		cmnuseAssets.setCmnuseassetsId(cmnuseAssetsId);
		
		LoginVO loginUser = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		cmnuseAssets.setFrstRegisterId(loginUser.getUniqId());
		cmnuseAssetsDAO.insertCmnuseAssets(cmnuseAssets);
	}

	@Override
	public void updatecmnuseAssets(CmnuseAssets cmnuseAssets) throws Exception {
		LoginVO loginUser = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		cmnuseAssets.setLastUpdusrId(loginUser.getUniqId());
		cmnuseAssetsDAO.updatecmnuseAssets(cmnuseAssets);
	}

	@Override
	public void deleteCmnuseAssets(CmnuseAssets cmnuseAssets) throws Exception {
		cmnuseAssetsDAO.deleteCmnuseAssets(cmnuseAssets);
	}


	@Override
	public List<?> selectAssetsHistList(AssetsHistVO assetsHistVO) throws Exception {
		return cmnuseAssetsDAO.selectAssetsHistList(assetsHistVO);
	}

	@Override
	public void insertAssetsHist(AssetsHist assetsHist) throws Exception {
		String assetsHistId = assetsHistIdGnrService.getNextStringId();
		assetsHist.setAssetshistId(assetsHistId);
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		assetsHist.setFrstRegisterId(user.getUniqId());
		cmnuseAssetsDAO.insertAssetsHist(assetsHist);
	}

	@Override
	public void updateAssetsHist(AssetsHist assetsHist) throws Exception {
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		assetsHist.setFrstRegisterId(user.getUniqId());
		cmnuseAssetsDAO.updateAssetsHist(assetsHist);
	}

	@Override
	public void deleteAssetsHist(AssetsHist assetsHist) throws Exception {
		cmnuseAssetsDAO.deleteAssetsHist(assetsHist);
	}

	@Override
	public List<CmnuseAssets> cmnuAssetsExcel() throws Exception {
		return cmnuseAssetsDAO.cmnuAssetsExcel();
	}
}
