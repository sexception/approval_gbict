package egovframework.com.sppartners.org.user.service.impl;

import java.util.ArrayList;
import java.util.Date;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import javax.annotation.Resource;

import org.springframework.stereotype.Service;
import org.springframework.web.client.RestTemplate;
import org.springframework.web.context.request.RequestAttributes;
import org.springframework.web.context.request.RequestContextHolder;

import egovframework.com.cmm.LoginVO;
import egovframework.com.cmm.service.EgovProperties;
import egovframework.com.cmm.util.EgovUserDetailsHelper;
import egovframework.com.pohangTp.service.TbMainviewVO;
import egovframework.com.pohangTp.service.impl.TbMainviewDAO;
import egovframework.com.sppartners.efd.service.DraftingService;
import egovframework.com.sppartners.org.dept.service.DeptService;
import egovframework.com.sppartners.org.dept.vo.DeptMvmn;
import egovframework.com.sppartners.org.main.service.OrgService;
import egovframework.com.sppartners.org.main.vo.OrgCmmnCode;
import egovframework.com.sppartners.org.status.service.StatusService;
import egovframework.com.sppartners.org.status.vo.StatusVO;
import egovframework.com.sppartners.org.user.dao.OrgMsgDAO;
import egovframework.com.sppartners.org.user.dao.UserDAO;
import egovframework.com.sppartners.org.user.service.UserService;
import egovframework.com.sppartners.org.user.vo.OrgCts;
import egovframework.com.sppartners.org.user.vo.OrgPassword;
import egovframework.com.sppartners.org.user.vo.OrgTransfer;
import egovframework.com.sppartners.org.user.vo.User;
import egovframework.com.sppartners.org.user.vo.UserVO;
import egovframework.com.sppartners.workout.service.impl.WorkoutDAO;
import egovframework.com.utl.fcc.service.EgovDateFormat;
import egovframework.com.utl.sim.service.EgovFileScrty;
import egovframework.rte.fdl.idgnr.EgovIdGnrService;

@Service("userService")
public class UserServiceImpl implements UserService {

	@Resource(name = "userDAO")
	private UserDAO userDAO;

	@Resource(name = "egovUsrCnfrmIdGnrService")
	private EgovIdGnrService userIdGnrService;

	@Resource(name = "statusService")
	private StatusService statusService;

	@Resource(name = "orgService")
	private OrgService orgService;

	@Resource(name = "deptService")
	private DeptService deptService;

	@Resource(name = "tbMainviewDAO")
	private TbMainviewDAO tbMainviewDAO;

//	@Resource(name = "orgMsgDAO")
//	private OrgMsgDAO orgMsgDAO;

	@Resource(name = "draftingService")
	private DraftingService draftingService;

	@Resource(name="workoutDAO")
	private WorkoutDAO workoutDAO;

	/**
	 * 사용자 검색 조회.
	 */
	@Override
	public List<UserVO> selectList(String searchKeyword, String isDeleteUser)
			throws Exception {
		return setStatusUserList(userDAO
				.selectList(searchKeyword, isDeleteUser));
	}

	/**
	 * 부서별 사용자 조회.
	 */
	@Override
	public List<UserVO> selectListByDept(String orgnztId, String isDeleteUser)
			throws Exception {
		return setStatusUserList(userDAO.selectListByDept(orgnztId,
				isDeleteUser));
	}

	/**
	 * 로그인 아이디 중복 확인.
	 */
	@Override
	public boolean duplicateEmplyrId(String emplyrId) throws Exception {
		return userDAO.duplicateEmplyrId(emplyrId);
	}

	/**
	 * 사용자 등록.
	 */
	@Override
	public void insertUser(User user) throws Exception {
		String esntlId = userIdGnrService.getNextStringId();
		user.setEsntlId(esntlId);
		user.setCtsId(esntlId);

		/* 패스워드 암호화 */
		String password = user.getPassword();
		String emplyrId = user.getEmplyrId();
		String pass = EgovFileScrty.encryptPassword(password, emplyrId);
		user.setPassword(pass);

		/* 사용자 내부 메일 */
		String systemMail = user.getEmplyrId() + "@"
				+ EgovProperties.getProperty("webmail.domain");
		user.setSystemMail(systemMail);

		userDAO.insertUser(user);

		/* 메인화면 설정. */
		TbMainviewVO tbMainviewVO = new TbMainviewVO();
		tbMainviewVO.setEsntlId(esntlId);
		String author = user.getAuthor();
		// TODO : 임의 변경 (jnheo)
		tbMainviewVO.setViewIndex("0,0|0,2|1,1|1,5|2,3|2,4");
		tbMainviewVO.setViewHidden("0-0-0-0-0-0-1-1-1");
		tbMainviewVO.setLeftHidden("1-0-0-0-1-1-1-1-0");
		tbMainviewVO.setRightHidden("0-0-0");
//		if (author != null && !author.isEmpty() && author.equals("H")) {
//			tbMainviewVO.setViewIndex("0,0|0,2|0,6|1,3|1,1|1,7|2,4|2,5|2,8");
//			tbMainviewVO.setViewHidden("0-1-0-0-0-1-1-1-1");
//			tbMainviewVO.setLeftHidden("1-1-0-1-1-0-1-1-1");
//			tbMainviewVO.setRightHidden("1-1-1");
//		} else {
//			tbMainviewVO.setViewIndex("0,0|0,3|0,6|1,1|1,4|1,7|2,2|2,5|2,8");
//			tbMainviewVO.setViewHidden("0-0-0-0-0-0-0-0-0");
//			tbMainviewVO.setLeftHidden("0-0-0-0-0-0-0-0-0");
//			tbMainviewVO.setRightHidden("0-0-0");
//		}
		tbMainviewDAO.insertTbMainview(tbMainviewVO);

		/* 웹메일 사용자 추가. */
//		RestTemplate rt = new RestTemplate();
//		StringBuffer url = new StringBuffer();
//		url.append(EgovProperties.getProperty("webmail.add"));
//		url.append("?user_account=").append(user.getEmplyrId());
//		url.append("&email=").append(systemMail);
//		url.append("&pass=").append(password);
//		url.append("&name=").append(user.getUserNm());
//		url.append("&dept_code=").append(user.getOrgnztId());
//		url.append("&role_code=").append(user.getRspofcId());
//		rt.getForObject(url.toString(), String.class);

		/* 메신저 사용자 추가. */
//		UserVO userVO = userDAO.selectUser(esntlId);
//		userVO.setPassword(password);
//		orgMsgDAO.insertMsg(userVO);
	}

	/**
	 * 사용자 상세보기.
	 */
	@Override
	public UserVO selectUser(String esntlId) throws Exception {

		UserVO userVO = userDAO.selectUser(esntlId);

		// 일정구분코드를 map으로 담기.
		List<OrgCmmnCode> codeList = orgService.selectListByCodeId("COM030");
		Map<String, String> map = new HashMap<String, String>();
		for (OrgCmmnCode code : codeList) {
			map.put(code.getCode(), code.getCodeNm());
		}
		// 사용자 상태 값 넣기.
		List<StatusVO> statusList = statusService.selectStatusById(esntlId);
		String statusNm = "-";
		String status = "";

		if (statusList != null && statusList.size() > 0) {
			status = statusList.get(0).getSchdulSe();
			statusNm = map.get(status);
		}

		if (!userVO.getEsntlId().equals(userVO.getCtsId())) {
			status = "CTS";
			statusNm = "겸직";
		}

		if (userVO.getIsShow().equals("N")) {
			status = "HIDDEN";
			statusNm = "숨김";
		}

		String emplyrSttusCode = userVO.getEmplyrSttusCode();
		if (emplyrSttusCode.equals("D")) {
			status = "RETIRE";
			statusNm = "퇴직";
		}

		userVO.setStatusNm(statusNm);
		userVO.setStatus(status);

		return userVO;
	}

	/**
	 * 사용자 수정.
	 */
	@Override
	public String updateUser(User user) throws Exception {

		/* 부서 이동 */
		User beforUser = userDAO.selectUser(user.getEsntlId());
		if (!user.getOrgnztId().equals(beforUser.getOrgnztId())) {

			List<OrgCts> ctsList = userDAO.selectListCts(user.getEsntlId());
			for (OrgCts orgCts : ctsList) {
				if (orgCts.getOrgnztId().equals(user.getOrgnztId())) {
					return "겸직이 지정된 부서로 이동할 수 없습니다.";
				}
			}

			LoginVO loginVO = (LoginVO) EgovUserDetailsHelper.getAuthenticatedUser();

			DeptMvmn deptMvmn = new DeptMvmn();
			deptMvmn.setBeforeOrgnztId(beforUser.getOrgnztId());
			deptMvmn.setNowOrgnztId(user.getOrgnztId());
			deptMvmn.setEsntlId(user.getEsntlId());
			deptMvmn.setFrstRegisterId(loginVO.getUniqId());
			deptService.insertDeptMvmn(deptMvmn);
		}

		userDAO.updateUser(user);

		/* 겸직자 정보 수정 */
		List<OrgCts> ctsList = userDAO.selectListCts(user.getEsntlId());
		if (ctsList != null && ctsList.size() > 0) {
			for (OrgCts cts : ctsList) {
				User u = new User();
				u.setEsntlId(cts.getCtsEsntlId());
				u.setUserNm(user.getUserNm());
				u.setSystemMail(user.getSystemMail());
				u.setEmailAdres(user.getEmailAdres());
				u.setOffmTelno(user.getOffmTelno());
				u.setMbtlnum(user.getMbtlnum());
				u.setHouseAdres(user.getHouseAdres());
				u.setFileId(user.getFileId());
				u.setOffcsId(user.getOffcsId());
				u.setUnivNm(user.getUnivNm());
				u.setSe(user.getSe());
				u.setGrdtnDe(user.getGrdtnDe());
				u.setMajor(user.getMajor());
				u.setMinor(user.getMinor());
				u.setBrthdy(user.getBrthdy());
				u.setEncpn(user.getEncpn());
				u.setFxnum(user.getFxnum());
				userDAO.updateUser(u);
			}
		}

		/* 휴가 , 외근 부서장 값 변경 */
		/* 휴가 */
		
		/* 외근 - 추후에 사용한다면 소스를 계속 작업할것 (작업하다가 중단함 [휴가, 당직도 해야함 한다고 하면.]) */
		/*Workout workout = new Workout();
		workout.setEsntlId(user.getEsntlId());
		workoutDAO.updateWorkoutSanctner(workout);*/
		

		/* 메신저 */
		UserVO userVO = userDAO.selectUser(user.getEsntlId());
//		orgMsgDAO.updateMsg(userVO);

		/* 세션 */
		LoginVO loginUser = (LoginVO) RequestContextHolder.getRequestAttributes().getAttribute("loginVO", RequestAttributes.SCOPE_SESSION);
		if (loginUser.getUniqId().equals(user.getEsntlId())) {
			loginUser.setEmail(userVO.getEmailAdres());
			loginUser.setOfcpsId(userVO.getOfcpsId());
			loginUser.setOfcpsNm(userVO.getOfcpsNm());
			loginUser.setRspofcId(userVO.getRspofcId());
			loginUser.setRspofcNm(userVO.getRspofcNm());
			loginUser.setOrgnztId(userVO.getOrgnztId());
			loginUser.setOrgnztNm(userVO.getOrgnztNm());
			loginUser.setFileId(userVO.getFileId());
			loginUser.setOffcsId(userVO.getOffcsId());
			loginUser.setFxnum(userVO.getFxnum());
			RequestContextHolder.getRequestAttributes().setAttribute("loginVO", loginUser, RequestAttributes.SCOPE_SESSION);
		}

		LoginVO drafter = draftingService.selectDraftDate(user.getEsntlId()); // 기안자
																				// 부서정보
		if (drafter != null) {
			OrgTransfer orgTransfer = new OrgTransfer();

			orgTransfer.setTransferEsntlId(user.getEsntlId()); // 기안자
			orgTransfer.setOrgnztId(drafter.getOrgnztId()); // 기안자 부서 아이디
			orgTransfer.setRspofcId(drafter.getRspofcId()); // 기안자 권한 및 직책

			/* 문서공유 이력 조회 */
			int count = userDAO.selectfrmManagerChange(orgTransfer);

			if (count > 0) {
				/* 문서공유 이력이 있으면 이력들 삭제 */
				userDAO.deletefrmManagerChange(orgTransfer);
			}

			// 공유자를 전부 뺏을 경우 제거
			if (!"".equals(user.getTransferId()) && user.getTransferId() != null) {
				/* 문서공유 > 공유자들 등록 */
				String[] transferId = user.getTransferId().split(","); // 공유자 UID
				for (int i = 0; i < transferId.length; i++) {
					orgTransfer.setEsntlId(transferId[i]); // 기안자에게 문서를 받을 담당자
					userDAO.insertfrmManagerChange(orgTransfer);
				}
			}
		}
		
		return "";
	}

	/**
	 * 사용자 삭제.
	 */
	@Override
	public boolean deleteUser(String esntlId) throws Exception {
		return userDAO.deleteUser(esntlId);
	}

	/**
	 * 사용자 복구.
	 */
	@Override
	public boolean restoreUser(String esntlId) throws Exception {
		return userDAO.restoreUser(esntlId);
	}

	/**
	 * 겸직 목록 조회.
	 */
	@Override
	public List<OrgCts> selectListCts(String esntlId) throws Exception {
		return userDAO.selectListCts(esntlId);
	}

	/**
	 * 겸직 등록.
	 */
	@Override
	public void insertCts(OrgCts orgCts) throws Exception {
		User user = userDAO.selectUser(orgCts.getEsntlId());

		List<OrgCts> ctsDeleteList = userDAO.selectDeleteListCts(orgCts
				.getEsntlId());
		boolean restoreFlag = true;
		if (ctsDeleteList != null && ctsDeleteList.size() > 0) {
			/* 겸직 사용자 복구. */
			for (OrgCts cts : ctsDeleteList) {
				if (orgCts.getOrgnztId().equals(cts.getOrgnztId())
						&& orgCts.getRspofcId().equals(cts.getRspofcId())) {
					userDAO.restoreCts(cts);
					userDAO.restoreUser(cts.getCtsEsntlId());
					restoreFlag = false;
					break;
				}
			}
		}
		if (restoreFlag) {
			// 겸직 중복 등록 방지.
			List<OrgCts> orgCtsList = userDAO
					.selectListCts(orgCts.getEsntlId());
			boolean flag = true;
			for (OrgCts cts : orgCtsList) {
				if (orgCts.getOrgnztId().equals(cts.getOrgnztId())
						&& orgCts.getRspofcId().equals(cts.getRspofcId())) {
					flag = false;
					break;
				}
			}
			if (flag) {
				/* 겸직 사용자 신규 등록. */
				String ctsEsntlId = userIdGnrService.getNextStringId();
				String date = EgovDateFormat.formatDateTime(new Date());
				date = date.replaceAll(" ", "");
				user.setEmplyrId(date); // 로그인 아이디. 날짜로 넣음.
				user.setEsntlId(ctsEsntlId); // 고유 ID
				user.setRspofcId(orgCts.getRspofcId()); // 직책 아이디.
				user.setOrgnztId(orgCts.getOrgnztId()); // 부서 아이디.
				user.setCtsId(orgCts.getEsntlId()); // 겸직자 아이디.
				user.setAuthor("");
				userDAO.insertUser(user);

				orgCts.setCtsEsntlId(ctsEsntlId);
				userDAO.insertCts(orgCts);
			}
		}
	}

	/**
	 * 겸직 삭제.
	 */
	@Override
	public boolean deleteCts(OrgCts orgCts) throws Exception {
		userDAO.deleteUser(orgCts.getCtsEsntlId());
		return userDAO.deleteCts(orgCts);
	}

	/**
	 * 패스워드 변경
	 */
	@Override
	public boolean updatePassword(OrgPassword orgPassword) throws Exception {
		String password = orgPassword.getPassword();
		String emplyrId = orgPassword.getEmplyrId();
		String pass = EgovFileScrty.encryptPassword(password, emplyrId);
		System.out.printf(pass);
		orgPassword.setPassword(pass);
		orgPassword.setPasswordCnsr(password);
		userDAO.updatePassword(orgPassword);

		/* 웹메일 */
/*		RestTemplate rt = new RestTemplate();
		StringBuffer url = new StringBuffer();
		url.append(EgovProperties.getProperty("webmail.pass"));
		url.append("?user_account=").append(orgPassword.getEmplyrId());
		url.append("&new_pass=").append(password);
		rt.getForObject(url.toString(), String.class);*/

		/* 메신저 */
//		UserVO userVO = userDAO.selectUser(orgPassword.getEsntlId());
//		userVO.setPassword(password);
//		orgMsgDAO.updateMsgPassword(userVO);

		return true;
	}

	/**
	 * 사용자맵 조회.
	 */
	@Override
	public List<UserVO> selectUserMap() throws Exception {
		return setStatusUserList(userDAO.selectUserMap());
	}

	/**
	 * 조회된 사용자에게 상태값 넣기.
	 */
	private List<UserVO> setStatusUserList(List<UserVO> list) throws Exception {
		// 일정구분코드를 map으로 담기.
		List<OrgCmmnCode> codeList = orgService.selectListByCodeId("COM030");
		Map<String, String> map = new HashMap<String, String>();
		for (OrgCmmnCode code : codeList) {
			map.put(code.getCode(), code.getCodeNm());
		}
		// 사용자 상태 값 넣기.
		for (UserVO vo : list) {
			String esntlId = vo.getEsntlId();
			List<StatusVO> statusList = statusService.selectStatusById(esntlId);
			String statusNm = "-";
			String status = "";

			if (statusList != null && statusList.size() > 0) {
				status = statusList.get(0).getSchdulSe();
				statusNm = map.get(status);
			}

			if (!vo.getEsntlId().equals(vo.getCtsId())) {
				status = "CTS";
				statusNm = "겸직";
			}

			if (vo.getIsShow().equals("N")) {
				status = "HIDDEN";
				statusNm = "숨김";
			}

			String emplyrSttusCode = vo.getEmplyrSttusCode();
			if (emplyrSttusCode.equals("D")) {
				status = "RETIRE";
				statusNm = "퇴직";
			} else if (emplyrSttusCode.equals("L")) {
				status = "LEAVE";
				statusNm = "휴직";
			} else if (emplyrSttusCode.equals("S")) {
				status = "SICK";
				statusNm = "병가";
			}

			vo.setStatusNm(statusNm);
			vo.setStatus(status);
		}
		return list;
	}

	/**
	 * 문서 공유자 목록 조회.
	 */
	@Override
	public List<UserVO> transferList(String transferId) throws Exception {
		String[] transferList = transferId.split(",");

		List<String> esntlIdList = new ArrayList<String>();
		for (int i = 0, n = transferList.length; i < n; i++) {
			esntlIdList.add(transferList[i]);
		}

		return userDAO.transferList(esntlIdList);
	}

	/**
	 * 엑셀 다운로드.
	 */
	@Override
	public List<UserVO> selectListExcel() throws Exception {
		return userDAO.selectListExcel();
	}

	/**
	 * 사용자 중지.
	 */
	/*@Override
	public boolean suspendUser(String esntlId) throws Exception {
		return userDAO.suspendUser(esntlId);
	}*/

	/**
	 * 사용자 중지 복원.
	 */
	/*@Override
	public boolean approvalUser(String esntlId) throws Exception {
		return userDAO.approvalUser(esntlId);
	}*/

	/**
	 * 사용자 숨기기.
	 */
	@Override
	public boolean hiddenUser(String esntlId) throws Exception {
		return userDAO.hiddenUser(esntlId);
	}

	/**
	 * 사용자 보이기.
	 */
	@Override
	public boolean showUser(String esntlId) throws Exception {
		return userDAO.showUser(esntlId);
	}
}
