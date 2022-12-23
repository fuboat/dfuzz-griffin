select  
  case when subq_0.c2 OR
-- 928062726
 subq_0.c3 then nullif(subq_2.c9,
      subq_2.c6) else nullif(subq_2.c9,
      subq_2.c6) end
     as c0, 
  subq_2.c7 as c1, 
  subq_2.c3 as c2, 
  subq_2.c7 as c3, 
  coalesce(subq_1.c3,
    subq_2.c7) as c4, 
  (select student_id2 from students)
     as c5, 
  subq_0.c2 as c6, 
  (select xxxxxxxx from students3)
     as c7, 
  (select student_id from students)
     as c8, 
  subq_1.c3 as c9, 
  ref_0.xxxxxxxx as c10, 
  subq_2.c3 as c11, 
  subq_1.c7 as c12, 
  ref_0.xxxxxxxx as c13, 
  subq_1.c3 as c14, 
  subq_0.c1 as c15, 
  subq_1.c0 as c16, 
  subq_0.c0 as c17
from 
  students3 as ref_0
      right join (select  
            ref_1.student_id4 as c0, 
            ref_1.ttt as c1, 
            ref_1.ttt as c2, 
            ref_1.ttt as c3, 
            ref_1.xxxxxxxx as c4
          from 
            students3 as ref_1
          where ref_1.xxxxxxxx <>
-- 1357764328
 ref_1.student_id4) as subq_0
      on ((subq_0.c3 *
-- 1130200212
 subq_0.c3) 
          or ((((ref_0.student_id4 %
-- 885637653
 subq_0.c2) 
                and (subq_0.c1 ||
-- 108745504
 ref_0.xxxxxxxx)) 
              and (subq_0.c0 <=
-- 1318660719
 ref_0.student_id4)) 
            and (((select xxxxxxxx from students3)
                   XOR
-- 745368229
 subq_0.c4) 
              and (ref_0.student_id4 !=
-- 468800066
 subq_0.c3))))
    right join (select  
            ref_2.student_id3 as c0, 
            ref_2.student_id3 as c1, 
            ref_2.student_id2 as c2, 
            ref_2.student_id3 as c3, 
            ref_2.student_id3 as c4, 
            ref_2.student_id as c5, 
            ref_2.student_id3 as c6, 
            ref_2.student_id as c7, 
            ref_2.student_id2 as c8, 
            ref_2.student_id2 as c9, 
            ref_2.student_id as c10
          from 
            students as ref_2
          where ref_2.student_id3 |
-- 1007277511
 (select xxxxxxxx from students3)
              ) as subq_1
      left join (select  
            ref_3.student_id2 as c0, 
            ref_3.student_id2 as c1, 
            81 as c2, 
            ref_4.student_id4 as c3, 
            16 as c4, 
            ref_3.student_id as c5, 
            ref_3.student_id2 as c6, 
            ref_3.student_id as c7, 
            ref_3.student_id as c8, 
            ref_3.student_id2 as c9
          from 
            students as ref_3
              inner join students3 as ref_4
              on ((EXISTS (
                    select  
                        ref_4.xxxxxxxx as c0
                      from 
                        students as ref_5
                      where (1<>1))) 
                  and (((1<>1)) 
                    or ((1=1))))
          where ref_4.xxxxxxxx ^
-- 1681345668
 ref_4.ttt) as subq_2
      on ((select xxxxxxxx from students3)
             *
-- 94071658
 nullif(null,
            (select xxxxxxxx from students3)
              ))
    on (subq_0.c4 AND
-- 919705478
 subq_0.c3)
where VALUES
-- 1240067479
(
    subq_0.c1) !=
-- 1904005991
 subq_1.c9