select  
  subq_0.c1 as c0, 
  subq_0.c0 as c1, 
  subq_0.c2 as c2, 
  subq_0.c4 as c3, 
  (select student_id4 from students3)
     as c4, 
  subq_0.c1 as c5, 
  subq_0.c0 as c6, 
  subq_0.c1 as c7, 
  subq_0.c2 as c8
from 
  (select  
        ref_3.xxxxxxxx as c0, 
        ref_1.student_id2 as c1, 
        ref_0.student_id4 as c2, 
        ref_1.student_id2 as c3, 
        ref_3.xxxxxxxx as c4, 
        ref_1.student_id3 as c5
      from 
        students3 as ref_0
            left join students as ref_1
              inner join students as ref_2
              on (ref_1.student_id2 = ref_2.student_id )
            on (ref_0.xxxxxxxx &
-- 562101767
 ref_2.student_id3)
          left join students3 as ref_3
          on (ref_3.xxxxxxxx &
-- 951635766
 ref_0.ttt)
      where EXISTS (
        select  
            (select xxxxxxxx from students3)
               as c0, 
            ref_1.student_id2 as c1, 
            ref_4.xxxxxxxx as c2, 
            ref_4.xxxxxxxx as c3, 
            ref_0.ttt as c4, 
            ref_1.student_id3 as c5
          from 
            students3 as ref_4
          where (ref_3.student_id4 ^
-- 2117091729
 ref_4.ttt) 
            and ((ref_4.ttt ||
-- 1255532085
 ref_0.xxxxxxxx) 
              or (EXISTS (
                select  
                    ref_3.ttt as c0, 
                    ref_0.student_id4 as c1, 
                    ref_4.xxxxxxxx as c2, 
                    ref_0.student_id4 as c3, 
                    ref_3.ttt as c4, 
                    ref_0.student_id4 as c5, 
                    ref_1.student_id as c6, 
                    ref_4.ttt as c7, 
                    24 as c8, 
                    ref_2.student_id3 as c9, 
                    ref_1.student_id as c10, 
                    ref_5.student_id2 as c11, 
                    ref_3.ttt as c12, 
                    ref_3.ttt as c13, 
                    ref_2.student_id2 as c14, 
                    (select ttt from students3)
                       as c15, 
                    ref_3.ttt as c16, 
                    (select student_id from students)
                       as c17, 
                    ref_2.student_id as c18, 
                    ref_4.student_id4 as c19, 
                    ref_5.student_id3 as c20, 
                    ref_2.student_id2 as c21, 
                    ref_2.student_id2 as c22, 
                    ref_3.ttt as c23, 
                    ref_1.student_id3 as c24, 
                    ref_1.student_id2 as c25, 
                    ref_2.student_id as c26
                  from 
                    students as ref_5
                  where ref_4.ttt MOD
-- 620035573
 ref_3.ttt))))) as subq_0
where coalesce(coalesce(coalesce(null,
        case when (EXISTS (
              select  
                  ref_6.student_id3 as c0, 
                  (select student_id4 from students3)
                     as c1, 
                  subq_0.c3 as c2
                from 
                  students as ref_6
                where (1<>1))) 
            or (subq_0.c4 <=
-- 1209330040
 subq_0.c5) then VALUES
-- 1567441092
(
            subq_0.c5) else VALUES
-- 1567441092
(
            subq_0.c5) end
          ),
      (select ttt from students3)
        ),
    case when subq_0.c4 OR
-- 1789930723
 subq_0.c4 then (select ttt from students3)
         else (select ttt from students3)
         end
      ) <>
-- 1650642354
 null