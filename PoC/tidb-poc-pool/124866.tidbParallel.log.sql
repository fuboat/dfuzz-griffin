select  
  subq_0.c5 as c0, 
  case when ((select xxxxxxxx from students3)
           /
-- 2112255763
 subq_0.c1) 
      and ((subq_0.c8 is not NULL) 
        or (EXISTS (
          select  
              64 as c0
            from 
              students3 as ref_6
            where EXISTS (
              select  
                  ref_6.ttt as c0
                from 
                  students3 as ref_7
                where ((subq_0.c6 LIKE
-- 655495367
 (select xxxxxxxx from students3)
                        ) 
                    or ((ref_7.ttt is not NULL) 
                      and ((1=1)))) 
                  and (EXISTS (
                    select  
                        ref_6.xxxxxxxx as c0, 
                        ref_6.ttt as c1, 
                        ref_8.student_id4 as c2, 
                        ref_8.student_id4 as c3, 
                        subq_0.c1 as c4, 
                        ref_6.student_id4 as c5
                      from 
                        students3 as ref_8
                      where (1<>1))))))) then case when (1<>1) then subq_0.c8 else subq_0.c8 end
       else case when (1<>1) then subq_0.c8 else subq_0.c8 end
       end
     as c1
from 
  (select  
        ref_0.ttt as c0, 
        (select student_id3 from students)
           as c1, 
        39 as c2, 
        ref_3.ttt as c3, 
        ref_0.student_id4 as c4, 
        95 as c5, 
        ref_1.xxxxxxxx as c6, 
        ref_0.xxxxxxxx as c7, 
        ref_4.student_id4 as c8, 
        ref_3.student_id4 as c9, 
        case when ref_1.student_id4 !=
-- 1350490027
 ref_1.ttt then ref_2.student_id else ref_2.student_id end
           as c10, 
        ref_4.xxxxxxxx as c11, 
        ref_3.ttt as c12
      from 
        students3 as ref_0
            right join students3 as ref_1
                right join students as ref_2
                on ((ref_2.student_id2 ||
-- 1215828993
 ref_1.ttt) 
                    or (ref_2.student_id2 %
-- 1911759956
 ref_1.xxxxxxxx))
              left join students3 as ref_3
              on (ref_2.student_id AND
-- 425245975
 ref_2.student_id)
            on (ref_2.student_id AND
-- 235649157
 ref_1.xxxxxxxx)
          inner join students3 as ref_4
          on ((ref_0.student_id4 AND
-- 425245975
 ref_1.student_id4) 
              and ((1<>1)))
      where (((EXISTS (
              select  
                  ref_3.student_id4 as c0, 
                  ref_2.student_id as c1, 
                  ref_5.student_id3 as c2
                from 
                  students as ref_5
                where ref_1.ttt %
-- 1656478042
 ref_2.student_id2)) 
            and (ref_1.xxxxxxxx >=
-- 501772890
 ref_3.student_id4)) 
          or (ref_1.student_id4 !=
-- 1967513926
 ref_2.student_id)) 
        or (ref_3.ttt >
-- 1111783898
 ref_1.xxxxxxxx)) as subq_0
where VALUES
-- 1851329519
(
    subq_0.c5) ^
-- 235745791
 subq_0.c11