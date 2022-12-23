select  
  subq_0.c3 as c0, 
  subq_1.c0 as c1, 
  subq_0.c0 as c2, 
  subq_1.c0 as c3, 
  ref_2.student_id3 as c4, 
  ref_2.student_id2 as c5, 
  case when ((subq_0.c2 is NULL) 
        or ((1=1))) 
      and (subq_0.c5 ||
-- 1969805386
 subq_1.c2) then coalesce(11,
      ref_2.student_id2) else coalesce(11,
      ref_2.student_id2) end
     as c6, 
  subq_0.c4 as c7, 
  case when (subq_0.c2 is not NULL) 
      and ((ref_2.student_id is not NULL) 
        or ((subq_1.c2 XOR
-- 1609432971
 subq_0.c3) 
          and (subq_0.c0 is not NULL))) then ref_2.student_id else ref_2.student_id end
     as c8
from 
  (select  
            ref_0.student_id2 as c0, 
            ref_1.xxxxxxxx as c1, 
            ref_1.ttt as c2, 
            ref_1.xxxxxxxx as c3, 
            84 as c4, 
            ref_1.ttt as c5
          from 
            students as ref_0
              left join students3 as ref_1
              on (ref_1.ttt |
-- 1574950222
 ref_1.student_id4)
          where ref_1.student_id4 is NULL) as subq_0
      inner join students as ref_2
      on ((1=1))
    left join (select  
          28 as c0, 
          ref_3.student_id as c1, 
          (select student_id3 from students)
             as c2
        from 
          students as ref_3
            left join students as ref_4
            on (null *
-- 1763838961
 (select ttt from students3)
                  )
        where ref_3.student_id2 >
-- 1078817551
 (select xxxxxxxx from students3)
            ) as subq_1
    on (ref_2.student_id2 is NULL)
where ((subq_0.c2 ^
-- 1069983461
 VALUES
-- 106405188
(
        subq_0.c3)) 
    or (subq_0.c1 /
-- 1991439051
 subq_0.c1)) 
  and (29 is not NULL)