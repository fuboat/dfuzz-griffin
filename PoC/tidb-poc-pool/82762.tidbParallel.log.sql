select  
  subq_0.c0 as c0, 
  subq_0.c1 as c1, 
  subq_0.c1 as c2
from 
  (select  
        ref_3.student_id3 as c0, 
        ref_1.student_id as c1
      from 
        students as ref_0
                left join students as ref_1
                on (ref_0.student_id3 = ref_1.student_id )
              right join students3 as ref_2
              on (((1<>1)) 
                  and ((1<>1)))
            inner join students as ref_3
            on (ref_1.student_id is NULL)
          right join students3 as ref_4
            inner join students as ref_5
            on ((1=1))
          on ((ref_4.ttt *
-- 1373226340
 ref_4.xxxxxxxx) 
              or (ref_4.student_id4 is NULL))
      where EXISTS (
        select  
            ref_5.student_id as c0, 
            ref_4.student_id4 as c1, 
            ref_2.student_id4 as c2, 
            ref_5.student_id3 as c3, 
            ref_0.student_id as c4
          from 
            students3 as ref_6
          where (ref_3.student_id3 /
-- 1987231011
 ref_4.xxxxxxxx) 
            or (ref_1.student_id2 MOD
-- 1061730690
 ref_2.xxxxxxxx))) as subq_0
where case when (VALUES
-- 1028676782
(
          subq_0.c1) <
-- 740759355
 (select ttt from students3)
          ) 
      or (EXISTS (
        select  
            ref_7.student_id2 as c0, 
            23 as c1, 
            subq_0.c0 as c2, 
            ref_7.student_id as c3, 
            ref_8.ttt as c4, 
            subq_0.c1 as c5, 
            ref_8.xxxxxxxx as c6, 
            ref_8.ttt as c7, 
            49 as c8, 
            ref_8.ttt as c9, 
            subq_0.c0 as c10, 
            ref_8.student_id4 as c11, 
            ref_7.student_id2 as c12, 
            ref_8.student_id4 as c13, 
            ref_8.student_id4 as c14, 
            ref_8.ttt as c15, 
            subq_0.c0 as c16, 
            ref_8.ttt as c17, 
            ref_7.student_id3 as c18, 
            ref_7.student_id2 as c19, 
            11 as c20, 
            ref_8.ttt as c21, 
            ref_8.ttt as c22, 
            17 as c23, 
            subq_0.c1 as c24, 
            ref_8.student_id4 as c25, 
            ref_7.student_id3 as c26, 
            subq_0.c1 as c27, 
            (select xxxxxxxx from students3)
               as c28, 
            ref_8.xxxxxxxx as c29, 
            (select student_id from students)
               as c30
          from 
            students as ref_7
              inner join students3 as ref_8
              on (ref_8.xxxxxxxx MOD
-- 2137390358
 ref_7.student_id)
          where (92 is NULL) 
            and (ref_7.student_id is not NULL))) then subq_0.c1 else subq_0.c1 end
     /
-- 2130794395
 (select ttt from students3)
    