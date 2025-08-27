package egovframework.com.sppartners.vcatn.service;

import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;
import java.util.List;

import javax.annotation.Resource;

import org.springframework.stereotype.Service;

import egovframework.com.sppartners.adb.dao.AdbUserDAO;
import egovframework.com.sppartners.adb.vo.AdbUserVO;
import egovframework.com.sppartners.vcatn.dao.VcatnCreatDAO;
import egovframework.com.sppartners.vcatn.vo.VcatnCreat;
import egovframework.com.sppartners.vcatn.vo.VcatnCreatVO;
import egovframework.rte.fdl.cmmn.EgovAbstractServiceImpl;

@Service("vcatnCreatScheduling")
public class VcatnCreatScheduling extends EgovAbstractServiceImpl {

	@Resource(name = "vcatnCreatService")
	private VcatnCreatService vcatnCreatService;
	
	@Resource(name = "vcatnCreatDAO")
	private VcatnCreatDAO vcatnCreatDAO;

	@Resource(name = "adbUserDAO")
	private AdbUserDAO adbUserDAO;

	public void main() throws Exception {
		List<AdbUserVO> userList = adbUserDAO.selectAdbUserListAll();
		String encpn = "";
		for (AdbUserVO user : userList) {
			if( user.getEncpn() != null && !user.getEncpn().equals("")) {
				encpn = user.getEncpn();
				Calendar c = Calendar.getInstance();
				c.setTime(new Date());
				
				/* 1월 1일 한 번 생성. */
				if (checkVcatn(encpn)) {
					VcatnCreat vcatnCreat = new VcatnCreat();
					vcatnCreat.setVcatnCreatDaycnt("15");
					vcatnCreat.setCreatYear(String.valueOf(c.get(Calendar.YEAR)));
					vcatnCreat.setVcatnCreatSe("REGULAR");
					vcatnCreat.setEsntlId(user.getEsntlId());
					vcatnCreatService.insertVcatnCreat(vcatnCreat);
					
					/* 2년마다 +1일 */
					if (checkVcatn2(encpn)) {
						vcatnCreat.setVcatnCreatDaycnt("1");
						vcatnCreatService.insertVcatnCreat(vcatnCreat);
					}
				}
				
				/* 신규 입사자들 휴가 생성. */
				VcatnCreatVO vcatnCreatVO = new VcatnCreatVO();
				vcatnCreatVO.setEsntlId(user.getEsntlId());
				
				int n = checkVcatn3(encpn);
				if (n > 0 && n < 12) {
					for (int i = 0; i < n; i++) {
						VcatnCreat vcatnCreat = new VcatnCreat();
						vcatnCreat.setVcatnCreatDaycnt("1");
						vcatnCreat.setCreatYear(String.valueOf(c.get(Calendar.YEAR)));
						vcatnCreat.setVcatnCreatSe("REGULAR");
						vcatnCreat.setEsntlId(user.getEsntlId());
						vcatnCreatService.insertVcatnCreat(vcatnCreat);
					}
				}
			}
		}
	}

	/**
	 * 1월 1일 휴가 생성 여부.
	 * 
	 * @param encpn
	 * @return
	 * @throws ParseException 
	 */
	private boolean checkVcatn(String encpn) throws ParseException {
		if (encpn == null) {
			return false;
		}

		SimpleDateFormat formatter = new SimpleDateFormat("yyyyMMdd");
		Date encpnDate;
		try {
			encpnDate = formatter.parse(encpn);
		} catch (ParseException e) {
			e.printStackTrace();
			return false;
		}

		Date todayDate = new Date();

		Calendar c = Calendar.getInstance();
		c.setTime(todayDate);
		int month = c.get(Calendar.MONTH) + 1;
		int day = c.get(Calendar.DAY_OF_MONTH);
		int todayYear = c.get(Calendar.YEAR);

		c.setTime(encpnDate);
		int encpnYear = c.get(Calendar.YEAR);

		int year = todayYear - encpnYear;
		if (year < 2) {
			return false;
		}

		if (month == 1 && day == 1) {
			return true;
		}
		return false;
	}

	/**
	 * 입사 후 2년 이상 마다 +1
	 * 
	 * @param encpn
	 * @return
	 * @throws ParseException 
	 */
	private boolean checkVcatn2(String encpn) throws ParseException {
		if (encpn == null) {
			return false;
		}

		SimpleDateFormat formatter = new SimpleDateFormat("yyyyMMdd");
		Date encpnDate;
		try {
			encpnDate = formatter.parse(encpn);
		} catch (ParseException e) {
			e.printStackTrace();
			return false;
		}
		Date todayDate = new Date();
		Calendar c = Calendar.getInstance();
		c.setTime(todayDate);
		int todayYear = c.get(Calendar.YEAR);

		c.setTime(encpnDate);
		int encpnYear = c.get(Calendar.YEAR);

		int year = todayYear - encpnYear;
		if (year > 3 && (year) % 2 == 0) {
			return true;
		}
		return false;
	}

	/**
	 * 신규 입사자들 휴가 생성
	 * 
	 * @param encpn
	 * @return
	 * @throws ParseException 
	 */
	private int checkVcatn3(String encpn) throws ParseException {
		if (encpn == null) {
			return 0;
		}

		SimpleDateFormat formatter = new SimpleDateFormat("yyyyMMdd");
		Date encpnDate;
		try {
			encpnDate = formatter.parse(encpn);
		} catch (ParseException e) {
			e.printStackTrace();
			return 0;
		}
		Date todayDate = new Date();
		try {
			todayDate = formatter.parse(formatter.format(todayDate));
		} catch (ParseException e) {
			e.printStackTrace();
			return 0;
		}

		Calendar c = Calendar.getInstance();
		c.setTime(encpnDate);

		int result = 0;
		for (int i = 1; i < 12; i++) {
			c.add(Calendar.MONTH, 1);
			if (c.getTime().getTime() == todayDate.getTime()) {
				if (i == 11) {
					result += 4;
				} else {
					result += 1;
				}
			}
		}
		return result;
	}
}
