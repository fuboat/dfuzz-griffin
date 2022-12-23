select  
  case when (1<>1) then subq_0.c2 else subq_0.c2 end
     as c0, 
  subq_0.c1 as c1, 
  subq_0.c2 as c2, 
  subq_0.c1 as c3, 
  subq_0.c0 as c4, 
  subq_0.c2 as c5
from 
  (select  
        ref_6.xxxxxxxx as c0, 
        ref_1.student_id2 as c1, 
        ref_7.xxxxxxxx as c2
      from 
        students3 as ref_0
            inner join students as ref_1
            on (((ref_0.ttt %
-- 1914544919
 ref_0.xxxxxxxx) 
                  and (ref_0.xxxxxxxx ||
-- 217871137
 ref_0.student_id4)) 
                and (EXISTS (
                  select  
                      ref_2.ttt as c0, 
                      ref_2.student_id4 as c1, 
                      (select xxxxxxxx from students3)
                         as c2, 
                      ref_0.ttt as c3, 
                      ref_2.ttt as c4, 
                      21 as c5, 
                      ref_2.xxxxxxxx as c6, 
                      (select xxxxxxxx from students3)
                         as c7, 
                      ref_1.student_id2 as c8, 
                      ref_2.ttt as c9, 
                      ref_2.ttt as c10, 
                      ref_2.ttt as c11, 
                      ref_1.student_id3 as c12, 
                      ref_1.student_id2 as c13, 
                      ref_2.ttt as c14, 
                      ref_0.ttt as c15, 
                      ref_0.student_id4 as c16, 
                      ref_2.student_id4 as c17, 
                      ref_0.xxxxxxxx as c18, 
                      ref_1.student_id2 as c19, 
                      ref_0.ttt as c20, 
                      ref_0.ttt as c21, 
                      ref_2.student_id4 as c22, 
                      ref_2.ttt as c23, 
                      (select ttt from students3)
                         as c24, 
                      94 as c25, 
                      ref_2.ttt as c26, 
                      ref_1.student_id as c27, 
                      (select ttt from students3)
                         as c28, 
                      ref_2.ttt as c29, 
                      ref_0.ttt as c30, 
                      ref_2.student_id4 as c31, 
                      ref_1.student_id as c32, 
                      ref_0.student_id4 as c33, 
                      ref_0.student_id4 as c34
                    from 
                      students3 as ref_2
                    where (1<>1))))
          inner join students3 as ref_3
            inner join students as ref_4
              left join students3 as ref_5
                  inner join students3 as ref_6
                  on (ref_6.student_id4 is NULL)
                inner join students3 as ref_7
                on ((1<>1))
              on (ref_7.xxxxxxxx ^
-- 333582338
 ref_5.xxxxxxxx)
            on (ref_3.student_id4 = ref_4.student_id )
          on (ref_0.xxxxxxxx = ref_3.xxxxxxxx )
      where VALUES
-- 30817357
(
          ref_4.student_id3) &
-- 1975960378
 ref_7.xxxxxxxx) as subq_0
where nullif((select xxxxxxxx from students3)
      ,
    subq_0.c2) OR
-- 1745790417
 subq_0.c1