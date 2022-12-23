select  
  coalesce((select student_id2 from students)
      ,
    subq_0.c0) as c0, 
  case when subq_0.c7 is NULL then subq_0.c7 else subq_0.c7 end
     as c1, 
  subq_0.c10 as c2, 
  subq_0.c3 as c3, 
  subq_0.c6 as c4, 
  subq_0.c8 as c5
from 
  (select  
        ref_5.student_id4 as c0, 
        ref_9.student_id3 as c1, 
        ref_1.student_id2 as c2, 
        ref_8.ttt as c3, 
        ref_6.ttt as c4, 
        ref_3.student_id4 as c5, 
        VALUES
-- 1440812760
(
          ref_2.ttt) as c6, 
        ref_0.student_id4 as c7, 
        ref_6.ttt as c8, 
        ref_5.ttt as c9, 
        ref_0.student_id4 as c10
      from 
        students3 as ref_0
            inner join students as ref_1
            on (ref_0.student_id4 = ref_1.student_id )
          left join students3 as ref_2
                left join students3 as ref_3
                on (EXISTS (
                    select  
                        ref_4.ttt as c0, 
                        (select xxxxxxxx from students3)
                           as c1, 
                        ref_2.xxxxxxxx as c2, 
                        ref_2.xxxxxxxx as c3, 
                        ref_2.ttt as c4, 
                        ref_3.ttt as c5, 
                        ref_2.student_id4 as c6, 
                        ref_3.xxxxxxxx as c7, 
                        ref_4.student_id4 as c8, 
                        ref_3.student_id4 as c9, 
                        ref_4.ttt as c10, 
                        ref_2.ttt as c11, 
                        ref_3.student_id4 as c12, 
                        ref_2.ttt as c13, 
                        ref_2.student_id4 as c14, 
                        ref_2.ttt as c15
                      from 
                        students3 as ref_4
                      where ((1<>1)) 
                        and ((1=1))))
              inner join students3 as ref_5
                inner join students3 as ref_6
                on (ref_5.ttt >=
-- 1519686336
 ref_6.student_id4)
              on (EXISTS (
                  select  
                      (select student_id from students)
                         as c0
                    from 
                      students3 as ref_7
                    where ref_6.xxxxxxxx &&
-- 1369182069
 null))
            right join students3 as ref_8
              left join students as ref_9
              on ((1<>1))
            on (((1<>1)) 
                and (ref_3.student_id4 >
-- 1251780264
 ref_9.student_id3))
          on (ref_5.ttt /
-- 455636167
 ref_5.ttt)
      where (1=1)) as subq_0
where subq_0.c6 MOD
-- 1635367824
 subq_0.c3