package egovframework.com.sppartners.workout.service.impl;

import java.util.List;

import javax.annotation.Resource;

import org.springframework.stereotype.Service;

import egovframework.com.cop.smt.sim.service.IndvdlSchdulManageVO;
import egovframework.com.cop.smt.sim.service.impl.IndvdlSchdulManageDao;
import egovframework.com.sppartners.workout.service.WorkoutService;
import egovframework.com.sppartners.workout.vo.Workout;
import egovframework.com.sppartners.workout.vo.WorkoutVO;
import egovframework.rte.fdl.idgnr.EgovIdGnrService;

@Service("workoutService")
public class WorkoutServiceImpl implements WorkoutService{
	@Resource(name="workoutDAO")
	private WorkoutDAO workoutDAO;
	
	@Resource(name = "workoutUserIdGnrService")
	private EgovIdGnrService workoutUserIdGnrService;
	
	@Resource(name = "workoutIdGnrService")
	private EgovIdGnrService workoutIdGnrService;
	
	@Resource(name="deptSchdulManageIdGnrService")
	private EgovIdGnrService idgenService;
	
	@Resource(name="indvdlSchdulManageDao")
	private IndvdlSchdulManageDao indvdlSchdulManageDao;

	/**
	 * 외근 등록
	 * 
	 * @param Workout
	 * @throws Exception
	 */
	@Override
	public void insertWorkoutManage(Workout workout) throws Exception {
		workout.setWorkoutId(workoutIdGnrService.getNextStringId());
		workout.setSanctnSttus("02");

		//외근 정보 등록
		workoutDAO.insertWorkoutManage(workout);
		
		//외근자 등록
		String[] joinUsers = workout.getWorkoutJoinUsers().split(",");
		String[] joinUsersOrg = workout.getOrgnztId().split(",");
		String[] carpools = workout.getWorkoutCarPoolYn().split(",");
		for(int i = 0 ; i < joinUsers.length; i++ ){
			
			for(int j = 0; j<carpools.length; j++){
				if(joinUsers[i].equals(carpools[j])){
					workout.setWorkoutCarPoolYn("Y");
					break;
				}
				else if (!joinUsers[i].equals(carpools[j])){
					workout.setWorkoutCarPoolYn("N");
				}
			}
			workout.setOrgnztId(joinUsersOrg[i]);
			workout.setEsntlId(joinUsers[i]);
			workout.setWorkoutUserId(workoutUserIdGnrService.getNextStringId());
			workoutDAO.insertWorkoutUser(workout);
		}
	}
	/**
	 * 외근 등록 목록 조회
	 * 
	 * @param WorkoutVO
	 * @return
	 * @throws Exception
	 */
	public List<WorkoutVO> selectWorkoutManageList(WorkoutVO workoutVO) throws Exception {
		return workoutDAO.selectWorkoutManageList(workoutVO);
	}
	/**
	 * 외근 승인 목록 조회
	 * 
	 * @param WorkoutVO
	 * @return
	 * @throws Exception
	 */
	public List<WorkoutVO> selectWorkoutConfmList(WorkoutVO workoutVO) throws Exception {
		return workoutDAO.selectWorkoutConfmList(workoutVO);
	}
	/**
	 * 외근 상세 조회
	 * 
	 * @param Workout
	 * @return
	 * @throws Exception
	 */
	@Override
	public List<Workout> selectWorkoutManage(Workout workout) throws Exception {
		return workoutDAO.selectWorkoutManage(workout);
	}
	/**
	 * 외근 삭제
	 * 
	 * @param Workout
	 * @throws Exception
	 */
	@Override
	public void deleteWorkoutManage(Workout workout) throws Exception {
		//일정 삭제
		IndvdlSchdulManageVO indvdlSchdulManageVO = new IndvdlSchdulManageVO();
		indvdlSchdulManageVO.setCnsulId(workout.getWorkoutId());
		indvdlSchdulManageDao.deleteCnsulIndvdlSchdulManage(indvdlSchdulManageVO);
		//외근정보 삭제
		workoutDAO.deleteWorkoutInfo(workout);
		//외근대상자 삭제
		workoutDAO.deleteWorkoutUser(workout);
	}
	/**
	 * 외근 승인
	 * 
	 * @param Workout
	 * @throws Exception
	 */
	@Override
	public void updateWorkoutConfm(Workout workout) throws Exception {
		workout.setSanctnSttus("03");
		int returnCnt = workoutDAO.userSttusCnt(workout);
		workout.setSanctnSttus("04");
		int confmCnt = workoutDAO.userSttusCnt(workout);
		List<Workout> TotCnt = workoutDAO.selectWorkoutManage(workout);
		int totCnt = TotCnt.size();
		if(totCnt-confmCnt <= 1 && returnCnt ==0){
			
			String schdulUserNm ="";
			List<Workout> insertSchdulWorkout = selectWorkoutManage(workout);
			for(int i=0; i<insertSchdulWorkout.size();i++){
				if(i==0){
					schdulUserNm = schdulUserNm +insertSchdulWorkout.get(i).getUserNm();
				}
				if(i>0){
					schdulUserNm = schdulUserNm + ", " +insertSchdulWorkout.get(i).getUserNm();
				}
			}
			
			// 외근가는 사람의 일정 등록(등록자 무시)
			for(int i=0; i<insertSchdulWorkout.size();i++){
				int otherUserNum = insertSchdulWorkout.size()-1;
				// 일정관리 추가
	            String sMakeId = idgenService.getNextStringId();
	            IndvdlSchdulManageVO indvdlSchdulManageVO = new IndvdlSchdulManageVO();
	            indvdlSchdulManageVO.setSchdulId(sMakeId);
	            indvdlSchdulManageVO.setSchdulSe("P");                              // 일정 구분
	            indvdlSchdulManageVO.setSchdulKindCode("3");                        // 공개범위(재단)
	            indvdlSchdulManageVO.setSchdulBgnde(workout.getWorkoutDay() + "" + workout.getWorkoutDayBgnde()+"00");   // 시작일
	            indvdlSchdulManageVO.setSchdulEndde(workout.getWorkoutDay() + "" + workout.getWorkoutDayEndde()+"00");   // 종료일
	            if(otherUserNum == 0){
	            	indvdlSchdulManageVO.setSchdulNm("[외근] "+insertSchdulWorkout.get(0).getUserNm()+ " " +workout.getWorkoutDayBgnde()+"시~"+workout.getWorkoutDayEndde()+"시");    // 제목
	            }
	            else if(otherUserNum > 0){
	            	indvdlSchdulManageVO.setSchdulNm("[외근] "+insertSchdulWorkout.get(0).getUserNm()+ " " +workout.getWorkoutDayBgnde()+"시~"+workout.getWorkoutDayEndde()+"시 " + "외"+otherUserNum+"명");    // 제목
	            }
	            indvdlSchdulManageVO.setSchdulCn("외근자 : "+schdulUserNm+"\r\n"+"예산명 : "+insertSchdulWorkout.get(0).getWorkoutBudget()+"\r\n"+"사유 : "+workout.getWorkoutDc());         // 내용
	            indvdlSchdulManageVO.setSchdulPlace("");                           // 장소
	            indvdlSchdulManageVO.setSchdulIpcrCode("C");                        // 중요도(하)
	            indvdlSchdulManageVO.setFrstRegisterId(insertSchdulWorkout.get(i).getEsntlId());            // 등록자
	            indvdlSchdulManageVO.setLastUpdusrId(insertSchdulWorkout.get(i).getEsntlId());            // 수정자
	            indvdlSchdulManageVO.setSchdulPlace(workout.getWorkoutLc());          //출장지
	            
	            indvdlSchdulManageVO.setCnsulId(workout.getWorkoutId());
	            
	            indvdlSchdulManageDao.insertIndvdlSchdulManage(indvdlSchdulManageVO);
			}
			
			workoutDAO.updateWorkoutConfm(workout);
		}
		workoutDAO.updateWorkoutUserConfm(workout);
	}
	
	/**
	 * 외근 반려
	 * 
	 * @param Workout
	 * @throws Exception
	 */
	@Override
	public void updateWorkoutReturn(Workout workout) throws Exception {
		workout.setSanctnSttus("03");
		workoutDAO.updateWorkoutConfm(workout);
		workoutDAO.updateWorkoutUserConfm(workout);		
	}
	
	/**
	 * 외근 통계 목록 조회
	 * 
	 * @param WorkoutVO
	 * @return
	 * @throws Exception
	 */
	@Override
	public List<WorkoutVO> selectWorkoutStatsList(WorkoutVO workoutVO) throws Exception{
		return workoutDAO.selectWorkoutStatsList(workoutVO);
	}
	/**
	 * 외근 수정
	 * 
	 * @param Workout
	 * @throws Exception
	 */
	public void updateWorkoutManage(Workout workout) throws Exception {
		workout.setSanctnSttus("02");

		//일정을 삭제
		IndvdlSchdulManageVO indvdlSchdulManageVO = new IndvdlSchdulManageVO();
		indvdlSchdulManageVO.setCnsulId(workout.getWorkoutId());
		indvdlSchdulManageDao.deleteCnsulIndvdlSchdulManage(indvdlSchdulManageVO);

		//외근정보 업데이트
		workoutDAO.updateWorkoutManage(workout);
		//외근대상자 삭제
		workoutDAO.deleteWorkoutUser(workout);
		//외근자 등록
		String[] joinUsers = workout.getWorkoutJoinUsers().split(",");
		String[] joinUsersOrg = workout.getOrgnztId().split(",");
		String[] carpools = workout.getWorkoutCarPoolYn().split(",");
		for(int i = 0 ; i < joinUsers.length; i++ ){
			
			for(int j = 0; j<carpools.length; j++){
				if(joinUsers[i].equals(carpools[j])){
					workout.setWorkoutCarPoolYn("Y");
					break;
				}
				else if (!joinUsers[i].equals(carpools[j])){
					workout.setWorkoutCarPoolYn("N");
				}
			}
			workout.setOrgnztId(joinUsersOrg[i]);
			workout.setEsntlId(joinUsers[i]);
			workout.setWorkoutUserId(workoutUserIdGnrService.getNextStringId());
			workoutDAO.insertWorkoutUser(workout);
		}
	}
	
	/**
	 * 외근 목록 총 갯수
	 * 
	 * @param WorkoutVO
	 * @return
	 * @throws Exception
	 */
	@Override
	public int selectWorkoutManageTotCnt(WorkoutVO workoutVO) throws Exception {
		return workoutDAO.selectWorkoutManageTotCnt(workoutVO);
	}

	/**
	 * 대상자 총 갯수
	 * 
	 * @param WorkoutVO
	 * @return
	 * @throws Exception
	 */
	@Override
	public int selectWorkoutTotCnt(Workout workout) throws Exception {
		return workoutDAO.selectWorkoutTotCnt(workout);
	}

	/**
	 * 외근 승인 목록 총 갯수
	 * 
	 * @param WorkoutVO
	 * @return
	 * @throws Exception
	 */
	@Override
	public int selectWorkoutConfmTotCnt(WorkoutVO workoutVO) throws Exception {
		return workoutDAO.selectWorkoutConfmTotCnt(workoutVO);
	}
	/**
	 * 외근 통계 목록 총 갯수
	 * 
	 * @param WorkoutVO
	 * @return
	 * @throws Exception
	 */
	@Override
	public int selectWorkoutStatsTotCnt(WorkoutVO workoutVO) throws Exception {
		return workoutDAO.selectWorkoutStatsTotCnt(workoutVO);
	}
	/**
	 * 팀장 및 부서장 (ID,NAME) / 팀장 및 부서장 대결자 (ID, NAME)
	 * @param VcatnCreatVO
	 * @return
	 */
	@Override
	public List<Workout> selectCheckList(Workout workout) throws Exception {
		return workoutDAO.selectCheckList(workout);
	}
	/**
	 * 외근 목록 총 갯수 (메인)
	 * 
	 * @param WorkoutVO
	 * @return
	 * @throws Exception
	 */
	@Override
	public int selectWorkoutConfmTotCntMain(WorkoutVO workoutVO) throws Exception {
		return workoutDAO.selectWorkoutConfmTotCntMain(workoutVO);
	}
	
	//------------------------------------------------
	/**
	 * 외근 승인 목록 조회
	 * 
	 * @param WorkoutVO
	 * @return
	 * @throws Exception
	 */
	public List<WorkoutVO> selectWorkoutMyConfmList(WorkoutVO workoutVO) throws Exception {
		return workoutDAO.selectWorkoutMyConfmList(workoutVO);
	}
	/**
	 * 외근 승인 목록 총 갯수
	 * 
	 * @param WorkoutVO
	 * @return
	 * @throws Exception
	 */
	@Override
	public int selectWorkoutMyConfmTotCnt(WorkoutVO workoutVO) throws Exception {
		return workoutDAO.selectWorkoutMyConfmTotCnt(workoutVO);
	}
}
