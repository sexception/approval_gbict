package egovframework.com.sppartners.adb.dao;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.com.cmm.service.impl.EgovComAbstractDAO;
import egovframework.com.sppartners.adb.vo.AdbNcrd;
import egovframework.com.sppartners.adb.vo.AdbTree;

@Repository("adbNcrdDAO")
public class AdbNcrdDAO extends EgovComAbstractDAO {

	/**
	 * 명함 목록 조회
	 * 
	 * @param adbNcrd
	 * @return
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public List<AdbTree> selectAdbNcrdList(AdbNcrd adbNcrd) throws Exception {
		return (List<AdbTree>) list("addressBookDAO.selectAdbNcrdList", adbNcrd);
	}

	/**
	 * 명함 조회
	 * 
	 * @param ncrdId
	 * @return
	 * @throws Exception
	 */
	public AdbNcrd selectAdbNcrd(String ncrdId) throws Exception {
		return (AdbNcrd) select("addressBookDAO.selectAdbNcrd", ncrdId);
	}

	/**
	 * 명함 등록
	 * 
	 * @param adbNcrd
	 * @throws Exception
	 */
	public void insertAdbNcrd(AdbNcrd adbNcrd) throws Exception {
		insert("addressBookDAO.insertAdbNcrd", adbNcrd);
	}

	/**
	 * 명함 수정
	 * 
	 * @param adbNcrd
	 * @throws Exception
	 */
	public void updateAdbNcrd(AdbNcrd adbNcrd) throws Exception {
		update("addressBookDAO.updateAdbNcrd", adbNcrd);
	}

	/**
	 * 명함 삭제
	 * 
	 * @param ncrdId
	 * @throws Exception
	 */
	public void deleteAdbNcrd(String ncrdId) throws Exception {
		delete("addressBookDAO.deleteAdbNcrd", ncrdId);
	}

	/**
	 * 명함 목록 조회(엑셀)
	 * 
	 * @param adbNcrd
	 * @return
	 * @throws Exception
	 */
	@SuppressWarnings("unchecked")
	public List<AdbNcrd> selectAdbNcrdListExcel(AdbNcrd adbNcrd)
			throws Exception {
		return (List<AdbNcrd>) list("addressBookDAO.selectAdbNcrdListExcel",
				adbNcrd);
	}
}
