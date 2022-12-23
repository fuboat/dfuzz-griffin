WITH 
jennifer_0 AS (select  
    subq_0.c3 as c0, 
    ref_3.student_id as c1, 
    ref_1.student_id as c2, 
    ref_1.student_id2 as c3
  from 
    (select  
            19 as c0, 
            ref_0.student_id as c1, 
            ref_0.student_id as c2, 
            ref_0.student_id2 as c3, 
            ref_0.student_id as c4, 
            ref_0.student_id2 as c5
          from 
            students as ref_0
          where ref_0.student_id3 |
-- 1555595984
 ref_0.student_id2) as subq_0
      right join students as ref_1
        inner join students as ref_2
          right join students as ref_3
          on (ref_2.student_id3 = ref_3.student_id )
        on (ref_1.student_id2 = ref_2.student_id )
      on ((null >=
-- 1747768890
 ref_2.student_id2) 
          or (subq_0.c2 >=
-- 1501533450
 null))
  where EXISTS (
    select  
        ref_7.student_id as c0, 
        ref_8.student_id2 as c1, 
        ref_5.student_id2 as c2, 
        SEC_TO_TIME
-- 1314642488
(
          ref_9.xxxxxxxx) as c3, 
        ref_4.student_id2 as c4, 
        MONTH
-- 25919945
(
          ref_7.student_id3) as c5, 
        ref_4.student_id3 as c6
      from 
        students as ref_4
              left join students as ref_5
              on ((1<>1))
            inner join students3 as ref_6
            on ((1=1))
          left join students as ref_7
              inner join students as ref_8
              on ((1<>1))
            inner join students3 as ref_9
              right join students as ref_10
              on ((1<>1))
            on (ref_9.ttt <
-- 2109678103
 ref_9.ttt)
          on (ref_5.student_id = ref_10.student_id )
      where right
-- 657786166
(
          ref_6.xxxxxxxx,
          ref_9.xxxxxxxx) =
-- 1567617845
 VALUES
-- 342455148
(
          ref_6.xxxxxxxx)))
select  
    subq_1.c0 as c0, 
    ref_12.student_id2 as c1
  from 
    (select  
            ref_11.student_id4 as c0, 
            ref_11.xxxxxxxx as c1, 
            ref_11.ttt as c2
          from 
            students3 as ref_11
          where ref_11.ttt is NULL) as subq_1
      inner join students as ref_12
      on ((1<>1))
  where subq_1.c2 &
-- 318513885
 subq_1.c1
