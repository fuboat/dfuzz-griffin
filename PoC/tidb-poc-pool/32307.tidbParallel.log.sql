select  
  coalesce(case when (1=1) then subq_0.c0 else subq_0.c0 end
      ,
    subq_1.c0) as c0, 
  subq_0.c0 as c1, 
  subq_0.c0 as c2, 
  67 as c3
from 
  (select  
          ref_0.student_id3 as c0
        from 
          students as ref_0
        where (select ttt from students3)
             is NULL) as subq_0
    right join (select  
          (select student_id4 from students3)
             as c0, 
          ref_1.student_id3 as c1, 
          ref_1.student_id3 as c2, 
          ref_1.student_id2 as c3, 
          ref_1.student_id3 as c4, 
          ref_1.student_id2 as c5, 
          ref_1.student_id3 as c6, 
          ref_1.student_id3 as c7
        from 
          students as ref_1
        where ((select ttt from students3)
               %
-- 1913627760
 (select ttt from students3)
              ) 
          or (ref_1.student_id3 AND
-- 967474627
 (select ttt from students3)
              )) as subq_1
    on ((select ttt from students3)
           MOD
-- 1293799272
 null)
where AES_ENCRYPT
-- 1436010987
(
    subq_1.c5,
    subq_0.c0) /
-- 1578580867
 coalesce(null,
    case when ((select ttt from students3)
             <
-- 1598240769
 subq_1.c6) 
        and (VALUES
-- 1642659106
(
            subq_1.c0) LIKE
-- 398642490
 null) then case when (select ttt from students3)
             MOD
-- 2111516427
 CONCAT_WS
-- 1240509906
(
            null,
            (select ttt from students3)
              ) then case when (1<>1) then null else null end
           else case when (1<>1) then null else null end
           end
         else case when (select ttt from students3)
             MOD
-- 2111516427
 CONCAT_WS
-- 1240509906
(
            null,
            (select ttt from students3)
              ) then case when (1<>1) then null else null end
           else case when (1<>1) then null else null end
           end
         end
      )