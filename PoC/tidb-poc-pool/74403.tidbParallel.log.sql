select  
  subq_1.c10 as c0, 
  subq_1.c3 as c1, 
  ref_7.student_id3 as c2, 
  case when EXISTS (
      select  
          ref_7.student_id as c0
        from 
          students as ref_10
                inner join students as ref_11
                on (subq_1.c6 <=
-- 1238433452
 subq_1.c8)
              left join students3 as ref_12
              on (ref_10.student_id3 = ref_12.student_id4 )
            inner join students as ref_13
            on ((subq_1.c0 %
-- 1059961393
 (select ttt from students3)
                    ) 
                or (subq_1.c2 &
-- 939819582
 subq_1.c5))
        where ref_8.student_id3 is not NULL) then subq_1.c10 else subq_1.c10 end
     as c3, 
  ref_7.student_id as c4, 
  ref_0.student_id2 as c5, 
  ref_8.student_id3 as c6, 
  subq_0.c0 as c7, 
  subq_0.c0 as c8, 
  subq_1.c10 as c9, 
  subq_1.c9 as c10
from 
  students as ref_0
    left join (select  
            ref_2.student_id2 as c0
          from 
            students as ref_1
                inner join students as ref_2
                on (null AND
-- 425245975
 ref_1.student_id3)
              right join students as ref_3
                left join students3 as ref_4
                on (EXISTS (
                    select  
                        ref_5.student_id as c0, 
                        ref_5.student_id3 as c1, 
                        ref_4.student_id4 as c2, 
                        ref_3.student_id3 as c3, 
                        ref_4.ttt as c4, 
                        ref_4.student_id4 as c5, 
                        ref_5.student_id as c6, 
                        ref_4.ttt as c7, 
                        ref_5.student_id3 as c8, 
                        ref_3.student_id3 as c9, 
                        ref_3.student_id as c10, 
                        ref_4.ttt as c11, 
                        (select student_id4 from students3)
                           as c12, 
                        ref_4.ttt as c13, 
                        ref_5.student_id3 as c14, 
                        ref_5.student_id3 as c15, 
                        ref_5.student_id as c16
                      from 
                        students as ref_5
                      where (1=1)))
              on (ref_2.student_id2 = ref_4.student_id4 )
          where ref_3.student_id is not NULL) as subq_0
      left join (select  
              ref_6.ttt as c0, 
              ref_6.xxxxxxxx as c1, 
              ref_6.ttt as c2, 
              ref_6.xxxxxxxx as c3, 
              ref_6.xxxxxxxx as c4, 
              ref_6.ttt as c5, 
              ref_6.student_id4 as c6, 
              ref_6.student_id4 as c7, 
              ref_6.xxxxxxxx as c8, 
              ref_6.xxxxxxxx as c9, 
              ref_6.student_id4 as c10
            from 
              students3 as ref_6
            where ref_6.student_id4 LIKE
-- 402903177
 ref_6.ttt) as subq_1
        right join students as ref_7
            right join students as ref_8
            on ((1<>1))
          inner join students as ref_9
          on (ref_9.student_id2 is not NULL)
        on (subq_1.c8 <>
-- 1562402336
 ref_9.student_id)
      on ((1<>1))
    on (ref_8.student_id2 >=
-- 150517567
 subq_1.c1)
where case when (1<>1) then subq_1.c2 else subq_1.c2 end
     OR
-- 1112720090
 VALUES
-- 1424415507
(
    ref_8.student_id)