package egovframework.com.sppartners.cmnuse.assets.service.impl;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.com.cmm.service.impl.EgovComAbstractDAO;
import egovframework.com.sppartners.cmnuse.assets.service.AssetsHist;
import egovframework.com.sppartners.cmnuse.assets.service.AssetsHistVO;
import egovframework.com.sppartners.cmnuse.assets.service.CmnuseAssets;
import egovframework.com.sppartners.cmnuse.assets.service.CmnuseAssetsVO;

/**
 * 개요 - 공용자산에 대한 DAO 클래스를 정의한다.
 * 
 * 상세내용 - 공용자산에 대한 등록, 수정, 삭제, 조회 기능을 제공한다.
 * 
 * @author hmson
 * @version 1.0
 *
 */

@Repository("cmnuseAssetsDAO")
public class CmnuseAssetsDAO extends EgovComAbstractDAO {

	public List<?> selectCmnuseAssetsList(CmnuseAssetsVO cmnuseAssetsVO) throws Exception {
		return list("cmnuseAssetsDAO.selectCmnuseAssetsList", cmnuseAssetsVO);
	}

	public int selectCmnuseAssetsListTotCnt(CmnuseAssetsVO cmnuseAssetsVO) throws Exception {
		return (Integer) select("cmnuseAssetsDAO.selectCmnuseAssetsListTotCnt", cmnuseAssetsVO);
	}

	public CmnuseAssets selectCmnuseAssets(CmnuseAssets cmnuseAssets) throws Exception {
		return (CmnuseAssets) select("cmnuseAssetsDAO.selectCmnuseAssets", cmnuseAssets);
	}

	public void insertCmnuseAssets(CmnuseAssets cmnuseAssets) throws Exception {
		insert("cmnuseAssetsDAO.insertCmnuseAssets", cmnuseAssets);
	}

	public void updatecmnuseAssets(CmnuseAssets cmnuseAssets) throws Exception {
		update("cmnuseAssetsDAO.updatecmnuseAssets", cmnuseAssets);
	}

	public void deleteCmnuseAssets(CmnuseAssets cmnuseAssets) throws Exception {
		delete("cmnuseAssetsDAO.deleteCmnuseAssets", cmnuseAssets);
	}

	public List<?> selectAssetsHistList(AssetsHistVO assetsHistVO) throws Exception {
		return list("cmnuseAssetsDAO.selectAssetsHistList", assetsHistVO);
	}

	public void insertAssetsHist(AssetsHist assetsHist) throws Exception {
		insert("cmnuseAssetsDAO.insertAssetsHist", assetsHist);
	}
	
	public void updateAssetsHist(AssetsHist assetsHist) throws Exception {
		update("cmnuseAssetsDAO.updateAssetsHist", assetsHist);
	}

	public void deleteAssetsHist(AssetsHist assetsHist) throws Exception {
		delete("cmnuseAssetsDAO.deleteAssetsHist", assetsHist);
	}

	/**
	 * 엑셀 다운로드
	 * 
	 * @return
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public List<CmnuseAssets> cmnuAssetsExcel() throws Exception {
		return (List<CmnuseAssets>) list("cmnuseAssetsDAO.cmnuAssetsExcel");
	}
}
