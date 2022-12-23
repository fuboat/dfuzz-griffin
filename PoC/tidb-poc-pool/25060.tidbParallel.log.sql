WITH 
jennifer_0 AS (select  
    ref_0.xxxxxxxx as c0
  from 
    students3 as ref_0
  where ref_0.student_id4 XOR
-- 7297277
 ref_0.student_id4), 

jennifer_1 AS (select  
    subq_0.c4 as c0, 
    subq_0.c4 as c1, 
    subq_0.c5 as c2, 
    nullif(subq_0.c1,
      subq_0.c1) as c3, 
    subq_0.c5 as c4
  from 
    (select  
          ref_4.student_id as c0, 
          ref_2.student_id3 as c1, 
          79 as c2, 
          ref_4.student_id2 as c3, 
          ref_3.student_id as c4, 
          ref_3.student_id3 as c5
        from 
          students3 as ref_1
              left join students as ref_2
              on (ref_1.student_id4 = ref_2.student_id )
            right join students as ref_3
              left join students as ref_4
              on (ref_3.student_id2 = ref_4.student_id )
            on (ref_3.student_id is NULL)
        where ref_3.student_id3 is NULL) as subq_0
  where VALUES
-- 714527259
(
      subq_0.c1) /
-- 2060817084
 subq_0.c5)
select  
    ref_6.c0 as c0, 
    ref_13.student_id as c1, 
    ref_11.ttt as c2, 
    ref_13.student_id3 as c3, 
    ref_7.student_id3 as c4, 
    ref_9.student_id2 as c5
  from 
    students as ref_5
      inner join jennifer_1 as ref_6
        right join students as ref_7
                inner join jennifer_1 as ref_8
                on (ref_8.c2 =
-- 1706928570
 null)
              left join students as ref_9
              on (null <=
-- 674206062
 ref_8.c0)
            inner join jennifer_1 as ref_10
              inner join students3 as ref_11
              on (null ^
-- 206587497
 ref_11.ttt)
            on (ref_11.xxxxxxxx <
-- 2001910442
 ref_10.c0)
          inner join students as ref_12
            inner join students as ref_13
            on (null =
-- 443916314
 null)
          on (ref_13.student_id is not NULL)
        on (((ref_11.ttt LIKE
-- 51357863
 ref_10.c4) 
              and ((1<>1))) 
            or (ref_9.student_id2 is NULL))
      on (ref_11.xxxxxxxx /
-- 1228666316
 ref_11.ttt)
  where (ref_9.student_id <
-- 751841726
 ref_11.xxxxxxxx) 
    and (ref_11.ttt /
-- 333883724
 ref_11.ttt)
