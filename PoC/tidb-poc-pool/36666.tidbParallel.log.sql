select  
  subq_2.c0 as c0, 
  45 as c1, 
  subq_2.c1 as c2
from 
  (select  
          ref_0.xxxxxxxx as c0
        from 
          students3 as ref_0
        where ref_0.ttt >=
-- 1017679567
 ref_0.student_id4) as subq_0
    inner join students as ref_1
            inner join students as ref_2
            on (((((null =
-- 1389867269
 (select xxxxxxxx from students3)
                          ) 
                      and (ref_2.student_id <>
-- 1501252996
 null)) 
                    or (ref_1.student_id2 &
-- 945117276
 ref_1.student_id3)) 
                  or (ref_1.student_id3 &&
-- 1194953865
 83)) 
                or (ref_2.student_id ^
-- 1645933681
 ref_2.student_id3))
          left join students as ref_3
          on (ref_3.student_id3 is NULL)
        right join (select  
              ref_4.xxxxxxxx as c0, 
              91 as c1, 
              ref_4.xxxxxxxx as c2, 
              ref_4.xxxxxxxx as c3, 
              ref_4.xxxxxxxx as c4, 
              ref_4.xxxxxxxx as c5, 
              ref_4.ttt as c6, 
              ref_4.ttt as c7, 
              ref_4.xxxxxxxx as c8, 
              ref_4.ttt as c9, 
              ref_4.xxxxxxxx as c10, 
              ref_4.ttt as c11, 
              ref_4.ttt as c12
            from 
              students3 as ref_4
            where ref_4.student_id4 is not NULL) as subq_1
        on (ref_2.student_id = subq_1.c1 )
      right join students3 as ref_5
        inner join (select  
                ref_6.ttt as c0, 
                ref_6.student_id4 as c1, 
                ref_6.xxxxxxxx as c2
              from 
                students3 as ref_6
              where ref_6.ttt !=
-- 1957747793
 ref_6.student_id4) as subq_2
          left join students as ref_7
          on (subq_2.c1 LIKE
-- 1328104339
 subq_2.c2)
        on (subq_2.c2 ^
-- 773319847
 (select student_id from students)
              )
      on (((1=1)) 
          or (subq_2.c0 <
-- 1504569917
 subq_1.c5))
    on (ref_2.student_id2 <=
-- 1402586708
 subq_1.c2)
where (nullif(subq_2.c0,
      subq_1.c11) >=
-- 964445884
 VALUES
-- 1028676782
(
      subq_1.c11)) 
  or (ref_5.student_id4 &
-- 945117276
 case when (subq_2.c0 /
-- 1275373743
 subq_1.c1) 
        or ((subq_1.c2 XOR
-- 159473059
 ref_5.ttt) 
          or (((ref_5.ttt is NULL) 
              and ((subq_1.c12 XOR
-- 1095966189
 ref_2.student_id) 
                or (subq_2.c1 <
-- 1544617505
 subq_1.c0))) 
            or (subq_1.c4 =
-- 1389867269
 subq_1.c8))) then ref_7.student_id3 else ref_7.student_id3 end
      )