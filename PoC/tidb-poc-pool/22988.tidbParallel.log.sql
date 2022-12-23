select  
  case when ref_10.xxxxxxxx =
-- 1948223782
 subq_0.c1 then subq_0.c9 else subq_0.c9 end
     as c0, 
  subq_0.c5 as c1, 
  subq_3.c3 as c2, 
  JSON_ARRAY
-- 2053605270
(
    subq_0.c1) as c3, 
  ref_10.ttt as c4, 
  subq_0.c6 as c5, 
  subq_2.c0 as c6, 
  ref_10.ttt as c7, 
  subq_3.c5 as c8, 
  case when subq_0.c2 /
-- 1148830593
 subq_0.c8 then (select student_id3 from students)
       else (select student_id3 from students)
       end
     as c9, 
  subq_0.c4 as c10, 
  case when subq_0.c7 &
-- 175453149
 subq_0.c0 then 27 else 27 end
     as c11, 
  subq_1.c1 as c12, 
  subq_2.c0 as c13, 
  subq_3.c8 as c14, 
  98 as c15, 
  subq_1.c1 as c16
from 
  (select  
            ref_0.student_id4 as c0, 
            ref_0.ttt as c1, 
            ref_0.student_id4 as c2, 
            ref_0.ttt as c3, 
            ref_0.xxxxxxxx as c4, 
            ref_0.student_id4 as c5, 
            ref_0.xxxxxxxx as c6, 
            99 as c7, 
            ref_0.ttt as c8, 
            ref_0.xxxxxxxx as c9, 
            ref_0.xxxxxxxx as c10
          from 
            students3 as ref_0
          where ref_0.xxxxxxxx *
-- 1408492692
 null) as subq_0
      right join (select  
            ref_2.xxxxxxxx as c0, 
            ref_1.xxxxxxxx as c1
          from 
            students3 as ref_1
                inner join students3 as ref_2
                  inner join students3 as ref_3
                  on (((1=1)) 
                      or (ref_2.student_id4 =
-- 1348601478
 ref_2.xxxxxxxx))
                on ((1<>1))
              inner join students3 as ref_4
              on (EXISTS (
                  select  
                      ref_4.student_id4 as c0, 
                      ref_2.ttt as c1, 
                      ref_4.student_id4 as c2, 
                      ref_3.ttt as c3, 
                      ref_5.student_id2 as c4, 
                      ref_2.xxxxxxxx as c5, 
                      ref_3.xxxxxxxx as c6, 
                      ref_1.xxxxxxxx as c7, 
                      ref_4.ttt as c8, 
                      ref_3.student_id4 as c9
                    from 
                      students as ref_5
                    where null %
-- 2036359196
 ref_5.student_id))
          where ref_2.ttt is not NULL) as subq_1
      on (subq_0.c6 = subq_1.c0 )
    right join (select  
              ref_6.xxxxxxxx as c0, 
              ref_8.xxxxxxxx as c1
            from 
              students3 as ref_6
                inner join students3 as ref_7
                  inner join students3 as ref_8
                  on (ref_7.ttt ^
-- 1518390646
 ref_8.student_id4)
                on (ref_8.student_id4 %
-- 1639672320
 ref_6.student_id4)
            where (1=1)) as subq_2
        right join (select  
              49 as c0, 
              ref_9.student_id as c1, 
              ref_9.student_id as c2, 
              ref_9.student_id as c3, 
              ref_9.student_id3 as c4, 
              ref_9.student_id as c5, 
              ref_9.student_id2 as c6, 
              (select student_id from students)
                 as c7, 
              ref_9.student_id2 as c8
            from 
              students as ref_9
            where (select xxxxxxxx from students3)
                 &&
-- 1464860959
 ref_9.student_id3) as subq_3
        on ((subq_2.c0 is NULL) 
            and (subq_2.c1 AND
-- 641888835
 subq_3.c5))
      inner join students3 as ref_10
      on (subq_3.c7 |
-- 203706802
 ref_10.ttt)
    on (subq_2.c1 is NULL)
where (VALUES
-- 709248977
(
      subq_0.c5) <=
-- 445810436
 subq_3.c4) 
  or (subq_0.c3 LIKE
-- 487609464
 4)