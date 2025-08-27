package egovframework.com.sppartners.efd.service;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.sql.Timestamp;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map.Entry;

import javax.annotation.Resource;

import org.apache.commons.codec.binary.Base64;
import org.springframework.stereotype.Component;
import org.springframework.web.multipart.MultipartFile;

import egovframework.com.cmm.EgovWebUtil;
import egovframework.com.cmm.service.EgovProperties;
import egovframework.com.cmm.service.FileVO;
import egovframework.rte.fdl.idgnr.EgovIdGnrService;

/**
 * 한글API 처리에 대한 component 클래스를 정의한다.
 * 
 * @author 임종호
 * @since 2016. 7. 7.
 * @version 1.0
 * @see
 * <pre>
 * << 개정이력(Modification Information) >>
 *
 *   수정일      수정자           수정내용
 *  -------    --------    ---------------------------
 * 2016. 7. 7.  임종호         최초 생성
 *
 * </pre>
 */

@Component("HwpFileMngUtil")
public class HwpFileMngUtil {
	
	@Resource(name = "egovFileIdGnrService")
	private EgovIdGnrService idgenService;
	
	@Resource(name = "portalFileIdGnrService")
	private EgovIdGnrService idgenServicePortal;
	
	/**
	 * 한글문서 데이터에 대한 정보를 취득한다.
	 * @param hwpData
	 * @param KeyStr
	 * @param fileKeyParam
	 * @param atchFileId
	 * @param storePath
	 * @param fileName
	 * @return
	 * @throws Exception
	 */
	public FileVO parseHwpFileInf(String hwpData, String KeyStr, int fileKeyParam, String atchFileId, String storePath, String fileName) throws Exception {
		int fileKey = fileKeyParam;

		String storePathString = "";
		String atchFileIdString = "";

		if ("".equals(storePath) || storePath == null) {
			//storePathString = EgovProperties.getProperty("Globals.fileStorePath");
			storePathString = EgovProperties.getProperty("Globals.fileStorePathApprovalHwp");
		} else {
			storePathString = EgovProperties.getProperty(storePath);
		}

		if ("".equals(atchFileId) || atchFileId == null) {
			//atchFileIdString = idgenService.getNextStringId();
			atchFileIdString = idgenServicePortal.getNextStringId();
		} else {
			atchFileIdString = atchFileId;
		}

		File saveFolder = new File(EgovWebUtil.filePathBlackList(storePathString));

		if (!saveFolder.exists() || saveFolder.isFile()) {
			saveFolder.mkdirs();
		}
		
		String filePath = "";
		FileVO fvo;

		String orginFileName = fileName;

		int index = orginFileName.lastIndexOf(".");
		String fileExt = orginFileName.substring(index + 1);
		String newName = KeyStr + getTimeStamp() + fileKey;
		long size = 0;

		if (!"".equals(orginFileName)) {
			filePath = storePathString + File.separator + newName;
			writeUploadedFile(hwpData, EgovWebUtil.filePathBlackList(filePath));	// 파일 저장
		}
			
		fvo = new FileVO();
		fvo.setFileExtsn(fileExt);
		fvo.setFileStreCours(storePathString);
		fvo.setFileMg(Long.toString(size));
		fvo.setOrignlFileNm(orginFileName);
		fvo.setStreFileNm(newName);
		fvo.setAtchFileId(atchFileIdString);
		fvo.setFileSn(String.valueOf(fileKey));

		return fvo;
	}
	
	protected void writeUploadedFile(String hwpData, String filePath) throws Exception { 
		Base64 decoder = new Base64();
		byte[] decodedBytes = decoder.decode(hwpData);
		
		FileOutputStream fos = new FileOutputStream(filePath);
		fos.write(decodedBytes);
		fos.close();
	}
	
	public String readUploadedFile(FileVO fvo) throws Exception {
		if( fvo != null ) {
			File uFile = new File(fvo.getFileStreCours(), fvo.getStreFileNm());
			long fSize = uFile.length();
			if (fSize > 0) {
				FileInputStream fis = new FileInputStream(uFile);
				byte[] readBuffer = new byte[fis.available()];
				while (fis.read(readBuffer) != -1) //
				{
				}
				fis.close();
				
				Base64 encoder = new Base64();
				String hwpSource = encoder.encodeToString(readBuffer);
				
				return hwpSource;
			}
		}
		return "fail";
	}
	
	/**
	 * 공통 컴포넌트 utl.fcc 패키지와 Dependency제거를 위해 내부 메서드로 추가 정의함
	 * 응용어플리케이션에서 고유값을 사용하기 위해 시스템에서17자리의TIMESTAMP값을 구하는 기능
	 *
	 * @param
	 * @return Timestamp 값
	 * @see
	 */
	private static String getTimeStamp() {

		String rtnStr = null;

		// 문자열로 변환하기 위한 패턴 설정(년도-월-일 시:분:초:초(자정이후 초))
		String pattern = "yyyyMMddhhmmssSSS";

		SimpleDateFormat sdfCurrent = new SimpleDateFormat(pattern, Locale.KOREA);
		Timestamp ts = new Timestamp(System.currentTimeMillis());

		rtnStr = sdfCurrent.format(ts.getTime());

		return rtnStr;
	}
}
