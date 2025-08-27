package egovframework.com.sppartners.cmnuse.assets.service;

import java.util.List;

/**
 * 개요 - 공용자산에 대한 Service Interface를 정의한다.
 * 
 * 상세내용 - 공용자산에 대한 등록, 수정, 삭제, 조회 기능을 제공한다.
 * 
 * @author hmson
 * @version 1.0
 *
 */

public interface CmnuseAssetsService {

	/**
	 * 등록된 공용자산 정보를 조회 한다.
	 * 
	 * @param searchVO
	 * @return
	 * @throws Exception
	 */
	public List<?> selectCmnuseAssetsList(CmnuseAssetsVO cmnuseAssetsVO) throws Exception;

	/**
	 * 공용자산 목록 총 갯수를 조회한다.
	 * 
	 * @param cmnuseAssetsVO
	 * @return
	 * @throws Exception
	 */
	public int selectCmnuseAssetsListTotCnt(CmnuseAssetsVO cmnuseAssetsVO) throws Exception;

	/**
	 * 등록된 공용자산의 상세정보를 조회한다.
	 * 
	 * @param cmnuseAssetsVO
	 * @return
	 * @throws Exception
	 */
	public CmnuseAssets selectCmnuseAssets(CmnuseAssets cmnuseAssets) throws Exception;

	/**
	 * 공용자산 정보를 신규로 등록한다.
	 * 
	 * @param cmnuseAssets
	 * @throws Exception
	 */
	public void insertCmnuseAssets(CmnuseAssets cmnuseAssets) throws Exception;

	/**
	 * 공용자산 정보를 수정한다.
	 * 
	 * @param cmnuseAssets
	 * @throws Exception
	 */
	public void updatecmnuseAssets(CmnuseAssets cmnuseAssets) throws Exception;

	/**
	 * 등록된 공용자산 정보를 삭제한다.
	 * 
	 * @param cmnuseAssets
	 * @throws Exception
	 */
	public void deleteCmnuseAssets(CmnuseAssets cmnuseAssets) throws Exception;

	public List<?> selectAssetsHistList(AssetsHistVO assetsHistVO) throws Exception;
	
	public void insertAssetsHist(AssetsHist assetsHist) throws Exception;
	
	public void updateAssetsHist(AssetsHist assetsHist) throws Exception;
	
	public void deleteAssetsHist(AssetsHist assetsHist) throws Exception;

	/**
	 * 엑셀 다운로드
	 * 
	 * @return
	 * @throws Exception
	 */
	public List<CmnuseAssets> cmnuAssetsExcel() throws Exception;
}
