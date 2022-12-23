select  
  subq_2.c1 as c0, 
  subq_0.c2 as c1, 
  subq_0.c2 as c2, 
  concat_ws
-- 637115679
(
    ref_2.ttt,
    subq_2.c9) as c3, 
  ref_1.student_id4 as c4, 
  nullif(subq_2.c8,
    case when (1=1) then subq_2.c7 else subq_2.c7 end
      ) as c5, 
  ref_2.xxxxxxxx as c6, 
  ref_1.xxxxxxxx as c7, 
  ref_1.xxxxxxxx as c8
from 
  (select  
            ref_0.student_id3 as c0, 
            ref_0.student_id2 as c1, 
            ref_0.student_id3 as c2
          from 
            students as ref_0
          where ref_0.student_id2 AND
-- 6826220
 null) as subq_0
      right join students3 as ref_1
        left join students3 as ref_2
        on (ref_2.student_id4 >
-- 777966854
 ref_2.student_id4)
      on (((1=1)) 
          or ((select xxxxxxxx from students3)
               >
-- 1572125094
 subq_0.c0))
    right join (select  
          subq_1.c2 as c0, 
          subq_1.c4 as c1, 
          subq_1.c2 as c2, 
          subq_1.c2 as c3, 
          subq_1.c1 as c4, 
          subq_1.c3 as c5, 
          subq_1.c2 as c6, 
          subq_1.c3 as c7, 
          subq_1.c3 as c8, 
          subq_1.c3 as c9, 
          subq_1.c8 as c10
        from 
          (select  
                ref_3.xxxxxxxx as c0, 
                ref_3.ttt as c1, 
                ref_3.xxxxxxxx as c2, 
                ref_3.xxxxxxxx as c3, 
                ref_3.student_id4 as c4, 
                ref_3.ttt as c5, 
                ref_3.student_id4 as c6, 
                ref_3.student_id4 as c7, 
                ref_3.student_id4 as c8, 
                ref_3.ttt as c9
              from 
                students3 as ref_3
              where (select ttt from students3)
                   is not NULL) as subq_1
        where (1=1)) as subq_2
    on (((1=1)) 
        or (subq_2.c4 ||
-- 19451109
 subq_2.c3))
where ((VALUES
-- 934788984
(
        subq_2.c4) !=
-- 1006263012
 case when subq_2.c4 <>
-- 1533366506
 (select student_id from students)
             then subq_2.c4 else subq_2.c4 end
        ) 
    or (subq_2.c2 =
-- 365903901
 ref_2.student_id4)) 
  or ((1<>1))