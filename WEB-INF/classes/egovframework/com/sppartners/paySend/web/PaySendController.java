package egovframework.com.sppartners.paySend.web;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.net.URL;
import java.text.DecimalFormat;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Date;
import java.util.List;

import javax.annotation.Resource;
import javax.servlet.http.HttpServletRequest;

import org.apache.commons.io.FileUtils;
import org.apache.commons.mail.DefaultAuthenticator;
import org.apache.commons.mail.EmailException;
import org.apache.commons.mail.HtmlEmail;
import org.apache.poi.hssf.usermodel.HSSFCell;
import org.apache.poi.hssf.usermodel.HSSFRow;
import org.apache.poi.hssf.usermodel.HSSFSheet;
import org.apache.poi.hssf.usermodel.HSSFWorkbook;
import org.apache.poi.ss.usermodel.Cell;
import org.apache.poi.ss.usermodel.DateUtil;
import org.apache.poi.ss.usermodel.FormulaEvaluator;
import org.apache.poi.xssf.usermodel.XSSFCell;
import org.apache.poi.xssf.usermodel.XSSFRow;
import org.apache.poi.xssf.usermodel.XSSFSheet;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import egovframework.com.cmm.EgovMessageSource;
import egovframework.com.cmm.LoginVO;
import egovframework.com.cmm.service.EgovProperties;
import egovframework.com.cmm.util.EgovUserDetailsHelper;
import egovframework.com.sppartners.paySend.service.PaySendService;
import egovframework.com.sppartners.paySend.vo.Excel;
import egovframework.com.sppartners.paySend.vo.PayEmplyVO;
import egovframework.com.sppartners.paySend.vo.PayInfoVO;
import egovframework.rte.fdl.property.EgovPropertyService;

@Controller
public class PaySendController {

	// 현재 날짜 사용하기 위한 객체 생성
	java.util.Calendar cal = java.util.Calendar.getInstance();

	/** EgovMessageSource */
	@Resource(name = "egovMessageSource")
	EgovMessageSource egovMessageSource;

	/** EgovPropertyService */
	@Resource(name = "propertiesService")
	protected EgovPropertyService propertiesService;

	@Resource(name = "paySendService")
	private PaySendService paySendService;

	/**
	 * 엑셀 파일 업로드 폼
	 * 
	 * @param Workout
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/paySend/Regist.do")
	public String paySendRegist(HttpServletRequest request, ModelMap model, @ModelAttribute("error") String error)
			throws Exception {
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if (isAuthenticated == false) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}

		if (!error.equals("")) {
			String message = "엑셀 업로드 중 오류가 발생했습니다.";
			model.addAttribute("error_message", message);
		}

		List<PayInfoVO> list = paySendService.selectPayInfo();

		model.addAttribute("list", list);

		return "egovframework/sppartners/paySend/paySendRegist";
	}

	/**
	 * 직원정보 등록폼
	 * 
	 * @param PayInfoVO
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/paySend/Emply.do")
	public String paySendView(HttpServletRequest request, ModelMap model) throws Exception {
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if (isAuthenticated == false) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}

		List<PayEmplyVO> list = paySendService.selectPayEmply();
		//
		model.addAttribute("list", list);

		return "egovframework/sppartners/paySend/paySendEmply";
	}

	/**
	 * 직원정보 등록
	 * 
	 * @param PayInfoVO
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/paySend/InsertEmply.do")
	public String paySendInsEmply(HttpServletRequest request, ModelMap model, @ModelAttribute PayEmplyVO payEmplyVO)
			throws Exception {
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if (isAuthenticated == false) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}

		paySendService.insPayEmply(payEmplyVO);

		return "redirect:/sppartners/paySend/Emply.do";
	}

	/**
	 * 엑셀 파일 업로드 폼
	 * 
	 * @param Workout
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/paySend/View.do")
	public String paySendView(HttpServletRequest request, ModelMap model, @ModelAttribute PayInfoVO payInfoVO)
			throws Exception {
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if (isAuthenticated == false) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}

		List<Excel> list = paySendService.selectDetailPayInfo(payInfoVO);

		model.addAttribute("list", list);

		return "egovframework/sppartners/paySend/paySendView";
	}

	/**
	 * 급여정보 직원 삭제
	 * 
	 * @param request
	 * @param model
	 * @param payEmplyVO
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/paySend/DelEmply.do", produces = "text/plain;charset=UTF-8")
	@ResponseBody
	public String paySendDelEmply(HttpServletRequest request, ModelMap model, @ModelAttribute PayEmplyVO payEmplyVO)
			throws Exception {
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if (isAuthenticated == false) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}

		paySendService.delPayEmply(payEmplyVO);

		return "success";
	}

	/**
	 * 급여정보 직원 수정
	 * 
	 * @param request
	 * @param model
	 * @param payEmplyVO
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/paySend/ModEmply.do", produces = "text/plain;charset=UTF-8")
	@ResponseBody
	public String paySendModEmply(HttpServletRequest request, ModelMap model, @ModelAttribute PayEmplyVO payEmplyVO)
			throws Exception {
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if (isAuthenticated == false) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}

		paySendService.modPayEmply(payEmplyVO);

		return "success";
	}

	/**
	 * 엑셀 업로드 예제
	 */
	@RequestMapping("/sppartners/paySend/read.do")
	public String excelRead(HttpServletRequest request, @RequestParam(value = "xlxsfile") MultipartFile xlxsFile,
			RedirectAttributes redirectAttr) throws Exception {

		String contentType = xlxsFile.getContentType();

		// 파일명 지정
		// 서버
		//String fileName = "D:\\uploads\\approval_saltanb_upload\\temp\\" + xlxsFile.getOriginalFilename();
		// 로컬
		String fileName = "C:\\egov3.8\\uploads\\editor" + xlxsFile.getOriginalFilename();

		// 파일 저장
		File file = new File(fileName);
		if (file.exists()) {
			file.delete();
		} else {
			try {
				FileUtils.writeByteArrayToFile(file, xlxsFile.getBytes());
			} catch (IOException e) {
				// TODO Auto-generated catch block
				return "forward:/sppartners/paySend/Regist.do?error=file";
			}
		}

		FileInputStream fis = null;
		List<Excel> list = null;
		if (!contentType.equals("application/vnd.ms-excel")) {
			// xls 파일이 아닌 것을 오픈한다.
			try {
				list = CustomerExcelReaderXlsx(fileName);
				// Exception e = new Exception();
				// throw e;
			} catch (Exception e) {
				// TODO: handle exception
				redirectAttr.addFlashAttribute("error", "error");
				list.clear();
			} finally {
				if (list.size() != 0) {
					paySendService.insertPayInfo(list);
				}
			}
		} else {
			// xls 파일을 오픈한다.
			try {
				list = CustomerExcelReaderXls(fileName);
				// Exception e = new Exception();
				// throw e;
			} catch (Exception e) {
				// TODO: handle exception
				redirectAttr.addFlashAttribute("error", "error");
				list.clear();
			} finally {
				if (list.size() != 0) {
					paySendService.insertPayInfo(list);
				}
			}
		}

		// 파일을 삭제한다.
		boolean result = file.delete();
		if (result) {
			System.out.println("업로드 된 파일 삭제 완료");
		}

		return "redirect:/sppartners/paySend/Regist.do";
	}

	public List<Excel> CustomerExcelReaderXlsx(String fileName) {

		List<Excel> list = new ArrayList<Excel>();

		FileInputStream fis = null;
		XSSFWorkbook workbook = null;

		try {
			fis = new FileInputStream(fileName);
			// HSSFWorkbook은 엑셀파일 전체 내용을 담고 있는 객체
			workbook = new XSSFWorkbook(fis);

			// 탐색에 사용할 Sheet, Row, Cell 객체
			XSSFSheet curSheet = null;
			XSSFRow curRow = null;
			XSSFCell curCell = null;
			Excel vo = null;

			// Sheet 탐색 for문
			FormulaEvaluator evaluator = workbook.getCreationHelper().createFormulaEvaluator();

			// for(int sheetIndex = 0 ; sheetIndex < workbook.getNumberOfSheets();
			// sheetIndex++) {
			for (int sheetIndex = 0; sheetIndex < 1; sheetIndex++) {
				// 현재 Sheet 반환
				curSheet = workbook.getSheetAt(sheetIndex);
				// row 탐색 for문
				for (int rowIndex = 3; rowIndex < curSheet.getPhysicalNumberOfRows(); rowIndex++) {
					// row 0은 헤더정보이기 때문에 무시
					// if(rowIndex != 0) {
					// 현재 row 반환
					curRow = curSheet.getRow(rowIndex);
					if (curRow != null) {
						String value;

						vo = new Excel();
						// row의 첫번째 cell값이 비어있지 않은 경우 만 cell탐색
						if (curRow.getCell(0).getRawValue() != null && !isMerged(curSheet, rowIndex, 0)) {
							// if(curRow.getCell(0) != null ||
							// !"".equals(curRow.getCell(0).getStringCellValue())) {
							// cell 탐색 for 문
							for (int cellIndex = 0; cellIndex < curRow.getPhysicalNumberOfCells(); cellIndex++) {
								// for(int cellIndex=0;cellIndex<curRow.getLastCellNum(); cellIndex++) {
								curCell = curRow.getCell(cellIndex);
								if (curCell != null) {
									value = "";
									switch (evaluator.evaluateInCell(curCell).getCellType()) {
									case Cell.CELL_TYPE_FORMULA:
										value = curCell.getCellFormula();
										break;
									case Cell.CELL_TYPE_NUMERIC:
										// value = curCell.getNumericCellValue()+"";
										if (DateUtil.isCellDateFormatted(curCell)) {
											Date date = curCell.getDateCellValue();
											value = new SimpleDateFormat("yy.MM.dd").format(date);
										} else {
											value = (int) curCell.getNumericCellValue() + "";
										}
										break;
									case Cell.CELL_TYPE_STRING:
										value = curCell.getStringCellValue() + "";
										break;
									case Cell.CELL_TYPE_BLANK:
										value = curCell.getBooleanCellValue() + "";
										break;
									case Cell.CELL_TYPE_ERROR:
										value = curCell.getErrorCellValue() + "";
										break;
									default:
										value = new String();
										break;
									}

									if (value.equals("false")) {
										value = "0";
									}

									switch (cellIndex) {
										case 1: // 인적사항 이름
											vo.setName(value);
											break;
										case 2: // 인적사항 사원번호
											vo.setEmplyId(value);
											break;
										case 3: // 인적사항 부서
											vo.setTeamNm(value);
											break;
										case 4: // 인적사항 직급
											vo.setPosition(value);
											break;
										case 5: // 지급항목 기본급
											vo.setBasePay(value);
											break;
										case 6: // 지급항목 주휴수당
											vo.setHolidayPay(value);
											break;
										case 7: // 지급항목 연장근로수당
											vo.setExtendedPay(value);
											break;
										case 8: // 지급항목 연차수당
											vo.setAnnualAllowance(value);
											break;
										case 9: // 지급항목 상여금
											vo.setBonus(value);
											break;
										case 10: // 지급항목 파견수당
											vo.setDispatchPay(value);
											break;
										case 11: // 지급항목 기타수당
											vo.setOtherAllowance(value);
											break;
										case 12: // 지급항목 -
											break;
										case 13: // 지급항목 -
											break;
										case 14: // 지급항목 -
											break;
										case 15: // 지급항목 지급합계
											vo.setTotal(value);
											break;
										case 16: // 공제항목 갑근세
											vo.setIncomeTax(value);
											break;
										case 17: // 공제항목 주민세
											vo.setResidenceTax(value);
											break;
										case 18: // 공제항목 국민연금
											vo.setNationalPension(value);
											break;
										case 19: // 공제항목 건강보험
											vo.setHealthInsurance(value);
											break;
										case 20: // 공제항목 노인장기요양
											vo.setLongRecuperation(value);
											break;
										case 21: // 공제항목 고용보험
											vo.setUnemploymentInsurance(value);
											break;
										case 22: // 공제항목 갑근세 환급
											vo.setIncomeRefund(value);
											break;
										case 23: // 공제항목 주민세 환급
											vo.setResidentRefund(value);
											break;
										case 24: // 공제항목 기타공제
											vo.setOtherDeductions(value);
											break;
										case 25: // 공제항목 -
											break;
										case 26: // 공제항목 공제합계
											vo.setDeductionTotal(value);
											break;
										case 27: // 차인지급액
											vo.setAllowanceTotal(value);
											break;
									}
								}
							}
							// cell 탐색 이후 vo 추가
							list.add(vo);
						}
					}
				}
			}

		} catch (FileNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} catch (IOException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} finally {
			try {
				// 사용한 자원은 finally에서 해제
				// if( workbook!= null) workbook.close();
				if (fis != null)
					fis.close();

			} catch (IOException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
		}
		return list;
	}

	public List<Excel> CustomerExcelReaderXls(String fileName) {

		List<Excel> list = new ArrayList<Excel>();

		FileInputStream fis = null;
		HSSFWorkbook workbook = null;

		try {
			fis = new FileInputStream(fileName);
			// HSSFWorkbook은 엑셀파일 전체 내용을 담고 있는 객체
			workbook = new HSSFWorkbook(fis);

			// 탐색에 사용할 Sheet, Row, Cell 객체
			HSSFSheet curSheet = null;
			HSSFRow curRow = null;
			HSSFCell curCell = null;
			Excel vo = null;

			// Sheet 탐색 for문xssfcell merge cell
			FormulaEvaluator evaluator = workbook.getCreationHelper().createFormulaEvaluator();

			// for(int sheetIndex = 0 ; sheetIndex < workbook.getNumberOfSheets();
			// sheetIndex++) {
			for (int sheetIndex = 0; sheetIndex < 1; sheetIndex++) {
				// 현재 Sheet 반환
				curSheet = workbook.getSheetAt(sheetIndex);
				// row 탐색 for문
				for (int rowIndex = 6; rowIndex < curSheet.getPhysicalNumberOfRows(); rowIndex++) {
					// row 0은 헤더정보이기 때문에 무시
					// if(rowIndex != 0) {
					// 현재 row 반환
					curRow = curSheet.getRow(rowIndex);
					if (curRow != null) {
						String value;

						vo = new Excel();

						// row의 첫번째 cell값이 비어있지 않은 경우 만 cell탐색
						if (curRow.getCell(0) != null && !isMerged(curSheet, rowIndex, 0)) {
							// cell 탐색 for 문
							for (int cellIndex = 0; cellIndex < curRow.getPhysicalNumberOfCells(); cellIndex++) {
								// for(int cellIndex=0;cellIndex<curRow.getLastCellNum(); cellIndex++) {
								curCell = curRow.getCell(cellIndex);
								if (curCell != null) {
									value = "";
									switch (evaluator.evaluateInCell(curCell).getCellType()) {
									case Cell.CELL_TYPE_FORMULA:
										value = curCell.getCellFormula();
										break;
									case Cell.CELL_TYPE_NUMERIC:
										// value = curCell.getNumericCellValue()+"";
										if (DateUtil.isCellDateFormatted(curCell)) {
											Date date = curCell.getDateCellValue();
											value = new SimpleDateFormat("yy.MM.dd").format(date);
										} else {
											value = (int) curCell.getNumericCellValue() + "";
										}
										break;
									case Cell.CELL_TYPE_STRING:
										value = curCell.getStringCellValue() + "";
										break;
									case Cell.CELL_TYPE_BLANK:
										value = curCell.getBooleanCellValue() + "";
										break;
									case Cell.CELL_TYPE_ERROR:
										value = curCell.getErrorCellValue() + "";
										break;
									default:
										value = new String();
										break;
									}

									if (value.equals("false")) {
										value = "";
									}

									if (!value.substring(1, 1).equals("합")) {
										switch (cellIndex) {
										case 1: // 인적사항 이름
											vo.setName(value);
											break;
										case 2: // 인적사항 사원번호
											vo.setEmplyId(value);
											break;
										case 3: // 인적사항 부서
											vo.setTeamNm(value);
											break;
										case 4: // 인적사항 직급
											vo.setPosition(value);
											break;
										case 5: // 지급항목 기본급
											vo.setBasePay(value);
											break;
										case 6: // 지급항목 주휴수당
											vo.setHolidayPay(value);
											break;
										case 7: // 지급항목 연장근로수당
											vo.setExtendedPay(value);
											break;
										case 8: // 지급항목 연차수당
											vo.setAnnualAllowance(value);
											break;
										case 9: // 지급항목 상여금
											vo.setBonus(value);
											break;
										case 10: // 지급항목 파견수당
											vo.setDispatchPay(value);
											break;
										case 11: // 지급항목 기타수당
											vo.setOtherAllowance(value);
											break;
										case 12: // 지급항목 -
											break;
										case 13: // 지급항목 -
											break;
										case 14: // 지급항목 -
											break;
										case 15: // 지급항목 지급합계
											vo.setTotal(value);
											break;
										case 16: // 공제항목 갑근세
											vo.setIncomeTax(value);
											break;
										case 17: // 공제항목 주민세
											vo.setResidenceTax(value);
											break;
										case 18: // 공제항목 국민연금
											vo.setNationalPension(value);
											break;
										case 19: // 공제항목 건강보험
											vo.setHealthInsurance(value);
											break;
										case 20: // 공제항목 노인장기요양
											vo.setLongRecuperation(value);
											break;
										case 21: // 공제항목 고용보험
											vo.setUnemploymentInsurance(value);
											break;
										case 22: // 공제항목 갑근세 환급
											vo.setIncomeRefund(value);
											break;
										case 23: // 공제항목 주민세 환급
											vo.setResidentRefund(value);
											break;
										case 24: // 공제항목 기타공제
											vo.setOtherDeductions(value);
											break;
										case 25: // 공제항목 -
											break;
										case 26: // 공제항목 공제합계
											vo.setDeductionTotal(value);
											break;
										case 27: // 차인지급액
											vo.setAllowanceTotal(value);
											break;
										}
									}
								}
							}
							// cell 탐색 이후 vo 추가
							list.add(vo);
						}
					}
				}
			}

		} catch (FileNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} catch (IOException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		} finally {
			try {
				// 사용한 자원은 finally에서 해제
				// if( workbook!= null) workbook.close();
				if (fis != null)
					fis.close();
			} catch (IOException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
		}

		return list;
	}

	/**
	 * 메일전송
	 * 
	 * @param request
	 * @param model
	 * @param payEmplyVO
	 * @return
	 * @throws Exception
	 */
	@RequestMapping(value = "/sppartners/paySend/SendMail.do", produces = "text/plain;charset=UTF-8")
	@ResponseBody
	public String paySendMail(HttpServletRequest request, ModelMap model, @RequestParam String checkValue)
			throws Exception {
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if (isAuthenticated == false) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}

		List<Excel> list = paySendService.selectPayEmplyInfo(checkValue);

		boolean result = true;

		for (int i = 0; i < list.size(); i++) {
			// 4. 임시 비밀번호를 이메일 발송한다.
			String hostName = EgovProperties.getProperty("smtp.hostName");
			String hostID = EgovProperties.getProperty("smtp.hostID");
			String hostPW = EgovProperties.getProperty("smtp.hostPW");
			int hostPort = Integer.parseInt(EgovProperties.getProperty("smtp.hostPort"));

			HtmlEmail email = new HtmlEmail();
			email.setHostName(hostName); // SMTP서버 설정
			email.setSSL(true);
			email.setTLS(false);
			// email.setAuthentication(hostID, hostPW); //메일인증
			// email.setAuthenticator(new DefaultAuthenticator(hostID + "@kn-it.kr",
			// hostPW));
			email.setAuthenticator(new DefaultAuthenticator(hostID, hostPW));
			email.setSmtpPort(hostPort); // 포트번호
			email.setDebug(false);

			try {
				email.addTo(list.get(i).getEmplyInfo().getEmail(), list.get(i).getName()); // 수신자 추가
			} catch (EmailException e) {
				e.printStackTrace();
				result = false;
			}
			try {
				// email.setFrom(hostID + "@hubizict.com", "휴비즈아이씨티"); // 보내는 사람
				email.setFrom(hostID + "@daum.net", "사단법인 경북ICT융합산업진흥협회"); // 보내는 사람
			} catch (EmailException e) {
				e.printStackTrace();
				result = false;
			}

			Date date = new Date();
			SimpleDateFormat sdate = new SimpleDateFormat("yyyy.MM");

			Calendar cal = Calendar.getInstance();
			SimpleDateFormat fdate = new SimpleDateFormat("yyyy.MM");
			//cal.add(cal.MONTH, -1);

			SimpleDateFormat subjectDate = new SimpleDateFormat("yyyy년 MM월");

			String subject = subjectDate.format(cal.getTime()).toString() + "분 급여명세서";
			email.setSubject(subject);

			// 삽입할 이미지와 그 Content Id를 설정합니다
			URL url = new URL(EgovProperties.getProperty("smtp.logo"));
//			URL url = new URL("http://app.iknit.co.kr/images/custom/logo.jpg");
			String cid = email.embed(url, "gbict logo");
			
//			URL url1 = new URL("http://app.iknit.co.kr/images/custom/stamp.png");
			URL url1 = new URL(EgovProperties.getProperty("smtp.stamp"));
			String cid1 = email.embed(url1, "gbict Stamp");
			
			String html = "<!DOCTYPE html>"
							+ "<html lang=\"en\" xmlns=\"http://www.w3.org/1999/xhtml\" xmlns:v=\"urn:schemas-microsoft-com:vml\" xmlns:o=\"urn:schemas-microsoft-com:office:office\" style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; margin: 0;\">"
								+ "<head>" 
									+ "<meta name=\"viewport\" content=\"width=device-width\" />"
									+ "<meta http-equiv=\"Content-Type\" content=\"text/html; charset=UTF-8\" />"
									// 타이틀
									+ "<title>" + subject + "</title>" 
									+ "<style type=\"text/css\">" 
										+ "img {" 
											+ "max-width: 100%;"
										+ "}" 
										+ "body {"
											+ "-webkit-font-smoothing: antialiased; -webkit-text-size-adjust: none; width: 100% !important; height: 100%; line-height: 1.6em;"
										+ "}" 
										+ "body {" 
											+ "background-color: #f6f6f6;" 
										+ "}"
										+ "@media only screen and (max-width: 640px) {" 
											+ "body {" 
												+ "padding: 0 !important;" 
											+ "}" 
											+ "h1 {"
												+ "font-weight: 800 !important; margin: 20px 0 5px !important;" 
											+ "}" 
											+ "h2 {"
												+ "font-weight: 800 !important; margin: 20px 0 5px !important;" 
											+ "}" 
											+ "h3 {"
												+ "font-weight: 800 !important; margin: 20px 0 5px !important;" 
											+ "}" 
											+ "h4 {"
												+ "font-weight: 800 !important; margin: 20px 0 5px !important;" 
											+ "}" 
											+ "h1 {"
												+ "font-size: 22px !important;" 
											+ "}" 
											+ "h2 {" 
												+ "font-size: 18px !important;" 
											+ "}" 
											+ "h3 {"
												+ "font-size: 16px !important;" 
											+ "}" 
											+ ".container {"
												+ "padding: 0 !important; width: 100% !important;" 
											+ "}" 
											+ ".content {" 
												+ "padding: 0 !important;"
											+ "}" 
											+ ".content-wrap {" 
												+ "padding: 10px !important;" 
											+ "}" 
											+ ".invoice {"
												+ "width: 100% !important;" 
											+ "}" 
										+ "}" 
									+ "</style>" 
								+ "</head>"
								+ "<body style=\"font-family: 'Helvetica Neue',Helvetica,Arial,sans-serif; box-sizing: border-box; font-size: 14px; -webkit-font-smoothing: antialiased; -webkit-text-size-adjust: none; width: 100% !important; height: 100%; line-height: 1.6em; background-color: #f6f6f6; margin: 0;\" bgcolor=\"#f6f6f6\">"
									+ "<table class=\"body-wrap\" style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; width: 100%; background-color: #f6f6f6; margin: 0;\" bgcolor=\"#f6f6f6\">"
										+ "<tr style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; margin: 0;\">"
											+ "<td style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; vertical-align: top; margin: 0;\" valign=\"top\"></td>"
											+ "<td class=\"container\" width=\"600\" style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; vertical-align: top; display: block !important; max-width: 600px !important; clear: both !important; margin: 0 auto;\" valign=\"top\">"
												+ "<div class=\"content\" style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; max-width: 600px; display: block; margin: 0 auto; padding: 20px;\">"
													+ "<table class=\"main\" width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; border-radius: 3px; background-color: #fff; margin: 0; border: 1px solid #e9e9e9;\" bgcolor=\"#fff\">"
														+ "<tr style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; margin: 0;\">"
															+ "<td class=\"content-wrap aligncenter\" style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; vertical-align: top; text-align: center; margin: 0; padding: 20px;\" align=\"center\" valign=\"top\">"
																+ "<table width=\"100%\" cellpadding=\"0\" cellspacing=\"0\" style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; margin: 0;\">"
																	+ "<tr style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; margin: 0;\">"
																		// 급여명세서 표기(제목)
																		+ "<td class=\"content-block\" style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; vertical-align: top; margin: 0; padding: 50px 0 20px;\" valign=\"top\">"
																			+ "<img src=\"cid:" + cid + "\">"
																			+ "<h1 class=\"aligncenter\" style=\"font-family: 'Helvetica Neue', Helvetica, Arial, 'Lucida Grande', sans-serif; box-sizing: border-box; font-size: 32px; color: #000; line-height: 1.2em; font-weight: 500; text-align: center; margin: 40px 0 0;\" align=\"center\">"
																			+ subject
																			+ "</h1>"
																		+ "</td>" 
																	+ "</tr>"
																	+ "<tr style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; margin: 0;\">"
																		+ "<td class=\"content-block aligncenter\" style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; vertical-align: top; text-align: center; margin: 0; padding: 0 0 20px;\" align=\"center\" valign=\"top\">"
																			+ "<table class=\"invoice\" style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; text-align: left; width: 80%; margin: 40px auto;\">"
																				+ "<tr style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; margin: 0;\">"
																					// 귀속년월 및 지급일 표현
																					+ "<td style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; vertical-align: top; margin: 0; padding: 5px 0;\" valign=\"top\">"
																						+ "귀속년월&nbsp;&nbsp;" + sdate.format(cal.getTime()).toString() + " / 지급일&nbsp;&nbsp;" + sdate.format(date).toString() + ".25"
																					+ "</td>" 
																				+ "</tr>"
																				+ "<tr style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; margin: 0;\">"
																					+ "<td style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; vertical-align: top; margin: 0; padding: 5px 0;\" valign=\"top\">"
																						+ "<table class=\"invoice-items\" cellpadding=\"0\" cellspacing=\"0\" style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; width: 100%; margin: 0;\">"
																							+ "<tr style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; margin: 0;\">"
																								// 기본급 시작
																								+ "<th style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; vertical-align: top; border-top-width: 1px; border-top-color: #eee; border-top-style: solid; margin: 0; padding: 5px 0;\" valign=\"top\">"
																									+ "기본급"
																								+ "</th>"
																								+ "<td class=\"alignright\" style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; vertical-align: top; text-align: right; border-top-width: 1px; border-top-color: #eee; border-top-style: solid; margin: 0; padding: 5px 10px;\" align=\"right\" valign=\"top\">"
																									// 기본급 금액
																									+ toNumFormat(Integer.parseInt(list.get(i).getBasePay())) + " 원"
																									// 기본급 금액
																								+ "</td>"
																								// 기본급 종료
																								// 갑근세 시작
																								+ "<th style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; vertical-align: top; border-top-width: 1px; border-top-color: #eee; border-top-style: solid; margin: 0; padding: 5px 0;\" valign=\"top\">"
																									+ "갑근세"
																								+ "</th>"
																								+ "<td class=\"alignright\" style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; vertical-align: top; text-align: right; border-top-width: 1px; border-top-color: #eee; border-top-style: solid; margin: 0; padding: 5px 0;\" align=\"right\" valign=\"top\">"
																									// 갑근세 금액
																									+ toNumFormat(Integer.parseInt(list.get(i).getIncomeTax())) + " 원"
																									// 갑근세 금액
																								+ "</td>"
																								// 갑근세 종료
																							+ "</tr>"
																							+ "<tr style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; margin: 0;\">"
																								// 주휴수당 시작
																								+ "<th style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; vertical-align: top; border-top-width: 1px; border-top-color: #eee; border-top-style: solid; margin: 0; padding: 5px 0;\" valign=\"top\">"
																									+ "주휴수당"
																								+ "</th>"
																								+ "<td class=\"alignright\" style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; vertical-align: top; text-align: right; border-top-width: 1px; border-top-color: #eee; border-top-style: solid; margin: 0; padding: 5px 10px;\" align=\"right\" valign=\"top\">"
																									// 주휴수당 금액
																									+ toNumFormat(Integer.parseInt(list.get(i).getHolidayPay())) + " 원"
																									// 주휴수당 금액
																								+ "</td>"
																								// 주휴수당 종료
																								// 주민세 시작
																								+ "<th style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; vertical-align: top; border-top-width: 1px; border-top-color: #eee; border-top-style: solid; margin: 0; padding: 5px 0;\" valign=\"top\">"
																									+ "주민세"
																								+ "</th>"
																								+ "<td class=\"alignright\" style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; vertical-align: top; text-align: right; border-top-width: 1px; border-top-color: #eee; border-top-style: solid; margin: 0; padding: 5px 0;\" align=\"right\" valign=\"top\">"
																									// 주민세 금액
																									+ toNumFormat(Integer.parseInt(list.get(i).getResidenceTax())) + " 원"
																									// 주민세 금액
																								+ "</td>"
																								// 주민세 종료
																							+ "</tr>"
																							+ "<tr style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; margin: 0;\">"
																								// 연장근로수당 시작
																								+ "<th style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; vertical-align: top; border-top-width: 1px; border-top-color: #eee; border-top-style: solid; margin: 0; padding: 5px 0;\" valign=\"top\">"
																									+ "연장근로수당"
																								+ "</th>"
																								+ "<td class=\"alignright\" style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; vertical-align: top; text-align: right; border-top-width: 1px; border-top-color: #eee; border-top-style: solid; margin: 0; padding: 5px 10px;\" align=\"right\" valign=\"top\">"
																									+ toNumFormat(Integer.parseInt(list.get(i).getExtendedPay())) + " 원" 
																								+ "</td>"
																								// 연장근로수당 종료
																								// 갑근, 주민세 환급 시작
																								+ "<th style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; vertical-align: top; border-top-width: 1px; border-top-color: #eee; border-top-style: solid; margin: 0; padding: 5px 0;\" valign=\"top\">"
																									+ "갑근, 주민세 환급"
																								+ "</th>"
																								+ "<td class=\"alignright\" style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; vertical-align: top; text-align: right; border-top-width: 1px; border-top-color: #eee; border-top-style: solid; margin: 0; padding: 5px 0;\" align=\"right\" valign=\"top\">"
																									// 갑근, 주민세 환급 금액
																									+ toNumFormat(Integer.parseInt(list.get(i).getIncomeRefund()) + Integer.parseInt(list.get(i).getResidentRefund())) + " 원"
																									// 갑근, 주민세 환급 금액
																								+ "</td>"
																								// 갑근, 주민세 환급 종료
																							+ "</tr>"
																							+ "<tr style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; margin: 0;\">"
																								// 연차수당 시작
																								+ "<th style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; vertical-align: top; border-top-width: 1px; border-top-color: #eee; border-top-style: solid; margin: 0; padding: 5px 0;\" valign=\"top\">"
																									+ "연차수당"
																								+ "</th>"
																								+ "<td class=\"alignright\" style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; vertical-align: top; text-align: right; border-top-width: 1px; border-top-color: #eee; border-top-style: solid; margin: 0; padding: 5px 10px;\" align=\"right\" valign=\"top\">"
																									// 연차수당 금액
																									+ toNumFormat(Integer.parseInt(list.get(i).getAnnualAllowance())) + " 원"
																									// 연차수당 금액
																								+ "</td>"
																								// 연차수당 종료
																								// 국민연금 시작
																								+ "<th style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; vertical-align: top; border-top-width: 1px; border-top-color: #eee; border-top-style: solid; margin: 0; padding: 5px 0;\" valign=\"top\">"
																									+ "국민연금"
																								+ "</th>"
																								+ "<td class=\"alignright\" style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; vertical-align: top; text-align: right; border-top-width: 1px; border-top-color: #eee; border-top-style: solid; margin: 0; padding: 5px 0;\" align=\"right\" valign=\"top\">"
																								// 국민연금 금액
																									+ toNumFormat(Integer.parseInt(list.get(i).getNationalPension())) + " 원"
																								// 국민연금 금액
																								+ "</td>"
																								// 국민연금 종료
																							+ "</tr>"
																							+ "<tr style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; margin: 0;\">"
																								// 상여금 시작
																								+ "<th style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; vertical-align: top; border-top-width: 1px; border-top-color: #eee; border-top-style: solid; margin: 0; padding: 5px 0;\" valign=\"top\">"
																									+ "상여금"
																								+ "</th>"
																								+ "<td class=\"alignright\" style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; vertical-align: top; text-align: right; border-top-width: 1px; border-top-color: #eee; border-top-style: solid; margin: 0; padding: 5px 10px;\" align=\"right\" valign=\"top\">"
																									// 상여금 금액
																									+ toNumFormat(Integer.parseInt(list.get(i).getBonus())) + " 원"
																									// 상여금 금액
																								+ "</td>"
																								// 상여금 종료
																								// 장기요양보험 시작
																								+ "<th style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; vertical-align: top; border-top-width: 1px; border-top-color: #eee; border-top-style: solid; margin: 0; padding: 5px 0;\" valign=\"top\">"
																									+ "장기요양보험"
																								+ "</th>"
																								+ "<td class=\"alignright\" style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; vertical-align: top; text-align: right; border-top-width: 1px; border-top-color: #eee; border-top-style: solid; margin: 0; padding: 5px 0;\" align=\"right\" valign=\"top\">"
																									// 장기요양보험 금액
																									+ toNumFormat(Integer.parseInt(list.get(i).getLongRecuperation())) + " 원"
																									// 장기요양보험 금액
																								+ "</td>"
																								// 장기요양보험 종료
																							+ "</tr>"
																							+ "<tr style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; margin: 0;\">"
																								// 식대 시작
																								+ "<th style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; vertical-align: top; border-top-width: 1px; border-top-color: #eee; border-top-style: solid; margin: 0; padding: 5px 0;\" valign=\"top\">"
																									+ "식대"
																								+ "</th>"
																								+ "<td class=\"alignright\" style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; vertical-align: top; text-align: right; border-top-width: 1px; border-top-color: #eee; border-top-style: solid; margin: 0; padding: 5px 10px;\" align=\"right\" valign=\"top\">"
																									// 식대 금액
																									+ toNumFormat(Integer.parseInt(list.get(i).getDispatchPay())) + " 원"
																									// 식대 금액
																								+ "</td>"
																								// 식대 종료
																								// 건강보험 시작
																								+ "<th style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; vertical-align: top; border-top-width: 1px; border-top-color: #eee; border-top-style: solid; margin: 0; padding: 5px 0;\" valign=\"top\">"
																									+ "건강보험"
																								+ "</th>"
																								+ "<td class=\"alignright\" style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; vertical-align: top; text-align: right; border-top-width: 1px; border-top-color: #eee; border-top-style: solid; margin: 0; padding: 5px 0;\" align=\"right\" valign=\"top\">"
																									// 건강보험 금액
																									+ toNumFormat(Integer.parseInt(list.get(i).getHealthInsurance())) + " 원"
																									// 건강보험 금액
																								+ "</td>"
																								// 건강보험 종료
																							+ "</tr>"
																							+ "<tr style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; margin: 0;\">"
																								// 기타수당 시작
																								+ "<th style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; vertical-align: top; border-top-width: 1px; border-top-color: #eee; border-top-style: solid; margin: 0; padding: 5px 0;\" valign=\"top\">"
																									+ "기타수당"
																								+ "</th>"
																								+ "<td class=\"alignright\" style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; vertical-align: top; text-align: right; border-top-width: 1px; border-top-color: #eee; border-top-style: solid; margin: 0; padding: 5px 10px;\" align=\"right\" valign=\"top\">"
																									// 기타수당 금액
																									+ toNumFormat(Integer.parseInt(list.get(i).getOtherAllowance())) + " 원"
																									// 기타수당 금액
																								+ "</td>"
																								// 기타수당 종료
																								// 고용보험 시작
																								+ "<th style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; vertical-align: top; border-top-width: 1px; border-top-color: #eee; border-top-style: solid; margin: 0; padding: 5px 0;\" valign=\"top\">"
																									+ "고용보험"
																								+ "</th>"
																								+ "<td class=\"alignright\" style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; vertical-align: top; text-align: right; border-top-width: 1px; border-top-color: #eee; border-top-style: solid; margin: 0; padding: 5px 0;\" align=\"right\" valign=\"top\">"
																									// 고용보험 금액
																									+ toNumFormat(Integer.parseInt(list.get(i).getUnemploymentInsurance())) + " 원"
																									// 고용보험 금액
																								+ "</td>"
																								// 고용보험 종료
																							+ "</tr>"
																							+ "<tr style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; margin: 0;\">"
																								+ "<th style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; vertical-align: top; border-top-width: 1px; border-top-color: #eee; border-top-style: solid; margin: 0; padding: 5px 0;\" valign=\"top\">"
																								+ "</th>"
																								+ "<td class=\"alignright\" style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; vertical-align: top; text-align: right; border-top-width: 1px; border-top-color: #eee; border-top-style: solid; margin: 0; padding: 5px 10px;\" align=\"right\" valign=\"top\">"
																								+ "</td>"
																								// 기타공제 시작
																								+ "<th style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; vertical-align: top; border-top-width: 1px; border-top-color: #eee; border-top-style: solid; margin: 0; padding: 5px 0;\" valign=\"top\">"
																									+ "기타공제"
																								+ "</th>"
																								+ "<td class=\"alignright\" style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; vertical-align: top; text-align: right; border-top-width: 1px; border-top-color: #eee; border-top-style: solid; margin: 0; padding: 5px 0;\" align=\"right\" valign=\"top\">"
																									// 기타공제 금액
																									+ toNumFormat(Integer.parseInt(list.get(i).getOtherDeductions())) + " 원"
																									// 기타공제 금액
																								+ "</td>"
																								// 기타공제 종료
																							+ "</tr>"
																							+ "<tr style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; margin: 0;\">"
																								// 총액 시작
																								+ "<th style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; vertical-align: top; border-top-width: 1px; border-top-color: #eee; border-top-style: solid; margin: 0; padding: 5px 0;\" valign=\"top\">"
																									+ "총액"
																								+ "</th>"
																								+ "<td class=\"alignright\" style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; vertical-align: top; text-align: right; border-top-width: 1px; border-top-color: #eee; border-top-style: solid; margin: 0; padding: 5px 10px;\" align=\"right\" valign=\"top\">"
																									// 총액 금액
																									+ toNumFormat(Integer.parseInt(list.get(i).getTotal())) + " 원"
																									// 총액 금액
																								+ "</td>"
																								// 총액 종료
																								// 공제금액 시작
																								+ "<th style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; vertical-align: top; border-top-width: 1px; border-top-color: #eee; border-top-style: solid; margin: 0; padding: 5px 0;\" valign=\"top\">"
																									+ "공제금액"
																								+ "</th>"
																								+ "<td class=\"alignright\" style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; vertical-align: top; text-align: right; border-top-width: 1px; border-top-color: #eee; border-top-style: solid; margin: 0; padding: 5px 0;\" align=\"right\" valign=\"top\">"
																									// 공제금액 금액
																									+ toNumFormat(Integer.parseInt(list.get(i).getDeductionTotal())) + " 원"
																									// 공제금액 금액
																								+ "</td>"
																								// 공제금액 종료
																							+ "</tr>"
																							+ "<tr style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; margin: 0;\">"
																								// 총지급액 시작
																								+ "<th colspan=\"4\" class=\"alignright\" style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; vertical-align: top; text-align: right; border-top-width: 1px; border-top-color: #eee; border-top-style: solid; margin: 0; padding: 5px 0\" align=\"right\" valign=\"top\">"
																									// 총지급액 금액
																									+ "총지급액 : " + toNumFormat(Integer.parseInt(list.get(i).getAllowanceTotal())) + " 원"
																									// 총지급액 금액
																								+ "</th>"
																								// 총지급액 종료
																							+ "</tr>" 
																						+ "</table>" 
																					+ "</td>" 
																				+ "</tr>" 
																			+ "</table>" 
																		+ "</td>" 
																	+ "</tr>"
																	// 직인
																	+ "<tr style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 40px; margin: 0;\">"
																		+ "<td class=\"content-block aligncenter\" style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-weight:600; font-size: 30px; vertical-align: top; text-align: center; margin: 0; padding: 0 0 20px;\" align=\"center\" valign=\"top\">"
																			+ "<div style=\"position:relative; padding:30px 0; background:url(cid:" + cid1 + ") 78% 50% no-repeat; background-size:contain;\">"
																				+ "사단법인 경북ICT융합산업진흥협회"
																			+ "</div>"
																		+ "</td>"
																	+ "</tr>"
																	// 직인
																+ "</table>" 
															+ "</td>"
														+ "</tr>" 
													+ "</table>"
													+ "<div class=\"footer\" style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; width: 100%; clear: both; color: #999; margin: 0; padding: 20px;\">"
														+ "<table width=\"100%\" style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; margin: 0;\">"
															+ "<tr style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; margin: 0;\">"
																+ "<td class=\"aligncenter content-block\" style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 12px; vertical-align: top; color: #999; text-align: center; margin: 0; padding: 0 0 20px;\" align=\"center\" valign=\"top\">Questions? Email "
																	+ "<a href=\"#!\" style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 12px; color: #999; text-decoration: underline; margin: 0;\">"
																		+ hostID + "@daum.net" 
																	+ "</a>" 
																+ "</td>" 
															+ "</tr>" 
														+ "</table>" 
													+ "</div>" 
												+ "</div>" 
											+ "</td>"
											+ "<td style=\"font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; box-sizing: border-box; font-size: 14px; vertical-align: top; margin: 0;\" valign=\"top\"></td>"
										+ "</tr>" 
									+ "</table>" 
								+ "</body>" 
							+ "</html>";
			// HTML 메세지를 설정합니다
			email.setHtmlMsg(html);
			try {
				email.send();
			} catch (EmailException e) {
				System.out.println(e.toString());
				e.printStackTrace();
				result = false;
			}
		}

		return String.valueOf(result);
	}

	/**
	 * 숫자에 천단위마다 콤마 넣기
	 * 
	 * @param int
	 * @return String
	 */
	public static String toNumFormat(int num) {
		DecimalFormat df = new DecimalFormat("#,###");
		return df.format(num);
	}

	@RequestMapping(value = "/sppartners/paySend/DelPayinfo.do", produces = "text/plain;charset=UTF-8")
	public String delPayInfo(HttpServletRequest request, ModelMap model, @ModelAttribute Excel excel) throws Exception {
		// 미인증 사용자에 대한 보안처리
		LoginVO user = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();
		Boolean isAuthenticated = false;
		if (user != null)
			isAuthenticated = user.isHomepageAdmin();
		if (isAuthenticated == false) {
			model.addAttribute("message", egovMessageSource.getMessage("fail.common.login"));
			return "egovframework/pohangTP/login";
		}

		paySendService.delPayInfo(excel);

		return "redirect:/sppartners/paySend/Regist.do";
	}

	private boolean isMerged(org.apache.poi.ss.usermodel.Sheet sheet, int rowIdx, int colIdx) {
		for (int i = 0; i < sheet.getNumMergedRegions(); ++i) {
			org.apache.poi.ss.util.CellRangeAddress range = sheet.getMergedRegion(i);
			String message = String.format("%d - %d - %d - %d", range.getFirstRow(), range.getLastRow(),
					range.getFirstColumn(), range.getLastColumn());
			System.out.println(message);
			if (rowIdx >= range.getFirstRow() && rowIdx <= range.getLastRow() && colIdx >= range.getFirstColumn()
					&& colIdx <= range.getLastColumn()) {
				return true;
			}
		}
		return false;
	}

}