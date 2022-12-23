WITH 
jennifer_0 AS (select  
    subq_0.c0 as c0, 
    subq_0.c0 as c1, 
    (select student_id3 from students)
       as c2, 
    subq_0.c0 as c3
  from 
    (select  
          ref_0.student_id3 as c0
        from 
          students as ref_0
        where (ref_0.student_id3 is not NULL) 
          or ((select xxxxxxxx from students3)
               ^
-- 1931513970
 null)) as subq_0
  where null =
-- 1896306640
 concat_ws
-- 1951761153
(
      null,
      (select xxxxxxxx from students3)
        ))
select  
    ref_4.c0 as c0, 
    ref_2.student_id3 as c1, 
    ref_1.c0 as c2, 
    ref_2.student_id2 as c3, 
    ref_2.student_id2 as c4, 
    RIGHT
-- 304133130
(
      ref_4.c3,
      ref_3.ttt) as c5, 
    ref_5.c3 as c6, 
    ref_2.student_id2 as c7, 
    ref_1.c0 as c8
  from 
    jennifer_0 as ref_1
      inner join students as ref_2
        inner join students3 as ref_3
          right join jennifer_0 as ref_4
            right join jennifer_0 as ref_5
            on ((null !=
-- 1315634022
 null) 
                and ((1<>1)))
          on (((ref_5.c3 is NULL) 
                and (ref_3.student_id4 is NULL)) 
              or ((ref_5.c2 >=
-- 1023457753
 ref_3.ttt) 
                and ((ref_3.xxxxxxxx %
-- 1100661313
 ref_3.xxxxxxxx) 
                  or (ref_3.student_id4 is NULL))))
        on (ref_3.ttt OR
-- 1788014412
 ref_3.xxxxxxxx)
      on ((1=1))
  where VALUES
-- 1001271361
(
      ref_3.ttt) OR
-- 530498338
 ref_3.xxxxxxxx
