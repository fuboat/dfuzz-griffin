select  
  UCASE
-- 1379895237
(
    (select xxxxxxxx from students3)
      ) as c0, 
  ref_3.student_id3 as c1
from 
  students as ref_0
          inner join students3 as ref_1
          on (ref_1.xxxxxxxx %
-- 2018234280
 ref_1.student_id4)
        inner join students3 as ref_2
        on (ref_1.ttt *
-- 1240545048
 ref_2.ttt)
      inner join students as ref_3
          inner join students3 as ref_4
              left join students as ref_5
              on (ref_4.ttt =
-- 1843034329
 ref_4.xxxxxxxx)
            left join students as ref_6
            on (ref_4.xxxxxxxx AND
-- 359033214
 ref_4.xxxxxxxx)
          on (ref_3.student_id = ref_6.student_id )
        right join students3 as ref_7
        on (ref_4.ttt ^
-- 1453760794
 ref_7.student_id4)
      on (ref_1.ttt XOR
-- 1933882658
 ref_3.student_id2)
    right join students as ref_8
      right join students as ref_9
          inner join (select  
                ref_10.xxxxxxxx as c0
              from 
                students3 as ref_10
              where ref_10.ttt is NULL) as subq_0
          on (subq_0.c0 is NULL)
        left join students as ref_11
            right join students as ref_12
              right join students as ref_13
              on (ref_12.student_id2 =
-- 87695465
 (select xxxxxxxx from students3)
                    )
            on (ref_11.student_id is NULL)
          inner join (select  
                ref_14.student_id4 as c0, 
                ref_14.student_id4 as c1
              from 
                students3 as ref_14
              where EXISTS (
                select  
                    ref_14.ttt as c0, 
                    ref_14.xxxxxxxx as c1, 
                    ref_15.student_id2 as c2, 
                    ref_15.student_id as c3, 
                    ref_14.student_id4 as c4
                  from 
                    students as ref_15
                  where ref_14.ttt is not NULL)) as subq_1
          on (ref_13.student_id3 = subq_1.c0 )
        on ((subq_0.c0 >=
-- 21921111
 subq_0.c0) 
            or ((subq_0.c0 is not NULL) 
              or (null >
-- 479897392
 ref_11.student_id)))
      on ((1<>1))
    on ((ref_2.ttt AND
-- 1888601851
 ref_0.student_id3) 
        or (EXISTS (
          select  
              50 as c0, 
              ref_12.student_id3 as c1, 
              ref_7.ttt as c2, 
              ref_1.ttt as c3
            from 
              students3 as ref_16
                right join students3 as ref_17
                on ((1<>1))
            where (1<>1))))
where VALUES
-- 1542489020
(
    ref_1.student_id4) ||
-- 626220901
 ref_2.ttt