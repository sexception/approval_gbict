package egovframework.com.sppartners.adb.service;

import java.util.List;

import egovframework.com.sppartners.adb.vo.AdbNcrd;

public interface AdbNcrdService {

	/**
	 * 명함 목록 조회
	 * 
	 * @param adbNcrd
	 * @return
	 * @throws Exception
	 */
	public String selectAdbNcrdList(AdbNcrd adbNcrd) throws Exception;

	/**
	 * 명함 등록
	 * 
	 * @param adbNcrd
	 * @throws Exception
	 */
	public void insertAdbNcrd(AdbNcrd adbNcrd) throws Exception;

	/**
	 * 명함 수정
	 * 
	 * @param adbNcrd
	 * @throws Exception
	 */
	public void updateAdbNcrd(AdbNcrd adbNcrd) throws Exception;

	/**
	 * 명함 공유
	 * 
	 * @param adbNcrd
	 * @return
	 * @throws Exception
	 */
	public String cnrsAdbNcrd(AdbNcrd adbNcrd) throws Exception;

	/**
	 * 명함 목록 조회(엑셀)
	 * 
	 * @param adbNcrd
	 * @return
	 * @throws Exception
	 */
	public List<AdbNcrd> selectAdbNcrdListExcel(AdbNcrd adbNcrd) throws Exception;
}
