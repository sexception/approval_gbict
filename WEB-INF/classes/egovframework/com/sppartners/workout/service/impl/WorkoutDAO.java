package egovframework.com.sppartners.workout.service.impl;

import java.util.List;

import org.springframework.stereotype.Repository;

import egovframework.com.cmm.service.impl.EgovComAbstractDAO;
import egovframework.com.sppartners.workout.vo.Workout;
import egovframework.com.sppartners.workout.vo.WorkoutVO;

@Repository("workoutDAO")
public class WorkoutDAO extends EgovComAbstractDAO {

	//외근정보 등록
	public void insertWorkoutManage(Workout workout) throws Exception {
		insert("workoutDAO.insertWorkoutManage", workout);
	}
	//외근자 등록
	public void insertWorkoutUser(Workout workout)  throws Exception {
		insert("workoutDAO.insertWorkoutUser", workout);
	}
	/**
	 * 외근 승인 목록 조회
	 * 
	 * @param WorkoutVO
	 * @return
	 * @throws Exception
	 */
	public List<WorkoutVO> selectWorkoutConfmList(WorkoutVO workoutVO) throws Exception {
		return (List<WorkoutVO>) list("workoutDAO.selectWorkoutConfmList", workoutVO);
	}
	/**
	 * 외근 등록 목록 조회
	 * 
	 * @param WorkoutVO
	 * @return
	 * @throws Exception   workoutDAO.selectWorkoutStatsList
	 */
	public List<WorkoutVO> selectWorkoutManageList(WorkoutVO workoutVO) throws Exception {
		return (List<WorkoutVO>) list("workoutDAO.selectWorkoutManageList", workoutVO);
	}
	/**
	 * 외근 통계 목록 조회
	 * 
	 * @param WorkoutVO
	 * @return
	 * @throws Exception   
	 */
	public List<WorkoutVO> selectWorkoutStatsList(WorkoutVO workoutVO) throws Exception {
		return (List<WorkoutVO>) list("workoutDAO.selectWorkoutStatsList", workoutVO);
	}
	/**
	 * 외근 상세 조회
	 * 
	 * @param Workout
	 * @return
	 * @throws Exception
	 */
	public List<Workout> selectWorkoutManage(Workout workout) throws Exception {
		return (List<Workout>) list("workoutDAO.selectWorkoutManage", workout);
	}
	
	/**
	 * 외근 정보 삭제
	 * 
	 * @param Workout
	 * @throws Exception
	 */
	public void deleteWorkoutInfo(Workout workout) throws Exception {
		delete("workoutDAO.deleteWorkoutInfo", workout);
	}
	/**
	 * 외근 대상자 삭제
	 * 
	 * @param Workout
	 * @throws Exception
	 */
	public void deleteWorkoutUser(Workout workout) throws Exception {
		delete("workoutDAO.deleteWorkoutUser", workout);		
	}
	/**
	 * 외근 대상자 승인
	 * 
	 * @param Workout
	 * @throws Exception
	 */
	public void updateWorkoutUserConfm(Workout workout) throws Exception {
		update("workoutDAO.updateWorkoutUserConfm", workout);
	}
	/**
	 * 외근 승인
	 * 
	 * @param Workout
	 * @throws Exception
	 */
	public void updateWorkoutConfm(Workout workout) throws Exception {
		update("workoutDAO.updateWorkoutConfm", workout);
	}
	/**
	 * 외근 결재상태에 대한 외근자수
	 * 
	 * @param Workout
	 * @throws Exception
	 */
	public int userSttusCnt(Workout workout) throws Exception {
		return (int)select("workoutDAO.userSttusCnt", workout);
	}
	/**
	 * 외근 수정
	 * 
	 * @param Workout
	 * @throws Exception
	 */
	public void updateWorkoutManage(Workout workout) throws Exception {
		update("workoutDAO.updateWorkoutManage", workout);
	}
	/**
	 * 외근 목록 총 갯수
	 * 
	 * @param WorkoutVO
	 * @return
	 * @throws Exception
	 */
	public int selectWorkoutManageTotCnt(WorkoutVO workoutVO) throws Exception{
		return (int)select("workoutDAO.selectWorkoutManageTotCnt", workoutVO);
	}

	/**
	 * 대상자 총 갯수
	 * 
	 * @param Workout
	 * @return
	 * @throws Exception
	 */
	public int selectWorkoutTotCnt(Workout workout) throws Exception{
		return (int)select("workoutDAO.selectWorkoutTotCnt", workout);
	}

	/**
	 * 외근 승인 목록 총 갯수
	 * 
	 * @param WorkoutVO
	 * @return
	 * @throws Exception
	 */
	public int selectWorkoutConfmTotCnt(WorkoutVO workoutVO) throws Exception{
		return (int)select("workoutDAO.selectWorkoutConfmTotCnt", workoutVO);
	}
	/**
	 * 외근 통계 목록 총 갯수
	 * 
	 * @param WorkoutVO
	 * @return
	 * @throws Exception
	 */
	public int selectWorkoutStatsTotCnt(WorkoutVO workoutVO) throws Exception{
		return (int)select("workoutDAO.selectWorkoutStatsTotCnt", workoutVO);
	}
	/**
	 * 팀장 및 부서장 (ID,NAME) / 팀장 및 부서장 대결자 (ID, NAME)
	 * @param VcatnCreatVO
	 * @return
	 */
	@SuppressWarnings("unchecked")
	public List<Workout> selectCheckList(Workout workout) throws Exception {
		return (List<Workout>) list("workoutDAO.selectCheckList", workout);
	}

	/**
	 * 외근 목록 갯수 (메인)
	 * 
	 * @param WorkoutVO
	 * @return
	 * @throws Exception
	 */
	public int selectWorkoutConfmTotCntMain(WorkoutVO workoutVO) throws Exception{
		return (int)select("workoutDAO.selectWorkoutConfmTotCnt", workoutVO);
	}
	
	//-----------------------------------------
	/**
	 * 외근 승인 목록 조회
	 * 
	 * @param WorkoutVO
	 * @return
	 * @throws Exception
	 */
	public List<WorkoutVO> selectWorkoutMyConfmList(WorkoutVO workoutVO) throws Exception {
		return (List<WorkoutVO>) list("workoutDAO.selectWorkoutMyConfmList", workoutVO);
	}
	/**
	 * 외근 승인 목록 총 갯수
	 * 
	 * @param WorkoutVO
	 * @return
	 * @throws Exception
	 */
	public int selectWorkoutMyConfmTotCnt(WorkoutVO workoutVO) throws Exception{
		return (int)select("workoutDAO.selectWorkoutMyConfmTotCnt", workoutVO);
	}

	/**
	 * 부서이동 시 부서장 결재 변경
	 * 
	 * @param Workout
	 * @throws Exception
	 */
	public void updateWorkoutSanctner(Workout workout) throws Exception {
		update("workoutDAO.updateWorkoutSanctner", workout);
	}
}
