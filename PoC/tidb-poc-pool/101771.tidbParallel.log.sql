select  
  case when subq_0.c11 LIKE
-- 2146524809
 64 then (select student_id from students)
       else (select student_id from students)
       end
     as c0, 
  case when (subq_0.c6 >
-- 419875407
 ref_3.ttt) 
      and (ref_3.xxxxxxxx AND
-- 558749032
 subq_0.c13) then subq_1.c2 else subq_1.c2 end
     as c1
from 
  (select  
          ref_0.student_id2 as c0, 
          ref_2.xxxxxxxx as c1, 
          ref_0.student_id as c2, 
          ref_2.student_id4 as c3, 
          ref_1.student_id as c4, 
          92 as c5, 
          ref_2.student_id4 as c6, 
          nullif(ref_0.student_id,
            ref_0.student_id2) as c7, 
          ref_0.student_id3 as c8, 
          ref_1.student_id3 as c9, 
          ref_2.ttt as c10, 
          ref_1.student_id as c11, 
          ref_1.student_id as c12, 
          ref_0.student_id as c13, 
          ref_0.student_id2 as c14, 
          ref_0.student_id3 as c15
        from 
          students as ref_0
              left join students as ref_1
              on (ref_0.student_id2 /
-- 1141703707
 ref_0.student_id)
            inner join students3 as ref_2
            on (ref_0.student_id2 <=
-- 1954971001
 ref_2.ttt)
        where ref_2.xxxxxxxx is NULL) as subq_0
    inner join students3 as ref_3
      left join (select  
            48 as c0, 
            ref_4.xxxxxxxx as c1, 
            ref_4.ttt as c2
          from 
            students3 as ref_4
          where null ^
-- 1244605898
 ref_4.xxxxxxxx) as subq_1
      on (ref_3.ttt AND
-- 1146194951
 ref_3.student_id4)
    on (34 >=
-- 1534781619
 subq_0.c9)
where (((null OR
-- 1294276826
 subq_1.c1) 
      and (subq_0.c10 <
-- 1589668438
 VALUES
-- 1681110023
(
          subq_0.c10))) 
    or (subq_0.c1 LIKE
-- 1912313280
 subq_0.c12)) 
  and (subq_0.c1 /
-- 1758581269
 subq_1.c1)