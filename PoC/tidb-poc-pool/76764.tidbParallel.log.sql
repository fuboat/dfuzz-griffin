WITH 
jennifer_0 AS (select  
    ref_5.student_id2 as c0, 
    ref_2.xxxxxxxx as c1, 
    (select student_id3 from students)
       as c2, 
    ref_3.student_id as c3, 
    ref_7.student_id as c4, 
    ref_5.student_id as c5, 
    ref_7.student_id2 as c6, 
    76 as c7, 
    ref_1.xxxxxxxx as c8
  from 
    students3 as ref_0
        left join students3 as ref_1
        on ((1=1))
      inner join students3 as ref_2
              inner join students as ref_3
              on (ref_2.xxxxxxxx OR
-- 1369356620
 ref_3.student_id2)
            inner join students as ref_4
            on ((1=1))
          inner join students as ref_5
            inner join students as ref_6
            on (ref_5.student_id is not NULL)
          on (((ref_6.student_id is not NULL) 
                or (((1<>1)) 
                  and ((1=1)))) 
              or (ref_2.xxxxxxxx ^
-- 1204462951
 ref_3.student_id3))
        right join students as ref_7
          inner join students3 as ref_8
          on (ref_8.ttt OR
-- 1010528946
 66)
        on ((1=1))
      on ((ref_2.xxxxxxxx &&
-- 791698927
 ref_8.ttt) 
          or (ref_4.student_id2 /
-- 1789366143
 ref_2.xxxxxxxx))
  where (VALUES
-- 280707300
(
        ref_1.xxxxxxxx) &
-- 1374344043
 ref_8.xxxxxxxx) 
    or (ref_6.student_id3 &&
-- 894429689
 ref_2.ttt))
select  
    ref_9.c6 as c0, 
    ref_9.c0 as c1, 
    (select student_id3 from students)
       as c2, 
    ref_9.c4 as c3, 
    (select student_id4 from students3)
       as c4, 
    (select student_id3 from students)
       as c5, 
    ANY_VALUE
-- 1158381494
(
      null) as c6, 
    ref_9.c4 as c7, 
    ref_9.c5 as c8, 
    ref_9.c2 as c9
  from 
    jennifer_0 as ref_9
  where (1=1)
