select  
  subq_1.c0 as c0, 
  case when subq_1.c0 XOR
-- 766531234
 subq_2.c2 then subq_0.c5 else subq_0.c5 end
     as c1
from 
  students as ref_0
      inner join (select  
            ref_2.student_id4 as c0, 
            ref_3.ttt as c1, 
            ref_1.student_id as c2, 
            ref_3.xxxxxxxx as c3, 
            ref_4.student_id as c4, 
            ref_1.student_id as c5
          from 
            students as ref_1
                  left join students3 as ref_2
                  on (ref_2.xxxxxxxx AND
-- 1842734373
 ref_2.ttt)
                right join students3 as ref_3
                on (ref_2.student_id4 =
-- 1469703419
 ref_2.xxxxxxxx)
              inner join students as ref_4
              on ((ref_3.xxxxxxxx ^
-- 1320235362
 ref_4.student_id2) 
                  or (((ref_2.ttt AND
-- 1579789124
 ref_2.ttt) 
                      and (ref_4.student_id2 is NULL)) 
                    or ((ref_3.ttt is NULL) 
                      or (ref_3.xxxxxxxx >
-- 484784786
 ref_1.student_id3))))
          where ref_4.student_id2 is NULL) as subq_0
      on (((subq_0.c3 /
-- 52165898
 69) 
            and ((ref_0.student_id3 AND
-- 1429696174
 ref_0.student_id2) 
              and ((1<>1)))) 
          and (ref_0.student_id3 is NULL))
    inner join (select  
            (select student_id3 from students)
               as c0, 
            (select ttt from students3)
               as c1, 
            ref_5.student_id4 as c2, 
            ref_6.student_id as c3, 
            ref_5.xxxxxxxx as c4, 
            ref_6.student_id as c5, 
            ref_6.student_id as c6, 
            ref_5.student_id4 as c7
          from 
            students3 as ref_5
              right join students as ref_6
              on (ref_5.student_id4 = ref_6.student_id )
          where ref_6.student_id2 !=
-- 1310057911
 ref_5.ttt) as subq_1
      left join (select  
            ref_7.student_id4 as c0, 
            (select student_id3 from students)
               as c1, 
            ref_7.xxxxxxxx as c2, 
            19 as c3
          from 
            students3 as ref_7
          where (1=1)) as subq_2
      on (subq_1.c2 is NULL)
    on (subq_0.c1 XOR
-- 225627540
 case when subq_0.c3 &
-- 613418791
 subq_0.c1 then subq_2.c2 else subq_2.c2 end
          )
where VALUES
-- 944090200
(
    subq_0.c4) <=
-- 2067598095
 ref_0.student_id2